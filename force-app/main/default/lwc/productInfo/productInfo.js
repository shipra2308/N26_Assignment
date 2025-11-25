import { LightningElement, api, wire,track } from 'lwc';
import PRODUCT_INFO_CARD_TITLE from '@salesforce/label/c.ProductInfo_CardTitle';
import PRODUCT_LABEL from '@salesforce/label/c.ProductInfo_ProductLabel';
import COUNTRY_LABEL from '@salesforce/label/c.ProductInfo_CountryLabel';
import PRODUCT_INFO_NO_DATA from '@salesforce/label/c.ProductInfo_EmptyStateMessage';
import PRODUCT_INFO_ERROR_TITLE from '@salesforce/label/c.ProductInfo_ErrorTitle';
import PRODUCT_INFO_LOAD_ERROR from '@salesforce/label/c.ProductInfo_Error';

import getProductInfoForCase from '@salesforce/apex/ProductInfoController.getProductInfoForCase';

export default class ProductInfo extends LightningElement {
    @api recordId; // Case Id
    @track customerProductInfoWrapper;
    error;

    // Expose all labels for template usage
    label = {
        PRODUCT_INFO_CARD_TITLE,
        PRODUCT_LABEL,
        COUNTRY_LABEL,
        PRODUCT_INFO_NO_DATA,
        PRODUCT_INFO_ERROR_TITLE,
        PRODUCT_INFO_LOAD_ERROR
    };

    // Wire Apex method
    @wire(getProductInfoForCase, { caseId: '$recordId' })
    wiredInfo({ error, data }) {
        if (data) {
            this.customerProductInfoWrapper = data;
            this.error = undefined;
            console.log('this.customerProductInfoWrapper',this.customerProductInfoWrapper)
        } else if (error) {
            this.error = error;
            this.customerProductInfoWrapper = undefined;
        }
    }

    // Check if the product has any attributes
    get hasProductInfo() {
        return Array.isArray(this.customerProductInfoWrapper?.ProductInfoList) && this.customerProductInfoWrapper.ProductInfoList.length > 0;
    }

    // Transform attributes list for template iteration
    get productInfoList() {
        return this.hasProductInfo ? this.customerProductInfoWrapper.ProductInfoList : [];
    }
}