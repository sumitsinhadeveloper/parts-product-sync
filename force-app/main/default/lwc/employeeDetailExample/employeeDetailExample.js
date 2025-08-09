import { LightningElement } from 'lwc';

export default class EmployeeDetailExample extends LightningElement {
    name;
    age;
    salary;

    handleNameChange(event) {
        this.name = event.target.value;
    }
    handleAgeChange(event) {
        this.age = event.target.value;
    }
    handleSalaryChange(event) {
        this.salary = event.target.value;
    }
}