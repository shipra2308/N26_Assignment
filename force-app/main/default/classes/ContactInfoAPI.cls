/**
     * @description
     * ContactInfoAPI exposes a REST endpoint used to retrieve Contact information
     * based on a unique customer UUID. The endpoint:
     *   - Validates the UUID request parameter
     *   - Retrieves the Contact record tied to that UUID
     *   - Wraps the Contact and product details into a DTO
     *   - Returns structured JSON responses for both success and error conditions
     *
     * This service runs *with sharing*, honoring organization-wide and profile-based
     * access permissions.
     */
    @RestResource(urlMapping='/contact')
    global with sharing class ContactInfoAPI {
        
        /**
         * @description
         * Handles HTTP GET requests to fetch a Contact by its unique UUID.
         * The method performs validation, retrieves matching Contacts,
         * and returns JSON responses with appropriate status codes.
         */
        @HttpGet
        global static void getContactByUuid() {
            RestRequest req = RestContext.request;
            RestResponse res = RestContext.response;
            // Extract UUID from request parameters
            String uuid = req.params.get('uuid');
            system.debug(uuid);
            // If UUID is missing or empty, return a 400 Bad Request
            if (String.isBlank(uuid)) {
                sendErrorResponse( 400, Label.ContactInfoAPI_MissingUuidMessage);
                return;
            }
            try {
                // Query Contact by UUID
                List<Contact> contacts =  [SELECT Id, FirstName, LastName, Email, Product__c, Home_Country__c
                                       FROM Contact WHERE Customer_Unique_Id__c = :uuid LIMIT 1];
                // Send error message if no contact exists for the given UUID
                if (contacts.isEmpty()) {
                    sendErrorResponse( 404, Label.ContactInfoAPI_NoContactFoundMessage);
                    return;
                }
                // Return Contact + Product info
                ContactProductDto dto = new ContactProductDto(contacts[0]);
                sendSuccessResponse( dto);
            }
            catch (Exception e) {
                system.debug(e);
                // Send error message if an exception occurs
                sendErrorResponse( 500, Label.InternalServerErrorMessage);
            }
        }
        
        /**
         * @description
         * Sends a standard success response (HTTP 200) with a JSON-formatted body.
         *
         * @param responseObj  Any serializable Apex object to be returned in the response body.
         */
        private static void sendSuccessResponse(Object responseObj) {
            if(RestContext.response == null){
                RestContext.response = new RestResponse();
            }
            RestContext.response.statusCode = 200;
            RestContext.response.responseBody = Blob.valueOf(JSON.serializePretty(responseObj));
        }
        
        /**
         * @description
         * Sends an error response with a custom HTTP status code and message.
         * The error message is wrapped in simple JSON format:
         *   { "error": "<message>" }
         *
         * @param statusCode  HTTP status code (e.g., 400, 404, 500)
         * @param message     Human-readable error message for the client
         */
        private static void sendErrorResponse(Integer statusCode, String message) {
            if(RestContext.response == null){
                RestContext.response = new RestResponse();
            }
            RestContext.response.statusCode = statusCode;
        RestContext.response.responseBody = Blob.valueOf('{"error":"' + message + '"}');
    }
    
}