import { LightningElement, track } from 'lwc';
import getAccounts from '@salesforce/apex/AccountListView.getAccounts';
import { NavigationMixin } from 'lightning/navigation';

const columns = [
    {
        label: 'Account Name',
        fieldName: 'Name',
        type: 'button',
        typeAttributes: {
            label: { fieldName: 'Name' },
            name: 'view',
            variant: 'base'
        }
    },
    { label: 'Industry', fieldName: 'Industry' },
    { label: 'Phone', fieldName: 'Phone' },
    { label: 'Type', fieldName: 'Type' },
    { label: 'Annual Revenue', fieldName: 'AnnualRevenue', type: 'currency' }
];

export default class AccountListView extends NavigationMixin(LightningElement) {

    @track accounts;
    @track searchKey = '';
    columns = columns;

    connectedCallback() {
        this.loadAccounts();
    }

    loadAccounts() {
        getAccounts({ searchKey: this.searchKey })
            .then(result => {
                this.accounts = result;
            })
            .catch(error => {
                console.error(error);
            });
    }

    handleSearch(event) {
        this.searchKey = event.target.value;
        this.loadAccounts();
    }

    handleRowAction(event) {
        const recordId = event.detail.row.Id;

        this[NavigationMixin.Navigate]({
            type: 'standard__recordPage',
            attributes: {
                recordId: recordId,
                objectApiName: 'Account',
                actionName: 'view'
            }
        });
    }
}