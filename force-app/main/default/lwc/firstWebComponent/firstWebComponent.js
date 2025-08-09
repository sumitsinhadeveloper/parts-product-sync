import { LightningElement } from 'lwc';

export default class FirstWebComponent extends LightningElement {
    greeting;
    handleChange(event) {
        this.greeting = event.target.value;
    }
}