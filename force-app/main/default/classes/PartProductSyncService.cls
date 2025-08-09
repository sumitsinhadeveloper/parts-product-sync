public with sharing class PartProductSyncService {

   /* Synchronizes a Part with a Product.
    * If the Product does not exist, it creates a new one.
    * If the Part already has a Product, it updates the existing Product.
    */

    public static void syncPartsWithProducts(List<SQX_Part__c> parts){

        // Collect keys (productCode + name) for matching
        Map<String, SQX_Part__c> keyToPart = new Map<String, SQX_Part__c>();
        Set<String> productCodes = new Set<String>();
        Set<String> names = new Set<String>();

        for(SQX_Part__c part : parts){
            String code = (part.Part_Number__c == null) ? '' : part.Part_Number__c.trim();
            String name = (part.Name == null) ? '' : part.Name.trim();
            String key = code + '/' + name;
            keyToPart.put(key, part);
            productCodes.add(code);
            names.add(name);
        }

        //Query existing Products that match the keys
        Map<String, Product2> existingProductByKey = new Map<String, Product2>();
        if(!productCodes.isEmpty() && !names.isEmpty()){
            List<Product2> existingProduct = [SELECT Id, Name, productCode, isActive 
                                              FROM Product2 
                                              WHERE productCode IN :productCodes 
                                              AND Name IN :names];
            for(Product2 product : existingProduct){
                String k = (product.productCode == null ? '' : product.productCode) + '/' + (product.Name == null ? '' : product.Name);
                if(!existingProductByKey.containsKey(k)){
                    existingProductByKey.put(k, product);
                }
            }
        }

        // For parts that do not have an existing Product, create a new Product
        List<Product2> productsToInsert = new List<Product2>();
        Map<String, SQX_Part__c> createKeyToPart = new Map<String, SQX_Part__c>();
        for(String key : keyToPart.keySet()){
            if(!existingProductByKey.containsKey(key)){
                SQX_Part__c prt = keyToPart.get(key);
                Product2 newProduct = new Product2();
                newProduct.Name = (prt.Name == null) ? '' : prt.Name;
                newProduct.productCode = (prt.Part_Number__c == null) ? '' : prt.Part_Number__c.trim();
                newProduct.isActive = true; // Assuming all new products are active
                productsToInsert.add(newProduct);
                createKeyToPart.put(key, prt);
            }
        }

        //Insert new Products
        try{
            if(!productsToInsert.isEmpty()){
                insert productsToInsert;
                for(Product2 p : productsToInsert){
                    String k = (p.productCode == null ? '' : p.productCode) + '/' + (p.Name == null ? '' : p.Name);
                    if(!existingProductByKey.containsKey(k)){
                        existingProductByKey.put(k,p);
                    }
                }
            }
        } catch (DMLException e){

        }

        // Build results and update parts with Product
        List<SQX_Part__c> partsToUpdate = new List<SQX_Part__c>();
        //List<PartProductSyncResult> results = new List<PartProductSyncResult>();
        for(String key : keyToPart.keySet()){
            SQX_Part__c part = keyToPart.get(key);
            //PartProductSyncResult result = new PartProductSyncResult();
            //result.partId = part.Id;
            if(existingProductByKey.containsKey(key)){
                Product2 matchedProduct = existingProductByKey.get(key);
                //result.productId = matchedProduct.Id;
                //result.createdProduct = createKeyToPart.containsKey(key);
                //result.errorMessage = null;
                if(part.Product__c != matchedProduct.Id || part.product__c == null){
                    SQX_Part__c updatePart = new SQX_Part__c(Id = part.Id);
                    updatePart.Product__c = matchedProduct.Id;
                    partsToUpdate.add(updatePart);
                }
            } else {
                //result.productId = null;
                //result.createdProduct = false;
                //result.errorMessage = 'No matching product found for key: ' + key;
            }
            //results.add(result);
        }

        // Update parts with Product references
        if(!partsToUpdate.isEmpty()){
            try {
                update partsToUpdate;
            } catch (DMLException e){
                System.debug('Error updating parts: ' + e.getMessage());
            }
        }

    }
}