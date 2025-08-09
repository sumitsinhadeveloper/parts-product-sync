import Id from '@salesforce/schema/Account.Id';
import { LightningElement } from 'lwc';

export default class HelloForEach extends LightningElement {
    contacts = [
        {Id:1,
            Name: 'John Doe',
            Title: 'Software Engineer'
        },
        {Id:2,
            Name: 'Jane Smith',
            Title: 'Accountant'
        },
        {Id:3,
            Name: 'Alice Johnson',
            Title: 'Project Manager'
        }
    ]
}