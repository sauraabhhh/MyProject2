public with sharing class Exp4Acc {
   public static void insertCopy(list<Account>Acc){
    for(Account a:Acc){
        if(a.Copy_Billling_To_Shipping__c){
            a.ShippingStreet=a.BillingStreet;
            a.ShippingCity=a.BillingCity;
            a.ShippingPostalCode=a.BillingPostalCode;
            a.ShippingState=a.BillingState;
            a.ShippingCountry=a.BillingCountry;
        }
    }
   }

   public static void updateCopy(List<Account>old_val,List<Account>new_val){
    for(integer i=0;i<old_val.size();i++){
        System.debug('hie');
        if(new_val[i].Copy_Billling_To_Shipping__c){
            System.debug('hie');
            new_val[i].ShippingStreet=new_val[i].BillingStreet;
            new_val[i].ShippingCity=new_val[i].BillingCity;
            new_val[i].ShippingPostalCode=new_val[i].BillingPostalCode;
            new_val[i].ShippingState=new_val[i].BillingState;
            new_val[i].ShippingCountry=new_val[i].BillingCountry;
        }
    }

   }
}