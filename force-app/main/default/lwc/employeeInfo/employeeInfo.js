import { LightningElement } from 'lwc';

export default class EmployeeInfo extends LightningElement {
    name;
    age;
    salary;
    show = true;

    nameHandler(event){
        this.name = event.target.value;
    }

    ageHandler(event){
        this.age = event.target.value;
    }

    salaryHandler(event){
        this.salary = event.target.value;
    }
    saveHandler(){
        this.show = false;
    }
}