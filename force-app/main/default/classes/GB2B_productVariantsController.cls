/**
* @File Name : productvariantsController.cls
* @Description :
* @Author :
* @Last Modified By :
* @Last Modified On : December 18, 2024
* @Modification Log :
*==============================================================================
* Ver | Date | Author | Modification
*==============================================================================
* 1.0 | December 18, 2024 |   | Initial Version
**/

public without sharing class GB2B_productVariantsController {

    @AuraEnabled
    public static String getUserLanguage() {
        return UserInfo.getLocale();
    }


    @AuraEnabled
     public static List<ProductAttribute> getVariationProducts(Id variationChildId , String varFieldname ,String store){
    //System.debug('Variation parent Product Id: ' + variationParentId);
    
    // Build the dynamic query string
    String query = 'SELECT Id, Product.Id, Product.Name,VariantParentId,  ' + varFieldname + ' FROM ProductAttribute WHERE Product.Id = :variationChildId';
   
    // Execute the dynamic SOQL query
    List<ProductAttribute> variationProds = Database.query(query);
    String parentId = variationProds[0].VariantParentId;
    query = 'SELECT Id, Product.Id, Product.Name,Product.StockKeepingUnit,VariantParentId,  ' + varFieldname + ' FROM ProductAttribute WHERE VariantParentId = :parentId';
    
    variationProds = Database.query(query);

    
    List<String> childprodsIds = new List<String>();
         for(ProductAttribute pa : variationProds){
             childprodsIds.add(pa.Product.Id);
         }
    //Logic for checking entitlement rules
    System.debug('Children Products:LINE40: ' + childprodsIds);
     List<ProductAttribute> verifiedVariationProds = new  List<ProductAttribute>();
     
     List<String> Policies = checkEntitlement();
     System.debug('Policies extracted:' + Policies);
     List<String> filteredProds = filterViaEntitlement(childprodsIds , Policies); // filteredProds contains all child variations ids respecting entitlements.
     System.debug('Filtered Prods:'+ filteredprods);
     query = 'SELECT Id, Product.Id, Product.Name,Product.StockKeepingUnit,VariantParentId,  ' + varFieldname + ' FROM ProductAttribute WHERE VariantParentId = :parentId AND Product.Id IN :filteredProds';
     
     variationProds = Database.query(query);
     System.debug('Variation Prods:'+ variationProds);
    //---------------------------
    //LOGIC FOR CHECKING INVENTORY
     String locationReference =  getLocationReference(store); 
     List<ProductAttribute> updatedWithInventory= checkInventoryForVarChildren(variationProds,locationReference);
    //
    return updatedWithInventory;
   // return variationProds;
}

     @AuraEnabled(cacheable=true)
    public static List<ProductRelatedComponent> getBundleChildren(String bundleParent , String store , String langCode){
        System.debug('logic for getting children of bundle');
        System.debug(bundleParent);
        List<ProductRelatedComponent> children = [Select ChildProduct.Name , ChildProduct.StockKeepingUnit,ChildProduct.Id , ChildProduct.ProductClass 
                                                       from ProductRelatedComponent where ParentProductId=:bundleParent AND
                                                       ParentProductRole='Bundle'];
        Integer min = 9999999;
        //String langCode = getUserLanguage();
        List<Product2DataTranslation> transList = [SELECT Id, ParentId, Language,Name, Description  FROM Product2DataTranslation 
                                               where Language=:langCode];
        Map<Id , String> translatedNames = new Map<Id , String>();
        for(Product2DataTranslation pdt : transList){
            translatedNames.put(pdt.ParentId , pdt.Name);
        }

        for(ProductRelatedComponent child : children){
            String translation = translatedNames.get(child.ChildProduct.Id);
            if (translation != null) {
            child.ChildProduct.Name = translation;  // Set the translated name
             }
        }

        System.debug('CHILDREN:' + children);
        return children;
    } 

    //===================================

    // @AuraEnabled
    // public static List<String> getBundleChildren(String bundleParent){
    //     System.debug('logic for getting children of bundle');
    //     List<String> myList = new List<String>();
    //     myList.add('Value1');
    //     myList.add('Value2');
    //     myList.add('Value3');
        
        
    //     return myList;
    // } 


    //===================================
     @AuraEnabled
    public static String processVariations(String storeName , Id productId){
        System.debug('IN Process variations storename:' + storeName);
        String storeId = getStoreId(storeName);
         System.debug('IN Process variations storeid:' + storeId);
        List<ProductAttribute> toGetVarParent = [SELECT Id, Product.Id, Product.Name,VariantParentId
                                                 FROM ProductAttribute 
                                                 WHERE Product.Id = :productId];
        String varParentId = toGetVarParent[0].VariantParentId;

        List<ProductAttribute> variantChildren = [SELECT Id, Product.Id, Product.Name,VariantParentId , Color__c,Size__c
                                                 FROM ProductAttribute WHERE VariantParentId=:varParentId];
        String fieldApiName = GB2B_GetAttributeInfo.parseProductAttribute(storeId , varParentId);
        System.debug('IN Process variations field api name returned:' + fieldApiName);
        return fieldApiName;
        // if(!String.isEmpty(variantChildren[0].Size__c)){
        //   return 'Size__c';
        // }
        //   else { 
        //    return 'Color__c'; 
        //   }
          
        
        // List<ProductAttributeSetProduct> toGetAttributeSet = [Select Id, Product.Name, ProductAttributeSet.DeveloperName, 
        //                                                        ProductAttributeSetId from ProductAttributeSetProduct 
        //                                                         Where Product.Id =:varparentId];
        // String attributeSetId = toGetAttributeSet[0].ProductAttributeSetId;

        // List<ProductAttributeSetItem> toGetVariationField = [Select ProductAttributeSet.DeveloperName , Field , 
        //                                                      ProductAttributeSetId   from  
        //                                                      ProductAttributeSetItem where 
        //                                                      ProductAttributeSetId =:attributeSetId];
        // // ASSUMING IN JET BASED ON CURRENT DATA THAT THERE WILL BE ONLY 1 VARIATION

        // String idOfVariationField = toGetVariationField[0].Field;
        
        // return 'Size__c';
    }

     @AuraEnabled
    public static List<String> getValuesForAttributeField(String fieldApiName , List<ProductAttribute> varChildren){
     List<List<String>> attributeValues = new List<List<String>>();
     List<String> attributeList = new List<String>();
     for(ProductAttribute pa : varChildren){
        Object fieldValue = pa.get(fieldApiName);
         if (fieldValue != null) {
            attributeList.add(String.valueOf(fieldValue));  // Convert Object to String
        } else {
            attributeList.add('');  // Optionally add an empty string if value is null
        }
     }
     return attributeList;
    }

    @AuraEnabled
    public static void getAndUpdateCartDetails(String cartDetailsJson ,String bundleProd) {
    
    Id currentUserId = UserInfo.getUserId();
    System.debug('Current User ID: ' + currentUserId);

  
    List<WebCart> currentCart = [SELECT id, WebStore.Name, OrderOwner.Name, CreatedDate, TotalProductAmount, 
                                  LastModifiedBy.Name 
                                  FROM WebCart 
                                  WHERE LastModifiedBy.Id =:currentUserId 
                                  ORDER BY LastModifiedDate DESC];

    
    String latestCartId = currentCart[0].Id;
    System.debug('CartID: ' + latestCartId);

   
    List<CartItem> cartProducts = [SELECT id, Product2Id, Cart.Id, ProductClass 
                                   FROM CartItem 
                                   WHERE CartId = :latestCartId AND ProductClass = 'Variation' ];
                                 //  AND ParentCartItem.Product2Id=:bundleProd];

    
    List<Object> cartDetailsRaw = (List<Object>)JSON.deserializeUntyped(cartDetailsJson);
    System.debug('Raw Cart Details: ' + cartDetailsRaw);

   
    List<Map<String, String>> cartDetails = new List<Map<String, String>>();
    for (Object obj : cartDetailsRaw) {
        
        if (obj instanceof Map<String, Object>) {
            Map<String, Object> tempMap = (Map<String, Object>)obj;
            Map<String, String> convertedMap = new Map<String, String>();

            
            for (String key : tempMap.keySet()) {
                convertedMap.put(key, String.valueOf(tempMap.get(key)));
            }

            
            cartDetails.add(convertedMap);
        }
    }

    
    System.debug('Parsed Cart Details: ' + cartDetails);
    Map<String,String> variantToNewName = new Map<String,String>();
     List<String> selectedVariantIds  = new  List<String>();

    for (Map<String, String> cartDetail : cartDetails) {
            
            String selectedVariantId = cartDetail.get('selectedVariantId');
        selectedVariantIds.add(selectedVariantId);
    }
        
    List<Product2> variantNames = [Select id,Name from Product2 where id in :selectedVariantIds];
     for (Product2 record : variantNames) {
    variantToNewName.put(record.Id, record.Name);  // also fetching the selected variant's name to update on cart item
    }
    for (CartItem cartItem : cartProducts) {
        for (Map<String, String> cartDetail : cartDetails) {
            String productId = cartDetail.get('productId');
            String selectedVariantId = cartDetail.get('selectedVariantId');

            
            if (cartItem.Product2Id == productId) {
                System.debug('Prod2id:'+cartItem.Product2Id + ' variant:'+selectedVariantId);
                cartItem.Product2Id = selectedVariantId;
                cartItem.Name = variantToNewName.get(selectedVariantId);
                break;  
            }
        }
    }

    
    System.debug('Before the update, cartProducts: ' + cartProducts);

 
    if (!cartProducts.isEmpty()) {
        update cartProducts;
    }

    
    System.debug('Cart products updated');
}

@AuraEnabled
public static String getLocationReference(String storename){
    List<WebStore> stores = [SELECT Id , Name , Location.ExternalReference FROM WebStore where Name=:storename limit 1];
    String locref = stores[0].Location.ExternalReference;
    return locref;
    //List<LocationGroupAssignment> LocAssign =  [Select id , LocationGroup.ExternalReference from LocationGroupAssignment where LocationExternalReference =:locref];
   // return LocAssign[0].LocationGroup.ExternalReference;
}


public static List<ProductAttribute> checkInventoryForVarChildren(List<ProductAttribute>varChildren , String locationRef){
    List<ProductAttribute> updatedVar = new List<ProductAttribute>();
    Map<String, Integer> stockCount = new Map<String, Integer>();

    Integer min = 9999999;
    for(ProductAttribute prod : varChildren){
        String productSKU = prod.Product.StockKeepingUnit;
        List<String> locations = new List<String>();
        locations.add(locationRef);
        Integer ATF;// = GB2B_InventoryFetch.fetchInventoryDetails(productSKU , locations);
        
         ConnectApi.OCIGetInventoryAvailabilityOutputRepresentation inventoryData =
                GB2B_OCIInventoryHelper.getInventoryDetailsOfProducts(
                    new List<String>{ productSKU },
                    locations
                );

            if (inventoryData != null && inventoryData.locations != null) {
                for (ConnectApi.OCILocationAvailabilityOutputRepresentation location : inventoryData.locations) {
                    for (ConnectApi.OCIInventoryRecordOutputRepresentation inventoryRecord : location.inventoryRecords) {
                        if (inventoryRecord.stockKeepingUnit == productSKU) {
                            ATF = inventoryRecord.availableToFulfill.intValue();
                        }
                    }
                }
            }


        if(ATF > 0 ){
          updatedVar.add(prod);
          
          if(ATF < min)
             min=ATF;

           
        }
    }

    return updatedVar;
}

@AuraEnabled
public static Integer bundleChildrenLevelMinimum(List<ProductRelatedComponent> bundleChildren ,String locationRef)
{
    Integer min = 9999999;
    List<String> locations = new List<String>();
        locations.add(locationRef);
    for(ProductRelatedComponent prc : bundleChildren)
    {
        if(prc.ChildProduct.ProductClass != 'Variation'){
       String productSKU = prc.ChildProduct.StockKeepingUnit;
       Integer ATF; //= GB2B_InventoryFetch.fetchInventoryDetails(productSKU , locations);

       ConnectApi.OCIGetInventoryAvailabilityOutputRepresentation inventoryData =
                GB2B_OCIInventoryHelper.getInventoryDetailsOfProducts(
                    new List<String>{ productSKU },
                    locations
                );

            if (inventoryData != null && inventoryData.locations != null) {
                for (ConnectApi.OCILocationAvailabilityOutputRepresentation location : inventoryData.locations) {
                    for (ConnectApi.OCIInventoryRecordOutputRepresentation inventoryRecord : location.inventoryRecords) {
                        if (inventoryRecord.stockKeepingUnit == productSKU) {
                            ATF = inventoryRecord.availableToFulfill.intValue();
                        }
                    }
                }
            }

       if(ATF<min) 
         min=ATF;
        }
    }
    return min;
}

@AuraEnabled
public static Map<String,Integer> countOfSKUs(List<ProductAttribute> variations ,String locationRef){
 Map<String, Integer> stockCount = new Map<String, Integer>();

    Integer min = 9999999;
    for(ProductAttribute prod : variations){
        String productSKU = prod.Product.StockKeepingUnit;
        String prodId = prod.Product.Id;
        List<String> locations = new List<String>();
        locations.add(locationRef);
        Integer ATF ;//= GB2B_InventoryFetch.fetchInventoryDetails(productSKU , locations);
        
        ConnectApi.OCIGetInventoryAvailabilityOutputRepresentation inventoryData =
                GB2B_OCIInventoryHelper.getInventoryDetailsOfProducts(
                    new List<String>{ productSKU },
                    locations
                );

            if (inventoryData != null && inventoryData.locations != null) {
                for (ConnectApi.OCILocationAvailabilityOutputRepresentation location : inventoryData.locations) {
                    for (ConnectApi.OCIInventoryRecordOutputRepresentation inventoryRecord : location.inventoryRecords) {
                        if (inventoryRecord.stockKeepingUnit == productSKU) {
                            ATF = inventoryRecord.availableToFulfill.intValue();
                        }
                    }
                }
            }
        if(ATF > 0 ){
          
          stockCount.put(prodId,ATF);
          if(ATF < min)
             min=ATF;

           
        }
  }
  return stockCount;
}
 public static String getStoreId(String storename){
        List<WebStore> stores = [Select id from WebStore where Name=:storename];
        return stores[0].id;
    }
    
    public static List<String> checkEntitlement()
    {
    Id currentUserId = UserInfo.getUserId();
    String contactId , Accid , buyerGrpId;
        List<String> ePolicyIds = new List<String>();
    List<User> curruser = [SELECT Id, Contact.Id FROM user where id=:currentUserId];
    if(!curruser.isEmpty())
     contactId = curruser[0].Contact.Id;
    List<Contact> userContact = [SELECT Id ,Account.Id  from Contact where id=:contactId];
    if(!userContact.isEmpty())
     Accid = userContact[0].Account.Id;
    List<BuyerGroupMember> buyerGroupMembers = [SELECT Id,BuyerGroup.Id,Buyer.Name,BuyerId from BuyerGroupMember where BuyerId=:Accid];
    // if(!buyerGrps.isEmpty())  
    //   buyerGrpId =  buyerGrps[0].BuyerGroup.Id;
    // List<CommerceEntitlementBuyerGroup> linkedPolicies = [SELECT Id , Name , BuyerGroup.Name , Policy.Name , PolicyId  From CommerceEntitlementBuyerGroup 
    //                                                       where BuyerGroupId =:buyerGrpId];
    // if(!linkedPolicies.isEmpty())
    // {
    //     for(CommerceEntitlementBuyerGroup cep : linkedPolicies ){
    //         ePolicyIds.add(cep.PolicyId);
    //     }
    // }
    // // ePolicyId = linkedPolicies[0].PolicyId;
        
    //  return ePolicyIds;
    Set<Id> buyerGroupIds = new Set<Id>();
        for (BuyerGroupMember member : buyerGroupMembers) {
            buyerGroupIds.add(member.BuyerGroup.Id);
        }
		
        List<CommerceEntitlementBuyerGroup> entitlementBuyerGroups = [SELECT PolicyId 
                                                                 FROM CommerceEntitlementBuyerGroup 
                                                                 WHERE BuyerGroupId IN :buyerGroupIds];

        
        Set<String> policyIds = new Set<String>();
        for (CommerceEntitlementBuyerGroup Bgroup : entitlementBuyerGroups) {
            policyIds.add(Bgroup.PolicyId);
        }
        List<String> policyIdList = new List<String>(policyIds);
        return policyIdList;
   }
    
    public static List<String> filterViaEntitlement(List<String> prods , List<String>policies){
        List<CommerceEntitlementProduct> entitlementProducts = [ Select id ,Product.Id , Policy.Id from CommerceEntitlementProduct 
                                                                   WHERE Policy.Id IN :policies AND Product.Id IN :prods ];

// Collect the Product IDs that have been assigned the policies from list B
        Set<Id> assignedProductIds = new Set<Id>();
        for (CommerceEntitlementProduct entitlement : entitlementProducts) {
               assignedProductIds.add(entitlement.Product.Id);
         }

// Now filter products in list A that are assigned to policies in list B
        List<String> filteredProducts = new List<String>();
        for (String prodId : prods) {
                 if (assignedProductIds.contains(prodId)) {
                       filteredProducts.add(prodId);
                  }
          }
        return filteredProducts;
    }

    @AuraEnabled
   public static List<CartItem> checkProductInCartOrNot(String bId , String storeName){

     Id currentUserId = UserInfo.getUserId();
     String latestCartId;
      List<WebCart> currentCart = [SELECT id, WebStore.Name, OrderOwner.Name, CreatedDate, TotalProductAmount, 
                                  LastModifiedBy.Name , owner.name 
                                  FROM WebCart 
                                  WHERE Owner.id =:currentUserId AND WebStore.Name=:storeName AND Status='Active'
                                  ORDER BY LastModifiedDate DESC];

    System.debug('CART:' + currentCart );
    if(!currentCart.isEmpty())
     latestCartId = currentCart[0].Id;
     System.debug('LATEST CART ID ' + latestCartId);
    List<CartItem> cartProducts = [SELECT id, Product2Id, Cart.Id, ProductClass FROM CartItem  
                                     WHERE  ParentCartItem.Product2Id =:bId and Cart.Id=:latestCartId];
      System.debug('CARTPRODS ' + cartProducts);
      for(CartItem ci : cartProducts){
          System.debug(ci.Product2Id);
      }
     //if(cartProducts.isEmpty()){
        return cartProducts;
     //}

     //Map<Id, CartItem> uniqueCartItemsMap = new Map<Id, CartItem>();

// Iterate through each CartItem and keep only one for each unique Cart.Id
    // for (CartItem item : cartProducts) {
     //    if (!uniqueCartItemsMap.containsKey(item.CartId)) {
      //       System.debug('Line 26' +item.CartId + '->' +  item);
      //  uniqueCartItemsMap.put(item.CartId, item);
      //  }
    // }

 
      //List<CartItem> uniqueCartItemsList = new List<CartItem>(uniqueCartItemsMap.values());

// Return the list of unique CartItems
       
      
      /*for(CartItem ci : uniqueCartItemsList )
      {
          System.debug(ci.Product2Id);
      }
      return uniqueCartItemsList;
    */
    
  }
  @AuraEnabled
  public static Integer fetchThreshold(String storeName) {
        try {
            Global_Country_Mapping__mdt mappingRecord = [
                SELECT Threshold_Value__c 
                FROM Global_Country_Mapping__mdt 
                WHERE Store_Name__c = :storeName
                LIMIT 1
            ];
            if (mappingRecord != null) {
                return mappingRecord.Threshold_Value__c.intValue();
            } else {
                return null;
            }
        } catch (Exception e) {
            return null;
        }
    }
}