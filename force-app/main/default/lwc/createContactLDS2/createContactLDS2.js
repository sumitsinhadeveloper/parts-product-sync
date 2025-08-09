import { LightningElement, track, wire } from 'lwc';
import { createRecord , getRecord} from 'lightning/uiRecordApi';
const fieldArray = ['Contact.LastName','Contact.Phone','Contact.Email'];

export default class CreateContactLDS2 extends LightningElement {
    contactName;
    contactPhone;
    contactEmail;

    @track recordId;

    @wire(getRecord, {recordId:"$recordId", fields:fieldArray})
    contactRecord;

    handleNameChange(event){
        this.contactName = event.target.value;
    }

    handleEmailChange(event){
        this.contactEmail = event.target.value;
    }

    handlePhoneChange(event){
        this.contactPhone = event.target.value;
    }

    createContact(){
        const fields = {'LastName': this.contactName, 'Phone': this.contactPhone, 'Email': this.contactEmail};
        const recordInput = {apiName: 'Contact', fields};
        createRecord(recordInput)
        .then(response => {
            console.log('Contact is created successfully', response.id);
            this.recordId = response.id;
            this.lastName = '';
            this.email = '';
            this.phone = '';
        }).catch(error =>{
            console.log('Error in creating contact', error.body.message);
        });
    }

    get retContactName(){
        if(this.contactRecord.data){
            return this.contactRecord.data.fields.LastName.value;
        }
        return undefined;
    }

    get retContactPhone(){
        if(this.contactRecord.data){
            return this.contactRecord.data.fields.Phone.value;
        }
        return undefined;
    }

    get retContactEmail(){
        if(this.contactRecord.data){
            return this.contactRecord.data.fields.Email.value;
        }
        return undefined;
    }
}