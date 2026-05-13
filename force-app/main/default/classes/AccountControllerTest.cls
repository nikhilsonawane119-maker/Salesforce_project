@isTest
public class AccountControllerTest {

    @isTest
    static void testCreateAccount_Success() {

        // Prepare test data
        Account acc = new Account(
            Name = 'Test Account',
            Phone = '1234567890',
            Website = 'www.test.com',
            Industry = 'Technology',
            AnnualRevenue = 500000
        );

        Test.startTest();
        AccountController.createAccount(acc);
        Test.stopTest();

        // Verify record inserted
        Account insertedAcc = [SELECT Id, Name FROM Account WHERE Name = 'Test Account' LIMIT 1];

        System.assertNotEquals(null, insertedAcc);
        System.assertEquals('Test Account', insertedAcc.Name);
    }


    @isTest
    static void testCreateAccount_NullData() {

        Test.startTest();
        try {
            AccountController.createAccount(null);
            System.assert(false, 'Exception should have been thrown');
        } catch (AuraHandledException e) {
            System.assertEquals('No data received from LWC', e.getMessage());
        }
        Test.stopTest();
    }


    @isTest
    static void testCreateAccount_BlankName() {

        Account acc = new Account(
            Name = '',
            Phone = '1234567890'
        );

        Test.startTest();
        try {
            AccountController.createAccount(acc);
            System.assert(false, 'Exception should have been thrown');
        } catch (AuraHandledException e) {
            System.assertEquals('Account Name is required', e.getMessage());
        }
        Test.stopTest();
    }
}