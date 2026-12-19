@isTest
private class CustomerRatingControllerTest {

    @isTest
    static void testCreateRating() {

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

        CustomerRatingController.createRating(
            'Test Customer',
            'test@gmail.com',
            5,
            'Excellent support',
            complaint.Id
        );

        Test.stopTest();

        List<Customer_Rating__c> ratings = [
            SELECT Id, Rating__c
            FROM Customer_Rating__c
            WHERE Complaint_Reference__c = :complaint.Id
        ];

        System.assertEquals(1, ratings.size());
        System.assertEquals(5, ratings[0].Rating__c);
    }
}