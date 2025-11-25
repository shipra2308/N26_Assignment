/**
 * @description
 * ProductInformationService provides helper methods for retrieving product
 * information based on product and country criteria.
 *
 * This service is designed for use by Lightning Web Components (LWCs),
 * Apex controllers, and other business logic that requires product metadata.
 */
public class ProductInformationService {
   @AuraEnabled(cacheable=true)
    /**
     * @description
     * Returns a list of Product_Information__c records 
     * matching the given product and country code.
     *
     * This method is cacheable for LWC usage and returns an empty list
     * if required parameters are not provided.
     *
     * @param product      The product name used for filtering.
     * @param countryCode  The country code for determining.
     * @return List<Product_Information__c> matching product & country, or empty list if none.
     */
    public static List<Product_Information__c> getProductAttributeInfo(String product, String countryCode) {
        List<Product_Information__c> ProductInfoList = new List<Product_Information__c>();
        // Return empty list if inputs are blank
        if (String.isBlank(product) || String.isBlank(countryCode)) {
            return ProductInfoList ;
        }
        // Query product Information records for the given product and country
        ProductInfoList = [SELECT Attribute__c, Attribute_Value__c FROM Product_Information__c
                             WHERE Product__c = :product AND Country_Code__c = :countryCode];
        return ProductInfoList;
    }
}