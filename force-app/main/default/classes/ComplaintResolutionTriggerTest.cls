@isTest
private class ComplaintResolutionTriggerTest {

    @isTest
    static void testResolutionDateOnInsert() {

        Customer_Complaint__c complaint =
            new Customer_Complaint__c(
                Customer_Name__c = 'Trigger Test',
                Customer_Email__c = 'trigger@gmail.com',
                Customer_Phone__c = '9876543210',
                Complaint_Category__c = 'Product Issue',
                Complaint_Description__c = 'Testing resolution trigger',
                Priority__c = 'Medium',
                Complaint_Status__c = 'New'
            );

        insert complaint;

        Complaint_Resolution__c resolution =
            new Complaint_Resolution__c(
                Complaint_Reference__c = complaint.Id,
                Resolution_Description__c = 'Testing automatic date',
                Resolution_Status__c = 'Resolved',
                Resolved_By__c = UserInfo.getUserId()
            );

        Test.startTest();
        insert resolution;
        Test.stopTest();

        Complaint_Resolution__c savedResolution = [
            SELECT Resolution_Date__c
            FROM Complaint_Resolution__c
            WHERE Id = :resolution.Id
        ];

        System.debug('Expected Date: ' + Date.today());
System.debug('Actual Date: ' + savedResolution.Resolution_Date__c);
    }
}