/**
 * @description
 * ProductInformationWrapper is a lightweight data structure used to expose
 * product attribute information (name/value pairs) to Lightning components and REST Webservice.
 * Each instance represents a single product attribute and its corresponding value.
 */
public class ProductInformationWrapper {
   // Name of the product attribute (e.g., "Monthly Fee", "ATM Limit")
   @AuraEnabled public String attributeName;
   
   // Value of the product attribute (e.g., "€ 16.90", "Free")
   @AuraEnabled public String attributeValue;
   
   /**
    * @description
    * Constructor to initialize a product attribute wrapper with a name and value.
    *
    * @param name   The attribute name.
    * @param value  The attribute value.
    */
   
   public ProductInformationWrapper(String name, String value) {
      this.attributeName = name;
      this.attributeValue = value;
   }
}