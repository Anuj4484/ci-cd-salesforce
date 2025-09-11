import { LightningElement, wire, track } from 'lwc';
import { refreshApex } from '@salesforce/apex';
import getAccounts from '@salesforce/apex/accountDisplay.getAccounts';

export default class AccountRecordsDisplay extends LightningElement {
    @track data;
    error;
    wiredData; // ✅ Store the wired response

    columns = [
        { label: 'Account Name', fieldName: 'Name' },
        { label: 'Phone', fieldName: 'Phone' },
    ];

    @wire(getAccounts)
    wiredAccounts(result) {
        this.wiredData = result; // ✅ Store the wire response
        const { error, data } = result;
        if (data) {
            this.data = data;
            this.error = undefined;
        } else if (error) {
            this.error = error;
            this.data = undefined;
        }
    }

    handleClick() {
        refreshApex(this.wiredData) // ✅ Pass the stored wire response
            .then(() => {
                console.log('Refresh Successful');
            })
            .catch(error => {
                console.error('Refresh Unsuccessful', error);
            });
    }
}