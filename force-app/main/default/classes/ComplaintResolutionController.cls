public with sharing class ComplaintResolutionController {

    @AuraEnabled
    public static void createResolution(
        Id complaintId,
        String resolutionDetails,
        String resolutionStatus
    ) {

        Complaint_Resolution__c newResolution =
            new Complaint_Resolution__c();

        newResolution.Complaint_Reference__c = complaintId;
        newResolution.Resolution_Description__c = resolutionDetails;
        newResolution.Resolution_Status__c = resolutionStatus;
        newResolution.Resolution_Date__c = Date.today();
        newResolution.Resolved_By__c = UserInfo.getUserId();

        insert newResolution;
    }
}