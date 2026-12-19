public with sharing class CustomerRatingController {

    @AuraEnabled
    public static void createRating(
        String customerName,
        String customerEmail,
        Integer rating,
        String feedback,
        Id complaintId
    ) {

        Customer_Rating__c newRating = new Customer_Rating__c();

        newRating.Customer_Name__c = customerName;
        newRating.Customer_Email__c = customerEmail;
        newRating.Rating__c = rating;
        newRating.Feedback__c = feedback;
        newRating.Complaint_Reference__c = complaintId;
        newRating.Rating_Date__c = Date.today();

        insert newRating;
    }
}