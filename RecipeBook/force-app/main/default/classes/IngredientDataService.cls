public with sharing class IngredientDataService {
    
    @AuraEnabled(cacheable=true)
    public static List<Ingredient__c> getIngredientsbyRecipe(String recipeId) {
        
        return [SELECT Id, Recipe_Line__c FROM Ingredient__c WHERE Recipe__c = :recipeId];
    }

    @AuraEnabled
    public static void addIngredientToShoppingList(List<Id> ingredientIds, Id shoppingListId) {

        List<Ingredient__c> safeIngredients = [SELECT Id, Quantity__c, Unit__c, Ingredient__c FROM Ingredient__c WHERE Id IN :ingredientIds] ?? new List<Ingredient__c>();
        List<Shopping_List_Item__c> items = new List<Shopping_List_Item__c>();
        Id safeShoppingListId = shoppingListId ?? null;

        for (Ingredient__c i : safeIngredients) {
            items.add(new Shopping_List_Item__c(
                Quantity__c = i.Quantity__c,
                Unit__c = i.Unit__c,
                Ingredient__c = i.Ingredient__c,
                Shopping_List__c = shoppingListId
            ));
        }
        if (items.isEmpty()) {
            return;
        }
        insert items;

        ShoppingListOrganizer.combineListItems(shoppingListId);
    }

    @AuraEnabled(cacheable=true)
    public static List<Shopping_List_Item__c> getListItemsByShoppingList(String shopListId) {

        return [SELECT Id, Quantity__c, Unit__c, Ingredient__c FROM Shopping_List_Item__c WHERE Shopping_List__c = :shopListId];

    }
}