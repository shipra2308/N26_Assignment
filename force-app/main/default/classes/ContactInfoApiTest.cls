/**
 * @description
 * ContactInfoApiTest validates the behavior of the ContactInfoAPI REST endpoint.
 * It ensures that a contact can be correctly retrieved using a UUID and 
 * the response body includes the expected product and product information data.
 *
 * This Class covers coverage for ContactInfoAPI , TestDataFactory,ProductInformationWrapper,  ProductInformationService and ContactProductDto
 */
@IsTest
private class ContactInfoApiTest {
    @testSetup

    /**
     * @description
     * Creates test data once for the entire test class. This includes:
     *  Contact records with specific product and country and unique UUID values
     *  Case records, with one linked to a Contact
     *  Product_Information__c records matching the Contact's product/country
     */
    static void setUpTestData() {
        // Create a single Contact and assign product, country, and UUID.
        List<Contact> contacts = TestDataFactory.createContact(1);
        contacts[0].Product__c = 'Metal';
        contacts[0].Home_Country__c = 'DE';
        contacts[0].Customer_Unique_Id__c = '12345-abc';
        insert contacts;

        // Create one product info record matching Product=Metal and Country=DE.
        List<Product_Information__c> productInfoList = TestDataFactory.createProductInfo( 'DE','Metal',
                                                                                          'Cost per Calendar Month',
                                                                                          '€ 16,90',1);
        
        insert productInfoList;
        
    }
   /**
     * @description
     * Tests the REST method getContactByUuid() using a mock GET request.
     * Verifies that:
     *  API returns an HTTP 200 status code
     *  Response body includes both the product (Metal)
     *  and matching product info (e.g., price "€ 16,90")
     */

    @IsTest static void testGetContactByUuid() {
        // Set up a mock REST GET request with the UUID parameter.
        RestRequest req = new RestRequest();
        RestResponse res = new RestResponse();
        req.requestUri = '/services/apexrest/contact';
        req.params.put('uuid', '12345-abc');
        req.httpMethod = 'GET';
        RestContext.request = req;
        Test.startTest();
        ContactInfoAPI.getContactByUuid();
        Test.stopTest();
        Assert.areEqual(200,RestContext.response.statusCode);
        String body = RestContext.response.responseBody.toString();
        Assert.isTrue(body.contains('Metal'));
        Assert.isTrue(body.contains('€ 16,90'));
    }
}