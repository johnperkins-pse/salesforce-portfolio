import { api, LightningElement, wire } from 'lwc';
import getListItemsByShoppingList from '@salesforce/apex/IngredientDataService.getListItemsByShoppingList';
import { CurrentPageReference } from 'lightning/navigation';

export default class ShoppingChecklist extends LightningElement {

    _listItems = [];
    listItemMap = [];
    idByLabel = [];

    @wire(getListItemsByShoppingList, { shopListId: '$currentListId' })
        wiredRecord({ error, data }) {
            if (error) {
                console.error('error: ', error);
            } else if (data) {
                console.log('data: ', data);
                this.listItems = data;

            }
        }
    @wire(CurrentPageReference)
    getPageReferenceParameters(currentPageReference) {
       if (currentPageReference) {
          console.log(currentPageReference);
          this.currentListId = currentPageReference.attributes.recordId;
          let attributes = currentPageReference.attributes;
          let states = currentPageReference.state;
          let type = currentPageReference.type;
       }
    }

    @api
    set listItems(val) {
        this._listItems = val;
        this.idByLabel = {};
        this.listItemMap = ( val || []).map(i => {
        const unit = i.Unit__c ? i.Unit__c + ' ' : '';
        const label = i.Quantity__c + ' ' + unit + ' ' + i.Ingredient__c;
            this.idByLabel[i.Ingredient__c] = i.Id;
            return {
                label: label,
                value: label
            }
        });
    }

    get listItems() {
        return this._listItems;
    }

    get options() {
        return this.listItemMap;
    }

    value = [];

    handleChange(e) {
    this.value = e.detail.value;

    // Sort the items: unchecked first, then checked
    this.listItemMap = this._listItems.map(i => {
        const unit = i.Unit__c ? i.Unit__c + ' ' : '';
        const label = i.Quantity__c + ' ' + unit + ' ' + i.Ingredient__c;
        return {
            label: label,
            value: label
        };
    }).sort((a, b) => {
        const aChecked = this.value.includes(a.value);
        const bChecked = this.value.includes(b.value);
        return aChecked - bChecked; // false < true
    });
}
}