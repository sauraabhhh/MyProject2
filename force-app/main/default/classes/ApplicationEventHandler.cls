public with sharing class ApplicationEventHandler {
    @AuraEnabled
    public static Account getid(Account acc){
        try {
            Account a=[SELECT id FROM Account WHERE name=:acc.Name AND industry=:acc.Industry];
            return a;
        } catch (Exception e) {
            return null;
        }
    }
    @AuraEnabled
    public static Account getaccdetail(String id){
        try {
            Account a=[SELECT name,id,phone,rating FROM Account WHERE id=:id];
            return a;
        } catch (Exception e) {
            return null;
        }
    }

    @AuraEnabled
    public static List<Contact> getcontactdetails(String id){
        try {
            List<Contact> con=[SELECT Id,firstname,lastname,email FROM COntact WHERE AccountId=:id];
            return con;
        } catch (Exception e) {
           return null;
        }
    }

    @AuraEnabled
    public static List<Opportunity> getoppdetails(String id){
        try {
            List<opportunity> opp=[SELECT Id,name,stagename,amount FROM Opportunity WHERE AccountId=:id];
            return opp;
        } catch (Exception e) {
           return null;
        }
    }
}