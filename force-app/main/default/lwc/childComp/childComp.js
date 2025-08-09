import { LightningElement, api, track } from 'lwc';

export default class ChildComp extends LightningElement {
    @track message;

    @api
    changeMessage(srtString){
        this.message = srtString.toUpperCase();
    }
}