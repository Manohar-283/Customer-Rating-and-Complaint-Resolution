@isTest
private class CustomerComplaintTriggerTest {

    @isTest
    static void testDefaultValues() {

        Customer_Complaint__c complaint =
            new Customer_Complaint__c(
                Customer_Name__c = 'Trigger Test',
                Customer_Email__c = 'trigger@gmail.com',
                Customer_Phone__c = '9876543210',
                Complaint_Category__c = 'Product Issue',
                Complaint_Description__c = 'Testing default values'
            );

        Test.startTest();

        insert complaint;

        Test.stopTest();

        Customer_Complaint__c savedComplaint = [
            SELECT Complaint_Date__c,
                   Complaint_Status__c,
                   Priority__c
            FROM Customer_Complaint__c
            WHERE Id = :complaint.Id
        ];

        System.assertEquals(
            Date.today(),
            savedComplaint.Complaint_Date__c
        );

        System.assertEquals(
            'New',
            savedComplaint.Complaint_Status__c
        );

        System.assertEquals(
            'Medium',
            savedComplaint.Priority__c
        );
    }
}