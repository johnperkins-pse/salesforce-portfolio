import { LightningElement, wire, api } from 'lwc';
import getIngredientsbyRecipe from '@salesforce/apex/IngredientDataService.getIngredientsbyRecipe';
import addIngredientToShoppingList from '@salesforce/apex/IngredientDataService.addIngredientToShoppingList';
import { ShowToastEvent } from 'lightning/platformShowToastEvent';
import { CurrentPageReference } from 'lightning/navigation';
import { EnclosingUtilityId, updatePanel, minimize } from 'lightning/platformUtilityBarApi';

export default class AddToShoppingList extends LightningElement {

    @wire(EnclosingUtilityId) 
    utilityId;
    
    @api shopListId;
    value = [];
    idByLabel = {}; // Map from label to Id
    isLoading = false;
    @api currentRecipeId;

    @wire(getIngredientsbyRecipe, { recipeId: '$currentRecipeId' })
        wiredRecord({ error, data }) {
            if (error) {
                console.error('error: ', error);
            } else if (data) {
                console.log('data: ', data);
                this.ingredients = data;

            }
        }
    @wire(CurrentPageReference)
    getPageReferenceParameters(currentPageReference) {
       if (currentPageReference) {
          console.log(currentPageReference);
          this.currentRecipeId = currentPageReference.attributes.recordId;
          let attributes = currentPageReference.attributes;
          let states = currentPageReference.state;
          let type = currentPageReference.type;
       }
    }
    
    _ingredients = [];
    ingredientList = [];
    
    @api
    set ingredients(val) {
        this._ingredients = val;
        this.idByLabel = {};
        this.ingredientList = (val || []).map(i => {
            this.idByLabel[i.Recipe_Line__c] = i.Id;
            return {
                label: i.Recipe_Line__c,
                value: i.Recipe_Line__c
            };
        });
        this.value = this.ingredientList.map(opt => opt.value);
    }

    get ingredients() {return this._ingredients;}
    get options() {return this.ingredientList;}

    handleRecordSelection(e)  { 
        this.shopListId = e.detail.recordId; 
    }

    handleChange(e) { 
        this.value      = e.detail.value; 
    }

    handleAddToShoppingList(e) {
        this.isLoading = true;
        if (this.shopListId && this.value.length > 0) {
            // Convert selected labels to IDs
            const selectedIngredientIds = this.value.map(label => this.idByLabel[label]);

            console.log('Adding ingredients by ID:', selectedIngredientIds);

            addIngredientToShoppingList({
                ingredientIds: selectedIngredientIds,
                shoppingListId: this.shopListId
            })
            .then(() => {
                this.isLoading = false;
                this.dispatchEvent(
                    new ShowToastEvent({
                        title: 'Success',
                        message: 'Ingredients added to shopping list successfully.',
                        variant: 'success'
                    })
                );

                this.shopListId = null; // Reset shopListId after successful addition
                this.value = []; // Reset selected values
            })
            .catch(error => {
                this.isLoading = false;
                this.dispatchEvent(
                    new ShowToastEvent({
                        title: 'Error adding ingredients',
                        message: error.body.message,
                        variant: 'error'
                    })
                );
            });
        }
    }

    handleCancel(e) {}
}