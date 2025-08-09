import { LightningElement } from 'lwc';

export default class SimpleIntrestCalculator extends LightningElement {
    currentOutput;
    principal;
    rate;
    time;

    principalChangeHandler(event){
        this.principal = parseInt(event.target.value);
    }

    rateChangeHandler(event){
        this.rate = parseFloat(event.target.value);
    }

    timeChangeHandler(event){
        this.time = parseInt(event.target.value);
    }

    calculateSIHandler(){
        if(this.principal && this.rate && this.time){
            const si = (this.principal * this.rate * this.time) / 100;
            this.currentOutput = 'Simple Interest is: ' + si;
        }else{
            this.currentOutput = 'Please enter valid values';
        }
    }
}