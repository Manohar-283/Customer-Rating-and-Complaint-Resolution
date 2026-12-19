@isTest
private class ComplaintManagementControllerTest {

    @isTest
    static void testGetComplaints() {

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

        List<Customer_Complaint__c> complaints =
            ComplaintManagementController.getComplaints();

        Test.stopTest();

        System.assertNotEquals(null, complaints);
        System.assertEquals(1, complaints.size());
    }

    @isTest
    static void testUpdateComplaintStatus() {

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

        ComplaintManagementController.updateComplaintStatus(
            complaint.Id,
            'Assigned'
        );

        Test.stopTest();

        Customer_Complaint__c updatedComplaint = [
            SELECT Complaint_Status__c
            FROM Customer_Complaint__c
            WHERE Id = :complaint.Id
        ];

        System.assertEquals(
            'Assigned',
            updatedComplaint.Complaint_Status__c
        );
    }
}