import { LightningElement, track } from 'lwc';
import { createRecord } from 'lightning/uiRecordApi';

export default class CreateContactLDS extends LightningElement {
    @track lastName;
    @track phone;
    @track email;

    nameChangeHandler(event){
        this.lastName=event.target.value;
    }

    emailChangeHandler(event){
        this.email=event.target.value;
    }

    phoneChangeHandler(event){
        this.phone=event.target.value;
    }

    createContact(){
        const fields = {'LastName': this.lastName, 'Phone': this.phone, 'Email': this.email};
        const recordInput = {apiName: 'Contact', fields};
        createRecord(recordInput)
        .then(response => {
            console.log('Contact is created successfully', response.id);
            this.lastName = '';
            this.email = '';
            this.phone = '';
        }).catch(error =>{
            console.log('Error in creating contact', error.body.message);
        });
    }
}