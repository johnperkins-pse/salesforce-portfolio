public with sharing class ShoppingListOrganizer {

    @future
    public static void combineListItems(Id shopListId) {
        
        List<Shopping_List_Item__c> sliList = [ SELECT Id, Quantity__c, Ingredient__c, Unit__c
                                                FROM Shopping_List_Item__c 
                                                WHERE Shopping_List__c = :shopListId] 
                                                ?? new List<Shopping_List_Item__c>();
        
        if (sliList.isEmpty()) {
            return;
        }

        List<Shopping_List_Item__c> sliInsList = new List<Shopping_List_Item__c>();

        Map<String,Decimal> ingMap = new Map<String,Decimal>();

        for (Shopping_List_Item__c sli : sliList) {
            String normIng = normaliseIngredient(sli.Ingredient__c);

            String fuzzyKey = IngredientConsolidationService.fuzzyMatchIngredients(normIng, ingMap);
            if (fuzzyKey != null) {
                normIng = fuzzyKey;      // collapse to the key already present
            }

            String normUnit = normaliseUnit(sli.Unit__c);
            Decimal normQty = sli.Quantity__c ?? 0.0;

            String ingKey = normUnit + ';' + normIng;

            if (normUnit == 'tsp' && ingMap.containsKey(ingKey) && ingMap.get(ingKey) >= 3.0) {
                normUnit = 'tbsp';
                normQty = IngredientConsolidationService.consolidateTspToTbsp(ingMap.get(ingKey) + normQty, 0.0);
                ingMap.remove(ingKey);
            } else if (normUnit == 'tsp' && ingMap.containsKey('tbsp;' + normIng)) {
                normUnit = 'tbsp';
                normQty = IngredientConsolidationService.consolidateTspToTbsp(normQty, ingMap.get('tbsp;' + normIng));
                ingMap.remove('tbsp;' + normIng);
            } else if (normUnit == 'tbsp' && ingMap.containsKey(ingKey) && ingMap.get(ingKey) >= 4.0) {
                normUnit = 'cup';
                normQty = IngredientConsolidationService.consolidateTbspToCups(ingMap.get(ingKey) + normQty, ingMap.get('cup;' + normIng) ?? 0.0);
                ingMap.remove(ingKey);
            }

            ingKey = normUnit + ';' + normIng;

            // System.debug('#### MAP BEFORE COMBINING: ' + ingMap);

            if (ingMap.keySet().contains(ingKey)) {
                Decimal combinedQuant = normQty + ingMap.get(ingKey);
                ingMap.remove(ingKey);
                ingMap.put(ingKey, combinedQuant);
            } else {
                ingMap.put(ingKey, normQty);
            }

            // System.debug('#### MAP AFTER COMBINING: ' + ingMap);
        }

        for (String key : ingMap.keySet()) {
            List<String> keyParts = key.split(';');
            sliInsList.add(new Shopping_List_Item__c(   Shopping_List__c = shopListId,
                                                        Unit__c = keyParts[0],
                                                        Ingredient__c = keyParts[1],
                                                        Quantity__c = ingMap.get(key)));
        }

        insert sliInsList;
        delete sliList;

    }

    /* ---------- Helpers -------------------------------------------------- */

    // Basic “fuzzy” normalisation: lower‑case, trim, singularise (“cups” → “cup”)
    private static String normaliseIngredient(String s) {
        if (s == null) {
            return '';
        }
        s = s.trim().toLowerCase();
        // strip simple plurals (“cheeses” → “cheese”)
        if (s.endsWith('es') && s.length() > 3) {
            s = s.left(s.length() - 2);
        } else if (s.endsWith('s') && s.length() > 2) {
            s = s.left(s.length() - 1);
        }
        return s;
    }

    private static String normaliseUnit(String u) {
        if (u == null) {
            return '';
        }
        u = u.trim().toLowerCase();
        // a few common conversions – add more as needed
        Map<String,String> aliases = new Map<String,String>{
            'cups'          => 'cup',
            'tsps'          => 'tsp',
            'tsp.'          => 'tsp',
            'tablespoons'   => 'tbsp',
            'tbsp.'         => 'tbsp',
            'ounces'        => 'oz',
            'ozs'           => 'oz',
            'grams'         => 'g',
            'gram'          => 'g',
            'tablespoon'    => 'tbsp',
            'teaspoon'      => 'tsp'
        };

        if (aliases.containsKey(u)) {
            u = aliases.get(u);
        }
        return u;
    }
}