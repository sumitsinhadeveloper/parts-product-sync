import { LightningElement } from 'lwc';

export default class LifecycleHooksParent extends LightningElement {
    constructor()
    {
        super();
        console.log('Constructor on the Parent is called');
    }

    connectedCallback()
    {
        console.log('Connected Callback on the Parent is called');
    }

    renderedCallback()
    {
        console.log('Rendered Callback on the Parent is called');
    }

    disconnectedCallback()
    {
        console.log('Disconnected Callback on the Parent is called');
    }
}