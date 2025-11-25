/**
 * @description
 * ContactInfoApiTest validates the behavior of the ContactInfoAPI REST endpoint.
 * It ensures that:
 *   - A contact can be correctly retrieved using a valid UUID
 *   - Correct product and product information data is returned
 *   - Proper error codes and messages are returned for invalid or missing UUIDs
 *
 * This Class covers coverage for ContactInfoAPI, TestDataFactory,
 * ProductInformationWrapper, ProductInformationService and ContactProductDto.
 */
@IsTest
private class ContactInfoApiTest {
    
    @testSetup
    /**
     * @description
     * Creates test data once for the entire test class. This includes:
     *   - One Contact record with Product__c, Home_Country__c, and Customer_Unique_Id__c
     *   - One matching Product_Information__c record
     */
    static void setUpTestData() {
        // Create a single Contact and assign product, country, and UUID.
        List<Contact> contacts = TestDataFactory.createContact(1);
        contacts[0].Product__c = 'Metal';
        contacts[0].Home_Country__c = 'DE';
        contacts[0].Customer_Unique_Id__c = '12345-abc';
        insert contacts;
        
        // Create one product info record matching Product=Metal and Country=DE.
        List<Product_Information__c> productInfoList = TestDataFactory.createProductInfo(
            'DE', 'Metal', 'Cost per Calendar Month', '€ 16,90', 1
            );
        
        insert productInfoList;
    }
    
    /**
     * @description
     * Tests successful execution of getContactByUuid().
     * Verifies:
     *  - HTTP 200 status code
     *  - Response contains expected product value (Metal)
     *  - Response contains expected product info value (€ 16,90)
     */
    @IsTest
    static void testGetContactByUuid_Success() {
        RestRequest req = new RestRequest();
        req.requestUri = '/services/apexrest/contact';
        req.params.put('uuid', '12345-abc');
        req.httpMethod = 'GET';
        RestContext.request = req;
        
        Test.startTest();
        ContactInfoAPI.getContactByUuid();
        Test.stopTest();
        
        Assert.areEqual(200, RestContext.response.statusCode);
        
        String body = RestContext.response.responseBody.toString();
        Assert.isTrue(body.contains('Metal'));
        Assert.isTrue(body.contains('€ 16,90'));
    }
    
    /**
     * @description
     * Tests getContactByUuid() when UUID does not match any Contact.
     * Verifies:
     *  - HTTP 404 status code
     *  - Response contains "No Contact Found" label message
     */
    @IsTest
    static void testGetContactByUuid_NoContactFound() {
        RestRequest req = new RestRequest();
        req.requestUri = '/services/apexrest/contact';
        req.params.put('uuid', '12345-a'); // Nonexistent UUID
        req.httpMethod = 'GET';
        RestContext.request = req;
        
        Test.startTest();
        ContactInfoAPI.getContactByUuid();
        Test.stopTest();
        
        Assert.areEqual(404, RestContext.response.statusCode);
        
        String body = RestContext.response.responseBody.toString();
        Assert.isTrue(body.contains(Label.ContactInfoAPI_NoContactFoundMessage));
    }
    
    /**
     * @description
     * Tests getContactByUuid() when UUID parameter is missing or blank.
     * Verifies:
     *  - HTTP 400 status code
     *  - Response contains "Missing UUID" label message
     */
    @IsTest
    static void testGetContactByUuid_MissingUuid() {
        RestRequest req = new RestRequest();
        req.requestUri = '/services/apexrest/contact';
        req.params.put('uuid', ''); // Blank UUID
        req.httpMethod = 'GET';
        RestContext.request = req;
        
        Test.startTest();
        ContactInfoAPI.getContactByUuid();
        Test.stopTest();
        
        Assert.areEqual(400, RestContext.response.statusCode);
        
        String body = RestContext.response.responseBody.toString();
        Assert.isTrue(body.contains(Label.ContactInfoAPI_MissingUuidMessage));
    }
}