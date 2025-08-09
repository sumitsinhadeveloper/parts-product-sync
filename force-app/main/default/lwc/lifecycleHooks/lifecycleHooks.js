import { LightningElement } from 'lwc';

export default class LifecycleHooks extends LightningElement {
    constructor()
    {
        super();
        console.log('Constructor on the child is called');
    }

    connectedCallback()
    {
        console.log('Connected Callback on the child is called');
    }

    renderedCallback()
    {
        console.log('Rendered Callback on the child is called');
    }

    disconnectedCallback()
    {
        console.log('Disconnected Callback on the child is called');
    }
}