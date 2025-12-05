public with sharing class IngredientConsolidationService {
    public static Decimal consolidateTspToTbsp(Decimal tspQty, Decimal tbspQty) {
        
        Decimal tspToTbsp = tspQty / 3;
        Decimal newTbspQty = tspToTbsp.setScale(2) + tbspQty;
        
        return newTbspQty;
    }

    public static Decimal consolidateTbspToCups(Decimal tbspQty, Decimal cupQty) {

        Decimal tbspToCup = tbspQty / 8;
        Decimal newCupQty = tbspToCup + cupQty;

        return newCupQty;
    }

    public static String fuzzyMatchIngredients(String workingIng,
                                               Map<String,Decimal> ingMap) {

        String base = stripDescriptors(workingIng);

        for (String k : ingMap.keySet()) {
            if (base == stripDescriptors(k)) {
                return k;                // ← found a match already in the map
            }
        }
        return null;                     // ← treat as a brand-new ingredient
    }

    /* Helpers */

    // Removes leading descriptors such as “dried”, “ground”, etc.
    private static String stripDescriptors(String s) {
        if (String.isBlank(s)) {
            return '';
        }

        // split into words
        List<String> words = s.split(' ');

        // keep popping from the front while the word is a descriptor
        Set<String> descriptors = new Set<String>{ // add any more that come up
            'dried','ground'
        };
        while (!words.isEmpty() && descriptors.contains(words[0])) {
            words.remove(0);
        }
        return String.join(words, ' ');
    }

}