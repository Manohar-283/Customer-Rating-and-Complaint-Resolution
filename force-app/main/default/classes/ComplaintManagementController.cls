public with sharing class ComplaintManagementController {

    @AuraEnabled(cacheable=true)
    public static List<Customer_Complaint__c> getComplaints() {

        return [
            SELECT Id,
                   Name,
                   Customer_Name__c,
                   Customer_Email__c,
                   Priority__c,
                   Complaint_Status__c,
                   Complaint_Category__c
            FROM Customer_Complaint__c
            ORDER BY CreatedDate DESC
            LIMIT 100
        ];
    }

    @AuraEnabled
    public static void updateComplaintStatus(
        Id complaintId,
        String newStatus
    ) {

        Customer_Complaint__c complaint = [
            SELECT Id, Complaint_Status__c
            FROM Customer_Complaint__c
            WHERE Id = :complaintId
            LIMIT 1
        ];

        complaint.Complaint_Status__c = newStatus;
        update complaint;
    }
}