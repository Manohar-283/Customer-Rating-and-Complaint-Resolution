trigger ComplaintResolutionTrigger on Complaint_Resolution__c (before insert, before update) {

    for (Complaint_Resolution__c resolution : Trigger.new) {

        if (resolution.Resolution_Status__c == 'Resolved'
            && resolution.Resolution_Date__c == null) {

            resolution.Resolution_Date__c = Date.today();
        }
    }
}