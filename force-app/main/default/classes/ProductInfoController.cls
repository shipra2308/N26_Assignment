/**
 * @description
 * ProductInfoController provides product attribute information for a case’s associated
 * contact. The controller is primarily consumed by Lightning Web Components (LWCs).
 * It retrieves:
 *   - The Case record
 *   - The linked Contact’s product and country fields
 *   - Associated product attribute records
 *
 * The result is returned in a structured wrapper object optimized for LWC usage.
 *
 * “with sharing” ensures that the user’s sharing rules are respected.
 */
public with sharing class ProductInfoController {


   /**
    * @description
    * Returns customer product information for the Contact associated with a given Case.
    * If the Case is not found or has no Contact, an empty wrapper is returned.
    *
    * @param caseId  The Case Id for which product information should be retrieved.
    * @return CustomerProductInfoWrapper containing case, contact, product,
    *         country, and product attribute information.
    */
   @AuraEnabled(cacheable=true)
   public static CustomerProductInfoWrapper getProductInfoForCase(Id caseId) {
      // Early exit if caseId is missing
      if (caseId == null) {
         return new CustomerProductInfoWrapper();
      }
      
      // Query case and contact details
      List<Case> caseRecordList  = [SELECT Id, ContactId, Contact.Product__c, Contact.Home_Country__c FROM Case WHERE Id = :caseId];
      
      // If no case or no linked Contact, return empty wrapper
      if (caseRecordList.isEmpty() || caseRecordList[0].ContactId == null) {
         return new CustomerProductInfoWrapper();
      }
      system.System.debug('caseRecordList'+caseRecordList);
      // Create wrapper and populate basic fields
      CustomerProductInfoWrapper customerProductInfo  = new CustomerProductInfoWrapper();
      Case caseRecord = caseRecordList[0];
      customerProductInfo.caseId = caseRecord.Id;
      customerProductInfo.contactId = caseRecord.ContactId;
      customerProductInfo.product = caseRecord.Contact.Product__c;
      customerProductInfo.countryCode = caseRecord.Contact.Home_Country__c;

      // Retrieve product attributes based on product + country
      List<Product_Information__c> ProductInfoList = ProductInformationService.getProductAttributeInfo(customerProductInfo.product,customerProductInfo.countryCode);
      // Convert Product_Information__c → ProductInformationWrapper
      for (Product_Information__c productInfo : ProductInfoList) {
         customerProductInfo.ProductInfoList.add(new ProductInformationWrapper(productInfo.Attribute__c, productInfo.Attribute_Value__c));
      }
      return customerProductInfo;
   }
   
   
   /**
    * @description
    * Wrapper returned to LWC containing case, contact, product,
    * country code, and product attribute list.
    *
    * This is the main structure consumed by lwc components.
    */
   public class CustomerProductInfoWrapper {
      @AuraEnabled public Id caseId;
      @AuraEnabled public Id contactId;
      @AuraEnabled public String product;
      @AuraEnabled public String countryCode;
      @AuraEnabled public List<ProductInformationWrapper> ProductInfoList;
       CustomerProductInfoWrapper(){
         ProductInfoList = new List<ProductInformationWrapper>();  
       } 
   }
}