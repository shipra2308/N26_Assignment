/**
 * @description
 * TestDataFactory is a utility class used to generate common test data
 * for unit tests, including Contacts, Cases, and custom Product Information
 * records. Each method creates a list of new sObject records without inserting
 * them into the database.
 */
public class TestDataFactory {
    
    /**
     * @description
     * Creates a list of Contact records with genral information so it can be use anywhere.
     * @param index The number of Contact records to generate.
     * @return A list of unsaved Contact records.
     */
    public static List<Contact> createContact(Integer index) {
        List<Contact> conList = new List<Contact>();
        for(Integer i = 0 ; i<index ; i++){
            Contact conObj = new Contact(FirstName = 'Test',LastName = 'Contact ' + i, Email = 'test' + i + '@example.com');
            conList.add(conObj);
        }
        return conList;
    }
    
    /**
     * @description
     * Creates a list of Case records with genral information so it can be use anywhere.
     * @param index The number of Case records to create.
     * @return A list of unsaved Case records.
     */
    public static List<Case> createCase(Integer index) {
        List<Case> caseList = new List<Case>();
        for(Integer i = 0 ; i<index ; i++){
            Case caseObj = new Case(Subject = 'Test Case '+i,Status = 'New',Origin = 'Phone');
            caseList.add(caseObj);
        }
        return caseList;
    }
    
    /**
     * @description
     * Creates a list of Product_Information__c records with require information.
     * @param country     Country code to set Country_Code__c field.
     * @param product     Product to set Country_Code__c field.
     * @param attribute   Attribute to set Attribute__c field.
     * @param value       Attribute value to set Attribute_Value__c field.
     * @param index       Number of records to generate.
     * @return A list of unsaved Product_Information__c records.
     */
    public static List<Product_Information__c> createProductInfo(String country, String product, String attribute,String value,Integer index) {
        List<Product_Information__c> infoList = new List<Product_Information__c>();
        for(Integer i = 0 ; i<index ; i++){
            Product_Information__c infoObj = new Product_Information__c(Name = 'Test Product Info'+i,Attribute__c = attribute,
                                                                        Country_Code__c =country, Product__c = product ,
                                                                        Attribute_Value__c = value);
            infoList.add(infoObj);
        }
        return infoList;
        
    }
}