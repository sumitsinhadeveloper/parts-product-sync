import { LightningElement } from 'lwc';

export default class ParentComp extends LightningElement {
    handleChangeEvent(event){
        console.log('Handler called');
        this.template.querySelector('c-child-comp').changeMessage(event.target.value);
    }
}