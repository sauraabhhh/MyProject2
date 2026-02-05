public with sharing class GB2B_EinsteinRecommendationsController {
    @AuraEnabled(cacheable=true)
    public static List<ProductRecommendation> getSimilarProductsRecommendations(String productId, String storeName, String userId, String cqcid) {
        try {
            
            String recommender = 'SimilarProducts';
            
            Id accountId;
            if (String.isNotBlank(userId)) {
                accountId = [
                    SELECT Contact.AccountId 
                    FROM User 
                    WHERE Id = :userId
                ].Contact.AccountId;
            }
            
            String webstoreId;
            if (String.isNotBlank(storeName)) {
               webstoreId  = [SELECT Id, Name FROM WebStore where Name =: storeName].Id;
            }
            // -------------------------------
            // 🔹 Step 1: Buyer Groups for Account
            // -------------------------------
            List<BuyerGroup> buyerGroups = [
                SELECT Id 
                FROM BuyerGroup 
                WHERE Id IN (
                    SELECT BuyerGroupId 
                    FROM BuyerGroupMember 
                    WHERE BuyerId = :accountId
                )
            ];
            if (buyerGroups.isEmpty()) {
                return new List<ProductRecommendation>();
            }
            Set<Id> buyerGroupIds = new Set<Id>();
            for (BuyerGroup bg : buyerGroups) buyerGroupIds.add(bg.Id);
            
            // -------------------------------
            // 🔹 Step 2: BuyerGroup → Pricebooks
            // -------------------------------
            List<BuyerGroupPricebook> bgpbs = [
                SELECT BuyerGroupId, Pricebook2Id
                FROM BuyerGroupPricebook
                WHERE BuyerGroupId IN :buyerGroupIds
            ];
            Set<Id> pricebookIds = new Set<Id>();
            for (BuyerGroupPricebook bp : bgpbs) {
                if (bp.Pricebook2Id != null) pricebookIds.add(bp.Pricebook2Id);
            }
            if (pricebookIds.isEmpty()) {
                return new List<ProductRecommendation>();
            }
            system.debug('pricebookIds->'+pricebookIds);
            // -------------------------------
            // 🔹 Step 3: Entitlement Policies
            // -------------------------------
            List<CommerceEntitlementBuyerGroup> cebgs = [
                SELECT PolicyId 
                FROM CommerceEntitlementBuyerGroup 
                WHERE BuyerGroupId IN :buyerGroupIds
            ];
            if (cebgs.isEmpty()) {
                return new List<ProductRecommendation>();
            }
            Set<Id> entitlementPolicyIds = new Set<Id>();
            for (CommerceEntitlementBuyerGroup cebg : cebgs) entitlementPolicyIds.add(cebg.PolicyId);
            
            // -------------------------------
            // 🔹 Step 4: Entitled Products
            // -------------------------------
            Set<Id> entitledProductIds = new Set<Id>();
            for (CommerceEntitlementProduct cep : [
                SELECT ProductId 
                FROM CommerceEntitlementProduct 
                WHERE PolicyId IN :entitlementPolicyIds
            ]) {
                entitledProductIds.add(cep.ProductId);
            }
            if (entitledProductIds.isEmpty()) {
                return new List<ProductRecommendation>();
            }
            system.debug('entitledProductIds->'+entitledProductIds);
            system.debug('entitledProductIds->'+entitledProductIds.size());
            // -------------------------------
            // 🔹 Step 5: Active Pricebook Entries
            // -------------------------------
            Set<Id> pricebookProductIds = new Set<Id>();
            for (PricebookEntry pbe : [
                SELECT Product2Id 
                FROM PricebookEntry 
                WHERE Pricebook2Id IN :pricebookIds
                AND IsActive = true
            ]) {
                pricebookProductIds.add(pbe.Id);
            }
            if (pricebookProductIds.isEmpty()) {
                return new List<ProductRecommendation>();
            }
            system.debug('pricebookProductIds->'+pricebookProductIds);
            // -------------------------------
            // 🔹 Step 6: Call Einstein API
            // -------------------------------
            String endpoint = System.URL.getOrgDomainUrl().toExternalForm()
                + '/services/data/v61.0/commerce/webstores/' + webstoreId
                + '/ai/recommendations?recommender=' + recommender
                + '&anchorValues=' + EncodingUtil.urlEncode(productId, 'UTF-8')
                + '&effectiveAccountId=' + accountId;
            
            HttpRequest req = new HttpRequest();
            req.setEndpoint(endpoint);
            req.setMethod('GET');
            req.setHeader('Authorization', 'Bearer ' + UserInfo.getSessionId());
            req.setHeader('Content-Type', 'application/json');
            if (String.isNotBlank(cqcid)) {
                req.setHeader('Cookie', 'cqcid=' + cqcid);
            }
            
            Http http = new Http();
            HttpResponse res = http.send(req);
            if (res.getStatusCode() != 200) {
                return new List<ProductRecommendation>();
            }
            
            Map<String, Object> payload = (Map<String, Object>) JSON.deserializeUntyped(-.getBody());
            Map<String, Object> productPage = (Map<String, Object>) payload.get('productPage');
            if (productPage == null) {
                return new List<ProductRecommendation>();
            }
            
            List<Object> recs = (List<Object>) productPage.get('products');
            system.debug('recs->'+recs);
            List<ProductRecommendation> recommendations = new List<ProductRecommendation>();
            List<ProductRecommendation> outofstockrecommendations = new List<ProductRecommendation>();
            List<ProductRecommendation> availablerecommendations = new List<ProductRecommendation>();
            Set<Id> availableProductsList = new Set<Id>();
            Set<Id> outofstockProductsList = new Set<Id>();
            // -------------------------------
            // 🔹 Step 7: Final Filtering
            // -------------------------------
            for (Object o : recs) {
                system.debug('o->'+o);
                Map<String, Object> prod = (Map<String, Object>) o;
                Id prodId = (String) prod.get('id');
                
                Map<String, Object> priceMap = (Map<String, Object>) prod.get('prices');
                system.debug('priceMap->'+priceMap);
                if (priceMap == null) continue;
                
                String pbeId = (String) priceMap.get('pricebookEntryId');
                system.debug('pbeId->'+pbeId);
                system.debug('entitledProductIds->'+entitledProductIds.contains(prodId));
                system.debug('pricebookProductIds->'+pricebookProductIds.contains(pbeId));
                // ✅ Only allow products that are entitled and whose PricebookEntry is in BuyerGroup's Pricebooks
                if (!entitledProductIds.contains(prodId) ) {
                    system.debug('prodId1->'+prodId);
                    system.debug('pbeId1->'+pbeId);
                    continue;
                }
                
                // Build recommendation
                ProductPrice price = null;
                if (priceMap.containsKey('formattedValue')) {
                    price = new ProductPrice();
                    price.formattedValue = (String) priceMap.get('formattedValue');
                }
                
                String imageUrl = null;
                Map<String, Object> defaultImage = (Map<String, Object>) prod.get('defaultImage');
                if (defaultImage != null) {
                    imageUrl = System.URL.getOrgDomainUrl().toExternalForm() + (String) defaultImage.get('url');
                }
                
                ProductRecommendation pr = new ProductRecommendation();
                pr.id = prodId;
                pr.name = (String) prod.get('name');
                pr.imageUrl = imageUrl;
                pr.price = price;
                system.debug('pr->'+pr);
                recommendations.add(pr);
                GB2B_InventoryAlertController.InventoryDetails details = GB2B_InventoryAlertController.getInventoryForProduct(prodId,storeName);
                if (details != null && String.isBlank(details.error)) {
                    if (details.availableQuantity == null || details.availableQuantity == 0) {
                        outofstockProductsList.add(prodId);
                        System.debug('❌ Out of Stock: ' + prodId);
                       // outofstockrecommendations
                    } else {
                        System.debug('✅ Available: ' + prodId + ' -> ' + details.availableQuantity);
                        availableProductsList.add(prodId);
                        availablerecommendations.add(pr);
                    }
                } 
                
            }
            //return recommendations;
            system.debug('availableProductsList.size()->'+availableProductsList.size());
            system.debug('availablerecommendations.size()->'+availablerecommendations.size());
            system.debug('recommendations.size()->'+recommendations.size());
            if(availableProductsList.size() < 10){
                return recommendations;
            }
            else {
                return availablerecommendations;
            }
            
        } catch (Exception e) {
            System.debug('❌ Exception in getSimilarProductsRecommendations: ' + e.getMessage());
            return new List<ProductRecommendation>();
        }
    }
    
    @AuraEnabled(cacheable=true)
    public static List<ProductRecommendation> getComplementaryProductsRecommendations(String productId, String storeName,String userId,String cqcid) {
        try {
            String recommender = 'ComplementaryProducts';
            
            Id accountId;
            if (String.isNotBlank(userId)) {
                accountId = [
                    SELECT Contact.AccountId 
                    FROM User 
                    WHERE Id = :userId
                ].Contact.AccountId;
            }
            
            String webstoreId;
            if (String.isNotBlank(storeName)) {
               webstoreId  = [SELECT Id, Name FROM WebStore where Name =: storeName].Id;
            }
            
            // -------------------------------
            // 🔹 Step 1: Buyer Groups for Account
            // -------------------------------
            List<BuyerGroup> buyerGroups = [
                SELECT Id 
                FROM BuyerGroup 
                WHERE Id IN (
                    SELECT BuyerGroupId 
                    FROM BuyerGroupMember 
                    WHERE BuyerId = :accountId
                )
            ];
            if (buyerGroups.isEmpty()) {
                return new List<ProductRecommendation>();
            }
            Set<Id> buyerGroupIds = new Set<Id>();
            for (BuyerGroup bg : buyerGroups) buyerGroupIds.add(bg.Id);
            
            // -------------------------------
            // 🔹 Step 2: BuyerGroup → Pricebooks
            // -------------------------------
            List<BuyerGroupPricebook> bgpbs = [
                SELECT BuyerGroupId, Pricebook2Id
                FROM BuyerGroupPricebook
                WHERE BuyerGroupId IN :buyerGroupIds
            ];
            Set<Id> pricebookIds = new Set<Id>();
            for (BuyerGroupPricebook bp : bgpbs) {
                if (bp.Pricebook2Id != null) pricebookIds.add(bp.Pricebook2Id);
            }
            if (pricebookIds.isEmpty()) {
                return new List<ProductRecommendation>();
            }
            system.debug('pricebookIds->'+pricebookIds);
            // -------------------------------
            // 🔹 Step 3: Entitlement Policies
            // -------------------------------
            List<CommerceEntitlementBuyerGroup> cebgs = [
                SELECT PolicyId 
                FROM CommerceEntitlementBuyerGroup 
                WHERE BuyerGroupId IN :buyerGroupIds
            ];
            if (cebgs.isEmpty()) {
                return new List<ProductRecommendation>();
            }
            Set<Id> entitlementPolicyIds = new Set<Id>();
            for (CommerceEntitlementBuyerGroup cebg : cebgs) entitlementPolicyIds.add(cebg.PolicyId);
            
            // -------------------------------
            // 🔹 Step 4: Entitled Products
            // -------------------------------
            Set<Id> entitledProductIds = new Set<Id>();
            for (CommerceEntitlementProduct cep : [
                SELECT ProductId 
                FROM CommerceEntitlementProduct 
                WHERE PolicyId IN :entitlementPolicyIds
            ]) {
                entitledProductIds.add(cep.ProductId);
            }
            if (entitledProductIds.isEmpty()) {
                return new List<ProductRecommendation>();
            }
            system.debug('entitledProductIds->'+entitledProductIds);
            system.debug('entitledProductIds->'+entitledProductIds.size());
            // -------------------------------
            // 🔹 Step 5: Active Pricebook Entries
            // -------------------------------
            Set<Id> pricebookProductIds = new Set<Id>();
            for (PricebookEntry pbe : [
                SELECT Product2Id 
                FROM PricebookEntry 
                WHERE Pricebook2Id IN :pricebookIds
                AND IsActive = true
            ]) {
                pricebookProductIds.add(pbe.Id);
            }
            if (pricebookProductIds.isEmpty()) {
                return new List<ProductRecommendation>();
            }
            system.debug('pricebookProductIds->'+pricebookProductIds);
            // -------------------------------
            // 🔹 Step 6: Call Einstein API
            // -------------------------------
            String endpoint = System.URL.getOrgDomainUrl().toExternalForm()
                + '/services/data/v61.0/commerce/webstores/' + webstoreId
                + '/ai/recommendations?recommender=' + recommender
                + '&anchorValues=' + EncodingUtil.urlEncode(productId, 'UTF-8')
                + '&effectiveAccountId=' + accountId;
            
            HttpRequest req = new HttpRequest();
            req.setEndpoint(endpoint);
            req.setMethod('GET');
            req.setHeader('Authorization', 'Bearer ' + UserInfo.getSessionId());
            req.setHeader('Content-Type', 'application/json');
            if (String.isNotBlank(cqcid)) {
                req.setHeader('Cookie', 'cqcid=' + cqcid);
            }
            
            Http http = new Http();
            HttpResponse res = http.send(req);
            if (res.getStatusCode() != 200) {
                return new List<ProductRecommendation>();
            }
            
            Map<String, Object> payload = (Map<String, Object>) JSON.deserializeUntyped(res.getBody());
            Map<String, Object> productPage = (Map<String, Object>) payload.get('productPage');
            if (productPage == null) {
                return new List<ProductRecommendation>();
            }
            
            List<Object> recs = (List<Object>) productPage.get('products');
            system.debug('recs->'+recs);
            List<ProductRecommendation> recommendations = new List<ProductRecommendation>();
            List<ProductRecommendation> outofstockrecommendations = new List<ProductRecommendation>();
            List<ProductRecommendation> availablerecommendations = new List<ProductRecommendation>();
            Set<Id> availableProductsList = new Set<Id>();
            Set<Id> outofstockProductsList = new Set<Id>();
            
            // -------------------------------
            // 🔹 Step 7: Final Filtering
            // -------------------------------
            for (Object o : recs) {
                system.debug('o->'+o);
                Map<String, Object> prod = (Map<String, Object>) o;
                Id prodId = (String) prod.get('id');
                
                Map<String, Object> priceMap = (Map<String, Object>) prod.get('prices');
                system.debug('priceMap->'+priceMap);
                if (priceMap == null) continue;
                
                String pbeId = (String) priceMap.get('pricebookEntryId');
                system.debug('pbeId->'+pbeId);
                system.debug('entitledProductIds->'+entitledProductIds.contains(prodId));
                system.debug('pricebookProductIds->'+pricebookProductIds.contains(pbeId));
                // ✅ Only allow products that are entitled and whose PricebookEntry is in BuyerGroup's Pricebooks
                if (!entitledProductIds.contains(prodId) ) {
                    system.debug('prodId1->'+prodId);
                    system.debug('pbeId1->'+pbeId);
                    continue;
                }
                
                // Build recommendation
                ProductPrice price = null;
                if (priceMap.containsKey('formattedValue')) {
                    price = new ProductPrice();
                    price.formattedValue = (String) priceMap.get('formattedValue');
                }
                
                String imageUrl = null;
                Map<String, Object> defaultImage = (Map<String, Object>) prod.get('defaultImage');
                if (defaultImage != null) {
                    imageUrl = System.URL.getOrgDomainUrl().toExternalForm() + (String) defaultImage.get('url');
                }
                
                ProductRecommendation pr = new ProductRecommendation();
                pr.id = prodId;
                pr.name = (String) prod.get('name');
                pr.imageUrl = imageUrl;
                pr.price = price;
                system.debug('pr->'+pr);
                recommendations.add(pr);
                GB2B_InventoryAlertController.InventoryDetails details = GB2B_InventoryAlertController.getInventoryForProduct(prodId,storeName);
                if (details != null && String.isBlank(details.error)) {
                    if (details.availableQuantity == null || details.availableQuantity == 0) {
                        outofstockProductsList.add(prodId);
                        System.debug('❌ Out of Stock: ' + prodId);
                       // outofstockrecommendations
                    } else {
                        System.debug('✅ Available: ' + prodId + ' -> ' + details.availableQuantity);
                        availableProductsList.add(prodId);
                        availablerecommendations.add(pr);
                    }
                }
                
                
            }
            //return recommendations;
            system.debug('availableProductsList.size()->'+availableProductsList.size());
            system.debug('availablerecommendations.size()->'+availablerecommendations.size());
            system.debug('recommendations.size()->'+recommendations.size());
            if(availableProductsList.size() < 10){
                return recommendations;
            }
            else {
                return availablerecommendations;
            }
            
        } catch (Exception e) {
            System.debug('❌ Exception in getSimilarProductsRecommendations: ' + e.getMessage());
            return new List<ProductRecommendation>();
        }
    }
    
    @AuraEnabled(cacheable=true)
    public static List<ProductRecommendation> getCustomersWhoBoughtAlsoBoughtRecommendations(String productId, String storeName,String userId,String cqcid) {
        try {
            String recommender = 'CustomersWhoBoughtAlsoBought';
            
            Id accountId;
            if (String.isNotBlank(userId)) {
                accountId = [
                    SELECT Contact.AccountId 
                    FROM User 
                    WHERE Id = :userId
                ].Contact.AccountId;
            }
            
            String webstoreId;
            if (String.isNotBlank(storeName)) {
               webstoreId  = [SELECT Id, Name FROM WebStore where Name =: storeName].Id;
            }
            
            // -------------------------------
            // 🔹 Step 1: Buyer Groups for Account
            // -------------------------------
            List<BuyerGroup> buyerGroups = [
                SELECT Id 
                FROM BuyerGroup 
                WHERE Id IN (
                    SELECT BuyerGroupId 
                    FROM BuyerGroupMember 
                    WHERE BuyerId = :accountId
                )
            ];
            if (buyerGroups.isEmpty()) {
                return new List<ProductRecommendation>();
            }
            Set<Id> buyerGroupIds = new Set<Id>();
            for (BuyerGroup bg : buyerGroups) buyerGroupIds.add(bg.Id);
            
            // -------------------------------
            // 🔹 Step 2: BuyerGroup → Pricebooks
            // -------------------------------
            List<BuyerGroupPricebook> bgpbs = [
                SELECT BuyerGroupId, Pricebook2Id
                FROM BuyerGroupPricebook
                WHERE BuyerGroupId IN :buyerGroupIds
            ];
            Set<Id> pricebookIds = new Set<Id>();
            for (BuyerGroupPricebook bp : bgpbs) {
                if (bp.Pricebook2Id != null) pricebookIds.add(bp.Pricebook2Id);
            }
            if (pricebookIds.isEmpty()) {
                return new List<ProductRecommendation>();
            }
            system.debug('pricebookIds->'+pricebookIds);
            // -------------------------------
            // 🔹 Step 3: Entitlement Policies
            // -------------------------------
            List<CommerceEntitlementBuyerGroup> cebgs = [
                SELECT PolicyId 
                FROM CommerceEntitlementBuyerGroup 
                WHERE BuyerGroupId IN :buyerGroupIds
            ];
            if (cebgs.isEmpty()) {
                return new List<ProductRecommendation>();
            }
            Set<Id> entitlementPolicyIds = new Set<Id>();
            for (CommerceEntitlementBuyerGroup cebg : cebgs) entitlementPolicyIds.add(cebg.PolicyId);
            
            // -------------------------------
            // 🔹 Step 4: Entitled Products
            // -------------------------------
            Set<Id> entitledProductIds = new Set<Id>();
            for (CommerceEntitlementProduct cep : [
                SELECT ProductId 
                FROM CommerceEntitlementProduct 
                WHERE PolicyId IN :entitlementPolicyIds
            ]) {
                entitledProductIds.add(cep.ProductId);
            }
            if (entitledProductIds.isEmpty()) {
                return new List<ProductRecommendation>();
            }
            system.debug('entitledProductIds->'+entitledProductIds);
            system.debug('entitledProductIds->'+entitledProductIds.size());
            
            // -------------------------------
            // 🔹 Step 6: Call Einstein API
            // -------------------------------
            String endpoint = System.URL.getOrgDomainUrl().toExternalForm()
                + '/services/data/v61.0/commerce/webstores/' + webstoreId
                + '/ai/recommendations?recommender=' + recommender
                + '&anchorValues=' + EncodingUtil.urlEncode(productId, 'UTF-8')
                + '&effectiveAccountId=' + accountId;
            
            HttpRequest req = new HttpRequest();
            req.setEndpoint(endpoint);
            req.setMethod('GET');
            req.setHeader('Authorization', 'Bearer ' + UserInfo.getSessionId());
            req.setHeader('Content-Type', 'application/json');
            if (String.isNotBlank(cqcid)) {
                req.setHeader('Cookie', 'cqcid=' + cqcid);
            }
            
            Http http = new Http();
            HttpResponse res = http.send(req);
            if (res.getStatusCode() != 200) {
                return new List<ProductRecommendation>();
            }
            
            Map<String, Object> payload = (Map<String, Object>) JSON.deserializeUntyped(res.getBody());
            Map<String, Object> productPage = (Map<String, Object>) payload.get('productPage');
            if (productPage == null) {
                return new List<ProductRecommendation>();
            }
            
            List<Object> recs = (List<Object>) productPage.get('products');
            system.debug('recs->'+recs);
            List<ProductRecommendation> recommendations = new List<ProductRecommendation>();
            List<ProductRecommendation> outofstockrecommendations = new List<ProductRecommendation>();
            List<ProductRecommendation> availablerecommendations = new List<ProductRecommendation>();
            Set<Id> availableProductsList = new Set<Id>();
            Set<Id> outofstockProductsList = new Set<Id>();
            // -------------------------------
            // 🔹 Step 7: Final Filtering
            // -------------------------------
            for (Object o : recs) {
                system.debug('o->'+o);
                Map<String, Object> prod = (Map<String, Object>) o;
                Id prodId = (String) prod.get('id');
                
                Map<String, Object> priceMap = (Map<String, Object>) prod.get('prices');
                system.debug('priceMap->'+priceMap);
                if (priceMap == null) continue;
                
                String pbeId = (String) priceMap.get('pricebookEntryId');
                system.debug('pbeId->'+pbeId);
                system.debug('entitledProductIds->'+entitledProductIds.contains(prodId));
                // ✅ Only allow products that are entitled and whose PricebookEntry is in BuyerGroup's Pricebooks
                if (!entitledProductIds.contains(prodId) ) {
                    system.debug('prodId1->'+prodId);
                    system.debug('pbeId1->'+pbeId);
                    continue;
                }
                
                // Build recommendation
                ProductPrice price = null;
                if (priceMap.containsKey('formattedValue')) {
                    price = new ProductPrice();
                    price.formattedValue = (String) priceMap.get('formattedValue');
                }
                
                String imageUrl = null;
                Map<String, Object> defaultImage = (Map<String, Object>) prod.get('defaultImage');
                if (defaultImage != null) {
                    imageUrl = System.URL.getOrgDomainUrl().toExternalForm() + (String) defaultImage.get('url');
                }
                
                ProductRecommendation pr = new ProductRecommendation();
                pr.id = prodId;
                pr.name = (String) prod.get('name');
                pr.imageUrl = imageUrl;
                pr.price = price;
                system.debug('pr->'+pr);
                recommendations.add(pr);
            GB2B_InventoryAlertController.InventoryDetails details = GB2B_InventoryAlertController.getInventoryForProduct(prodId,storeName);
                if (details != null && String.isBlank(details.error)) {
                    if (details.availableQuantity == null || details.availableQuantity == 0) {
                        outofstockProductsList.add(prodId);
                        System.debug('❌ Out of Stock: ' + prodId);
                       // outofstockrecommendations
                    } else {
                        System.debug('✅ Available: ' + prodId + ' -> ' + details.availableQuantity);
                        availableProductsList.add(prodId);
                        availablerecommendations.add(pr);
                    }
                }
                
                
            }
            //return recommendations;
            system.debug('availableProductsList.size()->'+availableProductsList.size());
            system.debug('availablerecommendations.size()->'+availablerecommendations.size());
            system.debug('recommendations.size()->'+recommendations.size());
            if(availableProductsList.size() < 10){
                return recommendations;
            }
            else {
                return availablerecommendations;
            }
            
        } catch (Exception e) {
            System.debug('❌ Exception in getSimilarProductsRecommendations: ' + e.getMessage());
            return new List<ProductRecommendation>();
        }
    }
    
    
    @AuraEnabled(cacheable=true)
    public static List<ProductRecommendation> getCustomersWhoBoughtAlsoBoughtCartRecommendations(String productId, String storeName,String userId,String cqcid) {
        try {
            String recommender = 'CustomersWhoBoughtAlsoBought';
            
            Id accountId;
            if (String.isNotBlank(userId)) {
                accountId = [
                    SELECT Contact.AccountId 
                    FROM User 
                    WHERE Id = :userId
                ].Contact.AccountId;
            }
            
            String webstoreId;
            if (String.isNotBlank(storeName)) {
               webstoreId  = [SELECT Id, Name FROM WebStore where Name =: storeName].Id;
            }
            
            // -------------------------------
            // 🔹 Step 1: Buyer Groups for Account
            // -------------------------------
            List<BuyerGroup> buyerGroups = [
                SELECT Id 
                FROM BuyerGroup 
                WHERE Id IN (
                    SELECT BuyerGroupId 
                    FROM BuyerGroupMember 
                    WHERE BuyerId = :accountId
                )
            ];
            if (buyerGroups.isEmpty()) {
                return new List<ProductRecommendation>();
            }
            Set<Id> buyerGroupIds = new Set<Id>();
            for (BuyerGroup bg : buyerGroups) buyerGroupIds.add(bg.Id);
            
            // -------------------------------
            // 🔹 Step 2: BuyerGroup → Pricebooks
            // -------------------------------
            List<BuyerGroupPricebook> bgpbs = [
                SELECT BuyerGroupId, Pricebook2Id
                FROM BuyerGroupPricebook
                WHERE BuyerGroupId IN :buyerGroupIds
            ];
            Set<Id> pricebookIds = new Set<Id>();
            for (BuyerGroupPricebook bp : bgpbs) {
                if (bp.Pricebook2Id != null) pricebookIds.add(bp.Pricebook2Id);
            }
            if (pricebookIds.isEmpty()) {
                return new List<ProductRecommendation>();
            }
            system.debug('pricebookIds->'+pricebookIds);
            // -------------------------------
            // 🔹 Step 3: Entitlement Policies
            // -------------------------------
            List<CommerceEntitlementBuyerGroup> cebgs = [
                SELECT PolicyId 
                FROM CommerceEntitlementBuyerGroup 
                WHERE BuyerGroupId IN :buyerGroupIds
            ];
            if (cebgs.isEmpty()) {
                return new List<ProductRecommendation>();
            }
            Set<Id> entitlementPolicyIds = new Set<Id>();
            for (CommerceEntitlementBuyerGroup cebg : cebgs) entitlementPolicyIds.add(cebg.PolicyId);
            
            // -------------------------------
            // 🔹 Step 4: Entitled Products
            // -------------------------------
            Set<Id> entitledProductIds = new Set<Id>();
            for (CommerceEntitlementProduct cep : [
                SELECT ProductId 
                FROM CommerceEntitlementProduct 
                WHERE PolicyId IN :entitlementPolicyIds
            ]) {
                entitledProductIds.add(cep.ProductId);
            }
            if (entitledProductIds.isEmpty()) {
                return new List<ProductRecommendation>();
            }
            system.debug('entitledProductIds->'+entitledProductIds);
            system.debug('entitledProductIds->'+entitledProductIds.size());
            // -------------------------------
            // 🔹 Step 5: Active Pricebook Entries
            // -------------------------------
            Set<Id> pricebookProductIds = new Set<Id>();
            for (PricebookEntry pbe : [
                SELECT Product2Id 
                FROM PricebookEntry 
                WHERE Pricebook2Id IN :pricebookIds
                AND IsActive = true
            ]) {
                pricebookProductIds.add(pbe.Id);
            }
            if (pricebookProductIds.isEmpty()) {
                return new List<ProductRecommendation>();
            }
            system.debug('pricebookProductIds->'+pricebookProductIds);
            
            WebCart webCart = getWebCart(userId);
            List<CartItem> cartItemList = getCartItems(webCart);
            
            List<Id> productIds = new List<Id>();
            for (CartItem ci : cartItemList) {
                if (ci.Product2Id != null) {
                    productIds.add(ci.Product2Id);
                }
            }
            
            System.debug('🛒 Product IDs in cart: ' + productIds);
            
            // Convert List<Id> → List<String>
            List<String> productIdStrings = new List<String>();
            for (Id pid : productIds) {
                productIdStrings.add(String.valueOf(pid));
            }
            
            // Join into comma-separated string
            String anchorValues = String.join(productIdStrings, ',');
            
            System.debug('🔗 anchorValues string: ' + anchorValues);
            
            
            // -------------------------------
            // 🔹 Step 6: Call Einstein API
            // -------------------------------
            String endpoint = System.URL.getOrgDomainUrl().toExternalForm()
                + '/services/data/v61.0/commerce/webstores/' + webstoreId
                + '/ai/recommendations?recommender=' + recommender
                + '&anchorValues=' + anchorValues
                + '&anchorFromCurrentCart=true'
                + '&effectiveAccountId=' + accountId;
            
            HttpRequest req = new HttpRequest();
            req.setEndpoint(endpoint);
            req.setMethod('GET');
            req.setHeader('Authorization', 'Bearer ' + UserInfo.getSessionId());
            req.setHeader('Content-Type', 'application/json');
            if (String.isNotBlank(cqcid)) {
                req.setHeader('Cookie', 'cqcid=' + cqcid);
            }
            
            Http http = new Http();
            HttpResponse res = http.send(req);
            if (res.getStatusCode() != 200) {
                return new List<ProductRecommendation>();
            }
            
            Map<String, Object> payload = (Map<String, Object>) JSON.deserializeUntyped(res.getBody());
            Map<String, Object> productPage = (Map<String, Object>) payload.get('productPage');
            if (productPage == null) {
                return new List<ProductRecommendation>();
            }
            
            List<Object> recs = (List<Object>) productPage.get('products');
            system.debug('recs->'+recs);
            List<ProductRecommendation> recommendations = new List<ProductRecommendation>();
            List<ProductRecommendation> outofstockrecommendations = new List<ProductRecommendation>();
            List<ProductRecommendation> availablerecommendations = new List<ProductRecommendation>();
            Set<Id> availableProductsList = new Set<Id>();
            Set<Id> outofstockProductsList = new Set<Id>();
            // -------------------------------
            // 🔹 Step 7: Final Filtering
            // -------------------------------
            for (Object o : recs) {
                system.debug('o->'+o);
                Map<String, Object> prod = (Map<String, Object>) o;
                Id prodId = (String) prod.get('id');
                
                Map<String, Object> priceMap = (Map<String, Object>) prod.get('prices');
                system.debug('priceMap->'+priceMap);
                if (priceMap == null) continue;
                
                String pbeId = (String) priceMap.get('pricebookEntryId');
                system.debug('pbeId->'+pbeId);
                system.debug('entitledProductIds->'+entitledProductIds.contains(prodId));
                system.debug('pricebookProductIds->'+pricebookProductIds.contains(pbeId));
                // ✅ Only allow products that are entitled and whose PricebookEntry is in BuyerGroup's Pricebooks
                if (!entitledProductIds.contains(prodId) ) {
                    system.debug('prodId1->'+prodId);
                    system.debug('pbeId1->'+pbeId);
                    continue;
                }
                
                // Build recommendation
                ProductPrice price = null;
                if (priceMap.containsKey('formattedValue')) {
                    price = new ProductPrice();
                    price.formattedValue = (String) priceMap.get('formattedValue');
                }
                
                String imageUrl = null;
                Map<String, Object> defaultImage = (Map<String, Object>) prod.get('defaultImage');
                if (defaultImage != null) {
                    imageUrl = System.URL.getOrgDomainUrl().toExternalForm() + (String) defaultImage.get('url');
                }
                
                ProductRecommendation pr = new ProductRecommendation();
                pr.id = prodId;
                pr.name = (String) prod.get('name');
                pr.imageUrl = imageUrl;
                pr.price = price;
                system.debug('pr->'+pr);
                recommendations.add(pr);
            GB2B_InventoryAlertController.InventoryDetails details = GB2B_InventoryAlertController.getInventoryForProduct(prodId,storeName);
                if (details != null && String.isBlank(details.error)) {
                    if (details.availableQuantity == null || details.availableQuantity == 0) {
                        outofstockProductsList.add(prodId);
                        System.debug('❌ Out of Stock: ' + prodId);
                       // outofstockrecommendations
                    } else {
                        System.debug('✅ Available: ' + prodId + ' -> ' + details.availableQuantity);
                        availableProductsList.add(prodId);
                        availablerecommendations.add(pr);
                    }
                }
                
                
            }
            //return recommendations;
            system.debug('availableProductsList.size()->'+availableProductsList.size());
            system.debug('availablerecommendations.size()->'+availablerecommendations.size());
            system.debug('recommendations.size()->'+recommendations.size());
            if(availableProductsList.size() < 10){
                return recommendations;
            }
            else {
                return availablerecommendations;
            }
            
        } catch (Exception e) {
            System.debug('❌ Exception in getSimilarProductsRecommendations: ' + e.getMessage());
            return new List<ProductRecommendation>();
        }
    }
    
    public static WebCart getWebCart(String currentUserLoginId) {
        
        List<WebCart> webCartObj = [SELECT Id, WebStoreId, OwnerId, TotalChargeAmount,TotalProductAmount,CurrencyIsoCode, TotalPromoAdjustmentAmount, GrandTotalAmount
                                    FROM WebCart
                                    WHERE OwnerId = :currentUserLoginId AND (Status = 'Checkout' OR Status = 'Active') 
                                    ORDER BY CreatedDate DESC LIMIT 1
                                   ];
        if (webCartObj.isEmpty()) {
            System.debug('No checkout cart found.');
        }
        return webCartObj[0];
    }
    
    public static List<CartItem> getCartItems(WebCart webCart) {
        
        return [SELECT Id, Name, GB2B_Tax_Percent__c, CartId, TotalPrice, TotalPriceAfterAllAdjustments, Product2Id, Product2.GB2B_Tax_Type__c, Product2.ProductClass, Type, Sku, Quantity
                FROM CartItem
                WHERE CartId = :webCart.Id
               ];
    }
    
    @AuraEnabled(cacheable=true)
    public static List<ProductRecommendation> getTopSellerRecommendations(String userId,  String storeName,String cqcid) {
        try {
            String recommender = 'TopSelling';
            
            Id accountId;
            if (String.isNotBlank(userId)) {
                accountId = [
                    SELECT Contact.AccountId 
                    FROM User 
                    WHERE Id = :userId
                ].Contact.AccountId;
            }
            String webstoreId;
            if (String.isNotBlank(storeName)) {
               webstoreId  = [SELECT Id, Name FROM WebStore where Name =: storeName].Id;
            }
            // -------------------------------
            // 🔹 Step 1: Buyer Groups for Account
            // -------------------------------
            List<BuyerGroup> buyerGroups = [
                SELECT Id 
                FROM BuyerGroup 
                WHERE Id IN (
                    SELECT BuyerGroupId 
                    FROM BuyerGroupMember 
                    WHERE BuyerId = :accountId
                )
            ];
            if (buyerGroups.isEmpty()) {
                return new List<ProductRecommendation>();
            }
            Set<Id> buyerGroupIds = new Set<Id>();
            for (BuyerGroup bg : buyerGroups) buyerGroupIds.add(bg.Id);
            
            // -------------------------------
            // 🔹 Step 2: BuyerGroup → Pricebooks
            // -------------------------------
            List<BuyerGroupPricebook> bgpbs = [
                SELECT BuyerGroupId, Pricebook2Id
                FROM BuyerGroupPricebook
                WHERE BuyerGroupId IN :buyerGroupIds
            ];
            Set<Id> pricebookIds = new Set<Id>();
            for (BuyerGroupPricebook bp : bgpbs) {
                if (bp.Pricebook2Id != null) pricebookIds.add(bp.Pricebook2Id);
            }
            if (pricebookIds.isEmpty()) {
                return new List<ProductRecommendation>();
            }
            system.debug('pricebookIds->'+pricebookIds);
            // -------------------------------
            // 🔹 Step 3: Entitlement Policies
            // -------------------------------
            List<CommerceEntitlementBuyerGroup> cebgs = [
                SELECT PolicyId 
                FROM CommerceEntitlementBuyerGroup 
                WHERE BuyerGroupId IN :buyerGroupIds
            ];
            if (cebgs.isEmpty()) {
                return new List<ProductRecommendation>();
            }
            Set<Id> entitlementPolicyIds = new Set<Id>();
            for (CommerceEntitlementBuyerGroup cebg : cebgs) entitlementPolicyIds.add(cebg.PolicyId);
            
            // -------------------------------
            // 🔹 Step 4: Entitled Products
            // -------------------------------
            Set<Id> entitledProductIds = new Set<Id>();
            for (CommerceEntitlementProduct cep : [
                SELECT ProductId 
                FROM CommerceEntitlementProduct 
                WHERE PolicyId IN :entitlementPolicyIds
            ]) {
                entitledProductIds.add(cep.ProductId);
            }
            if (entitledProductIds.isEmpty()) {
                return new List<ProductRecommendation>();
            }
            system.debug('entitledProductIds->'+entitledProductIds);
            system.debug('entitledProductIds->'+entitledProductIds.size());
            // -------------------------------
            // 🔹 Step 5: Active Pricebook Entries
            // -------------------------------
            Set<Id> pricebookProductIds = new Set<Id>();
            for (PricebookEntry pbe : [
                SELECT Product2Id 
                FROM PricebookEntry 
                WHERE Pricebook2Id IN :pricebookIds
                AND IsActive = true
            ]) {
                pricebookProductIds.add(pbe.Id);
            }
            if (pricebookProductIds.isEmpty()) {
                return new List<ProductRecommendation>();
            }
            system.debug('pricebookProductIds->'+pricebookProductIds);
            system.debug('pricebookProductIds1->'+pricebookProductIds.contains('01uQJ00000HFzSnYAL'));
            // -------------------------------
            // 🔹 Step 6: Call Einstein API
            // -------------------------------
            String endpoint = System.URL.getOrgDomainUrl().toExternalForm()
                + '/services/data/v61.0/commerce/webstores/' + webstoreId
                + '/ai/recommendations?recommender=' + recommender
                + '&effectiveAccountId=' + accountId;
            
            HttpRequest req = new HttpRequest();
            req.setEndpoint(endpoint);
            req.setMethod('GET');
            req.setHeader('Authorization', 'Bearer ' + UserInfo.getSessionId());
            req.setHeader('Content-Type', 'application/json');
            if (String.isNotBlank(cqcid)) {
                req.setHeader('Cookie', 'cqcid=' + cqcid);
            }
            
            Http http = new Http();
            HttpResponse res = http.send(req);
            if (res.getStatusCode() != 200) {
                return new List<ProductRecommendation>();
            }
            
            Map<String, Object> payload = (Map<String, Object>) JSON.deserializeUntyped(res.getBody());
            Map<String, Object> productPage = (Map<String, Object>) payload.get('productPage');
            if (productPage == null) {
                return new List<ProductRecommendation>();
            }
            
            List<Object> recs = (List<Object>) productPage.get('products');
            system.debug('recs->'+recs);
            List<ProductRecommendation> recommendations = new List<ProductRecommendation>();
            List<ProductRecommendation> outofstockrecommendations = new List<ProductRecommendation>();
            List<ProductRecommendation> availablerecommendations = new List<ProductRecommendation>();
            Set<Id> availableProductsList = new Set<Id>();
            Set<Id> outofstockProductsList = new Set<Id>();
            // -------------------------------
            // 🔹 Step 7: Final Filtering
            // -------------------------------
            for (Object o : recs) {
                system.debug('o->'+o);
                Map<String, Object> prod = (Map<String, Object>) o;
                Id prodId = (String) prod.get('id');
                
                Map<String, Object> priceMap = (Map<String, Object>) prod.get('prices');
                system.debug('priceMap->'+priceMap);
                if (priceMap == null) continue;
                
                String pbeId = (String) priceMap.get('pricebookEntryId');
                system.debug('pbeId->'+pbeId);
                system.debug('entitledProductIds11111->'+ prodId + entitledProductIds.contains(prodId));
                system.debug('pricebookProductIds2222->'+pbeId + pricebookProductIds.contains(pbeId));
                
                // ✅ Only allow products that are entitled and whose PricebookEntry is in BuyerGroup's Pricebooks
                if (!entitledProductIds.contains(prodId) ) {
                    system.debug('prodId1->'+prodId);
                    system.debug('pbeId1->'+pbeId);
                    continue;
                }
                
                // Build recommendation
                ProductPrice price = null;
                if (priceMap.containsKey('formattedValue')) {
                    price = new ProductPrice();
                    price.formattedValue = (String) priceMap.get('formattedValue');
                }
                
                String imageUrl = null;
                Map<String, Object> defaultImage = (Map<String, Object>) prod.get('defaultImage');
                if (defaultImage != null) {
                    imageUrl = System.URL.getOrgDomainUrl().toExternalForm() + (String) defaultImage.get('url');
                }
                
                ProductRecommendation pr = new ProductRecommendation();
                pr.id = prodId;
                pr.name = (String) prod.get('name');
                pr.imageUrl = imageUrl;
                pr.price = price;
                system.debug('pr->'+pr);
                recommendations.add(pr);
            GB2B_InventoryAlertController.InventoryDetails details = GB2B_InventoryAlertController.getInventoryForProduct(prodId,storeName);
                if (details != null && String.isBlank(details.error)) {
                    if (details.availableQuantity == null || details.availableQuantity == 0) {
                        outofstockProductsList.add(prodId);
                        System.debug('❌ Out of Stock: ' + prodId);
                       // outofstockrecommendations
                    } else {
                        System.debug('✅ Available: ' + prodId + ' -> ' + details.availableQuantity);
                        availableProductsList.add(prodId);
                        availablerecommendations.add(pr);
                    }
                }
                
                
            }
            //return recommendations;
            system.debug('availableProductsList.size()->'+availableProductsList.size());
            system.debug('availablerecommendations.size()->'+availablerecommendations.size());
            system.debug('recommendations.size()->'+recommendations.size());
            if(availableProductsList.size() < 10){
                return recommendations;
            }
            else {
                return availablerecommendations;
            }
            
        } catch (Exception e) {
            System.debug('❌ Exception in getSimilarProductsRecommendations: ' + e.getMessage());
            return new List<ProductRecommendation>();
        }
    }
    
    public class ProductRecommendation {
        @AuraEnabled public String id;
        @AuraEnabled public String name;
        @AuraEnabled public String imageUrl;
        @AuraEnabled public ProductPrice price;
    }
    
    public class ProductPrice {
        @AuraEnabled public String formattedValue;
    }
}