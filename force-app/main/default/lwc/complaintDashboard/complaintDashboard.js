import { LightningElement, wire } from 'lwc';
import getComplaints from '@salesforce/apex/ComplaintManagementController.getComplaints';

const COLUMNS = [
    { label: 'Complaint Number', fieldName: 'Name' },
    { label: 'Customer Name', fieldName: 'Customer_Name__c' },
    { label: 'Email', fieldName: 'Customer_Email__c' },
    { label: 'Priority', fieldName: 'Priority__c' },
    { label: 'Status', fieldName: 'Complaint_Status__c' },
    { label: 'Category', fieldName: 'Complaint_Category__c' }
];

export default class ComplaintDashboard extends LightningElement {

    complaints = [];
    error;
    columns = COLUMNS;

    @wire(getComplaints)
    wiredComplaints({ error, data }) {
        if (data) {
            this.complaints = data;
            this.error = undefined;
        } else if (error) {
            this.error = error;
            this.complaints = [];
        }
    }

    get totalComplaints() {
        return this.complaints.length;
    }

    get highPriority() {
        return this.complaints.filter(
            item => item.Priority__c === 'High'
        ).length;
    }

    get newComplaints() {
        return this.complaints.filter(
            item => item.Complaint_Status__c === 'New'
        ).length;
    }
}