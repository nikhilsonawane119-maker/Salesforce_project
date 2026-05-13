import { LightningElement } from 'lwc';
import createAccount from '@salesforce/apex/AccountController.createAccount';
import { ShowToastEvent } from 'lightning/platformShowToastEvent';

export default class AccountForm extends LightningElement {

    account = {
        Name: '',
        Phone: '',
        Website: '',
        Industry: '',
        AnnualRevenue: null
    };

    handleChange(event) {
        const field = event.target.dataset.field;

        this.account = {
            ...this.account,
            [field]: event.target.value
        };
    }

    handleSubmit() {

        createAccount({ accData: this.account })   
            .then(() => {
                this.showToast('Success', 'Account Created Successfully', 'success');
                this.resetForm();
            })
            .catch(error => {
                console.error(error);
                this.showToast('Error', error.body.message, 'error');
            });
    }

    resetForm() {
        this.account = {
            Name: '',
            Phone: '',
            Website: '',
            Industry: '',
            AnnualRevenue: null
        };
    }

    showToast(title, message, variant) {
        this.dispatchEvent(
            new ShowToastEvent({ title, message, variant })
        );
    }
}