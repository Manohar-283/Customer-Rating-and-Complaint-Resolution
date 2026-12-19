@isTest
private class ComplaintResolutionControllerTest {

    @isTest
    static void testCreateResolution() {

        Customer_Complaint__c complaint =
            new Customer_Complaint__c(
                Customer_Name__c = 'Test Customer',
                Customer_Email__c = 'test@gmail.com',
                Customer_Phone__c = '9876543210',
                Complaint_Category__c = 'Product Issue',
                Complaint_Description__c = 'Test complaint',
                Priority__c = 'Medium',
                Complaint_Status__c = 'New'
            );

        insert complaint;

        Test.startTest();

        ComplaintResolutionController.createResolution(
            complaint.Id,
            'Complaint resolved successfully',
            'Resolved'
        );

        Test.stopTest();

        List<Complaint_Resolution__c> resolutions = [
            SELECT Id, Resolution_Status__c
            FROM Complaint_Resolution__c
            WHERE Complaint_Reference__c = :complaint.Id
        ];

        System.assertEquals(1, resolutions.size());
        System.assertEquals(
            'Resolved',
            resolutions[0].Resolution_Status__c
        );
    }
}