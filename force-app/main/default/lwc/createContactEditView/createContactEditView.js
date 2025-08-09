import { LightningElement, track } from 'lwc';

export default class CreateContactEditView extends LightningElement {
    @track recordId;

    handleSuccess(event){
        console.log('Record created successfully with Id: ', event.detail.id);
        this.recordId = event.detail.id;
        console.log('Record ID stored in component: ', this.recordId);
    }
}