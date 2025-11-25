/**
 * @description
 * ContactProductDto is a data transfer object (DTO) used to return Contact data
 * along with product information details. It is designed for REST responses,
 * allowing the API to send a clean JSON object containing:
 *   - Basic Contact fields
 *   - Product and country information
 *   - A list of product attributes (name/value pairs)
 *
 * This DTO is typically used by ContactInfoAPI.
 */
public class ContactProductDto {
    public String id;
    public String firstName;
    public String lastName;
    public String email;
    public String product;
    public String countryCode;
    public List<ProductInformationWrapper> productInfoList;
    
    /**
     * @description
     * Default constructor. Initializes the productInfoList so the object
     * is always safe for JSON serialization even before adding any entries.
     */
    public ContactProductDto() {
        this.productInfoList = new List<ProductInformationWrapper>();
    }
    
    /**
     * @description
     * Constructs a fully populated DTO from a Contact record.
     * Also fetches and attaches product attribute information based on the
     * Contact's product and country fields.
     *
     * @param conObj  The Contact record from which this DTO is constructed.
     */
    public ContactProductDto(Contact conObj) {
        this(); // calls default constructor to initialize list
        if (conObj == null) {
            return;
        }
        // Assign Contact fields
        this.id = conObj.Id;
        this.firstName = conObj.FirstName;
        this.lastName = conObj.LastName;
        this.email = conObj.Email;
        this.product = (conObj.get('Product__c') != null) ? String.valueOf(conObj.get('Product__c')) : null;
        this.countryCode = (conObj.get('Home_Country__c') != null) ? String.valueOf(conObj.get('Home_Country__c')) : null;
        
        // Fetch product Information  record
        List<Product_Information__c> productInfoList = ProductInformationService.getProductAttributeInfo(this.product, this.countryCode);
        
        // Convert product Information records into ProductInformationWrapper objects
        if (productInfoList != null && !productInfoList.isEmpty()) {
            for (Product_Information__c productInfo : productInfoList) {
                this.productInfoList.add(new ProductInformationWrapper(productInfo.Attribute__c, productInfo.Attribute_Value__c));
            }
        }
    }
}