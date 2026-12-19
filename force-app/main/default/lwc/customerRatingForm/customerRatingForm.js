import { LightningElement, wire } from 'lwc';
import { ShowToastEvent } from 'lightning/platformShowToastEvent';
import getComplaints from '@salesforce/apex/ComplaintManagementController.getComplaints';
import createRating from '@salesforce/apex/CustomerRatingController.createRating';

export default class CustomerRatingForm extends LightningElement {

    customerName = '';
    customerEmail = '';
    selectedComplaint = '';
    rating = '';
    feedback = '';

    complaintOptions = [];

    ratingOptions = [
        { label: '1 - Poor', value: '1' },
        { label: '2 - Fair', value: '2' },
        { label: '3 - Average', value: '3' },
        { label: '4 - Good', value: '4' },
        { label: '5 - Excellent', value: '5' }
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

    handleNameChange(event) {
        this.customerName = event.target.value;
    }

    handleEmailChange(event) {
        this.customerEmail = event.target.value;
    }

    handleComplaintChange(event) {
        this.selectedComplaint = event.detail.value;
    }

    handleRatingChange(event) {
        this.rating = event.detail.value;
    }

    handleFeedbackChange(event) {
        this.feedback = event.target.value;
    }

    handleSubmit() {
        if (!this.customerName || !this.customerEmail ||
            !this.selectedComplaint || !this.rating) {
            this.showToast('Error', 'Please complete all required fields.', 'error');
            return;
        }

        createRating({
            customerName: this.customerName,
            customerEmail: this.customerEmail,
            rating: Number(this.rating),
            feedback: this.feedback,
            complaintId: this.selectedComplaint
        })
        .then(() => {
            this.showToast('Success', 'Customer rating submitted successfully!', 'success');

            this.customerName = '';
            this.customerEmail = '';
            this.selectedComplaint = '';
            this.rating = '';
            this.feedback = '';
        })
        .catch(error => {
            this.showToast('Error', error.body?.message || 'Unable to save rating.', 'error');
        });
    }

    showToast(title, message, variant) {
        this.dispatchEvent(
            new ShowToastEvent({ title, message, variant })
        );
    }
}