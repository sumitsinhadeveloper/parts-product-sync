import { LightningElement, wire } from 'lwc';
import getContacts from '@salesforce/apex/ContactController.getContacts';

export default class FetchContactViaApex extends LightningElement {
    @wire(getContacts)
    contacts;

}