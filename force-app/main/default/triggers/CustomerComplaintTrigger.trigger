trigger CustomerComplaintTrigger on Customer_Complaint__c (before insert) {

    for (Customer_Complaint__c complaint : Trigger.new) {

        if (complaint.Complaint_Date__c == null) {
            complaint.Complaint_Date__c = Date.today();
        }

        if (complaint.Complaint_Status__c == null) {
            complaint.Complaint_Status__c = 'New';
        }

        if (complaint.Priority__c == null) {
            complaint.Priority__c = 'Medium';
        }
    }
}