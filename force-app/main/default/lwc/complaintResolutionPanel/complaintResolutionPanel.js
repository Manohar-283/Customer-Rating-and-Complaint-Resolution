import { LightningElement, wire } from 'lwc';
import { ShowToastEvent } from 'lightning/platformShowToastEvent';

import getComplaints from '@salesforce/apex/ComplaintManagementController.getComplaints';

import createResolution from '@salesforce/apex/ComplaintResolutionController.createResolution';

export default class ComplaintResolutionPanel extends LightningElement {

    selectedComplaint = '';
    resolutionDetails = '';
    resolutionStatus = '';

    complaintOptions = [];

    statusOptions = [
        { label: 'In Progress', value: 'In Progress' },
        { label: 'Resolved', value: 'Resolved' },
        { label: 'Rejected', value: 'Rejected' }
    ];

    @wire(getComplaints)
    wiredComplaints({ data, error }) {
        if (data) {
            this.complaintOptions = data.map(item => ({
                label: item.Name + ' - ' + item.Customer_Name__c,
                value: item.Id
            }));
        } else if (error) {
            this.showToast('Error', 'Unable to load complaints.', 'error');
        }
    }

    handleComplaintChange(event) {
        this.selectedComplaint = event.detail.value;
    }

    handleDetailsChange(event) {
        this.resolutionDetails = event.target.value;
    }

    handleStatusChange(event) {
        this.resolutionStatus = event.detail.value;
    }

    handleSubmit() {

        if (!this.selectedComplaint ||
            !this.resolutionDetails ||
            !this.resolutionStatus) {

            this.showToast(
                'Error',
                'Please complete all required fields.',
                'error'
            );
            return;
        }

        createResolution({
            complaintId: this.selectedComplaint,
            resolutionDetails: this.resolutionDetails,
            resolutionStatus: this.resolutionStatus
        })
        .then(() => {

            this.showToast(
                'Success',
                'Complaint resolution submitted successfully!',
                'success'
            );

            this.selectedComplaint = '';
            this.resolutionDetails = '';
            this.resolutionStatus = '';

        })
        .catch(error => {

            this.showToast(
                'Error',
                error.body?.message || 'Unable to submit resolution.',
                'error'
            );

        });
    }

    showToast(title, message, variant) {
        this.dispatchEvent(
            new ShowToastEvent({
                title,
                message,
                variant
            })
        );
    }
}