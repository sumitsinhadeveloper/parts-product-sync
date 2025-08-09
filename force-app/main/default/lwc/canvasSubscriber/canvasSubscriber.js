import { LightningElement, track , wire } from 'lwc';
import { registerListener, unregisterAllListeners } from 'c/pubsub';
import { CurrentPageReference} from 'lightning/navigation';

export default class CanvasSubscriber extends LightningElement {
    @track color;
    @wire(CurrentPageReference) pageRef;

    connectedCallback() {
        registerListener('changedColor', this.handleChangedColor,this);
    }

    disconnectedCallback(){
        unregisterAllListeners(this);
    }

    handleChangedColor(colorCode){
        console.log('Received color change: ' + colorCode);
        this.color = colorCode;
    }

    get colorStyle(){
        console.log('colorStyle -> ' + this.color);
        return `background-color: ${this.color};`;
    }
}