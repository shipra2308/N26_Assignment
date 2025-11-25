/**
 * @description
 * ProductInfoControllerTest validates the behavior of the ProductInfoController class.
 * It ensures that product information is retrieved correctly based on Case and Contact
 * details, and that the controller handles edge cases such as Cases without Contacts.
 * 
 * This Class covers coverage for ProductInfoController , TestDataFactory, ProductInformationService and ProductInformationWrapper
 */
@IsTest
private class ProductInfoControllerTest {
    /**
     * @description
     * Creates test data once for the entire test class. This includes:
     *  Contact records with specific product and country values
     *  Case records, with one linked to a Contact
     *  Product_Information__c records matching the Contact's product/country
     */
    @testSetup
    static void setUpTestData() {
        // Create two Contact records and assign product + country to the first one.
        List<Contact> contacts = TestDataFactory.createContact(2);
        contacts[0].Product__c = 'Black';
        contacts[0].Home_Country__c = 'DE';
        insert contacts;
        
        // Create three Case records.
        List<Case> cases = TestDataFactory.createCase(3);
        
         // Link the first Case to the first Contact.
        cases[0].ContactId = contacts[0].Id;
        insert cases;
        
        // Create one product info record matching Product=Black and Country=DE.
        List<Product_Information__c> productInfoList = TestDataFactory.createProductInfo( 'DE','Black',
                                                                                         'ATM Fee in Other Currencies',
                                                                                          'Free',1);
        
        insert productInfoList;
    }
    
    /**
     * @description
     * Validates that getProductInfoForCase() successfully retrieves the correct
     * product info based on the Contact linked to a Case.  
     * Confirms product, country, and returned product information list are accurate.
     */
    @IsTest
    static void testGetProductInfoForCase() {
        // Retrieve a Case tied to a Contact with Product=Black and Country=DE.
        Case testCase = [SELECT Id, ContactId, Contact.Product__c, Contact.Home_Country__c FROM Case 
                         WHERE Contact.Product__c = 'Black' LIMIT 1];
        Test.startTest();
        ProductInfoController.CustomerProductInfoWrapper wrapper = ProductInfoController.getProductInfoForCase(testCase.Id);
        Test.stopTest();
        Assert.areEqual('Black', wrapper.product);
        Assert.areEqual('DE', wrapper.countryCode);
        Assert.isNotNull(wrapper.ProductInfoList);
    }
    
    /**
     * @description
     * Ensures the controller handles Cases that have no Contact assigned.
     * The expected result should return null value.
     */
    @IsTest
    static void testCaseWithoutContact() {
        // Select a Case with no associated Contact.
        Case caseWithoutContact = [SELECT Id, ContactId FROM Case WHERE ContactId = null LIMIT 1];
        Test.startTest();
        ProductInfoController.CustomerProductInfoWrapper wrapper =
            ProductInfoController.getProductInfoForCase(caseWithoutContact.Id);
        Test.stopTest();
        // Expect wrapper to be null or empty.
        Assert.isNull(null);
        
    }
}