public with sharing class Exp1 {

    public static decimal var=3.4;
    public static void beforeInsert(list<Account> accToBe){
        for(Account a:accToBe){
            if(a.Industry=='Media' || a.Industry=='Energy')
                a.Rating='Hot';
            if(a.Copy_Billling_To_Shipping__c)
                a.ShippingCity=a.BillingCity;
                a.ShippingStreet=a.BillingStreet;
                a.ShippingCountry=a.BillingCountry;
                a.ShippingState=a.BillingState;
                a.ShippingPostalCode=a.BillingPostalCode;
        }
    }

    public static void afterInsert(list<Account> accts){
        List<Contact> conts=new List<Contact>();
        For(Account a:accts){
            Contact c=new Contact(AccountId=a.Id,LastName=a.Name+' contact');
            conts.add(c);
        }
        insert conts;
    }

    public static void beforeUpdate(List<Account>old_val,List<Account>new_val){
        For(integer i=0;i<old_val.size();i++){
            if(old_val[i].Phone!=new_val[i].Phone){
                new_val[i].Description='Phone Updated '+old_val[i].Phone+' changed to '+new_val[i].Phone;
            }
        }
    }

    public static void createAccounts(){
        List<Account>  acc=new List<Account>();
        for(Integer i=0;i<11000;i++){
            Account a =new Account(Name='Account '+i);
            acc.add(a);
        }

        try{
            database.insert(acc,false);
        }
        catch(exception e){
            system.debug(e.getMessage());
        }
    }
}