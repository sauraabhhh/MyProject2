@isTest(seeAllData=true)
public without sharing class GB2B_productVariantsControllerTest {
    @isTest
    public static void performTest(){
        GB2B_productVariantsController.getVariationProducts('01tQJ00000C3dcDYAR','Size__c','Thuisbezorgd');
    }
}

