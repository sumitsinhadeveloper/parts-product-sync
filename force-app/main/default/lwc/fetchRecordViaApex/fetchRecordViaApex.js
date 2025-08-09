import { LightningElement, track } from 'lwc';
import getAllContacts from '@salesforce/apex/ContactController.getAllContacts';

export default class FetchRecordViaApex extends LightningElement {
    @track numberOfContacts;
    @track contacts;

    contactCountChange(event){
        this.numberOfContacts = event.target.value;
    }

    getContacts(){
       getAllContacts({ numberOfContacts : this.numberOfContacts})
       .then(response =>{
        this.contacts = response;
       }).catch(error=> {
        console.error('Error fetching contacts:', error.body.message);
        this.contacts = undefined; // Clear contacts on error
       });
    }
}