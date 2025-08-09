import { LightningElement, track } from 'lwc';

export default class ShapeCalculator extends LightningElement {
    @track side = '';
    @track length = '';
    @track breadth = '';
    @track diagonal1 = '';
    @track diagonal2 = '';
    @track output;

    sideChangeHandler(event){
        this.side = event.target.value;
    }

    lengthChangeHandler(event){
        this.length = event.target.value;
    }

    breadthChangeHandler(event){
        this.breadth = event.target.value;
    }

    diagonal1ChangeHandler(event){
        this.diagonal1 = event.target.value;
    }

    diagonal2ChangeHandler(event){
        this.diagonal2 = event.target.value;
    }

    CalculateAreaSquare(){
        const s = parseInt(this.side);
        this.output = 'Area of the Square '+s * s;
        this.side = '';
    }

    CalculateAreaRect(){
        const l = parseInt(this.length);
        const b = parseInt(this.breadth);
        this.output = 'Area of the Rectangle '+l*b;
        this.length = '';
        this.breadth = '';
    }

    CalculateAreaRhom(){
        const d1 = parseInt(this.diagonal1);
        const d2 = parseInt(this.diagonal2);
        this.output = 'Area of Rhombus '+(d1 * d2) / 2;
        this.diagonal1 = '';
        this.diagonal2 = '';
    }
}