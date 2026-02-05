public with sharing class practice {
/*     @auraEnabled
    public static List<Contact> getContact(String Name,String Email){
        List<Contact> con=[select Id,Name FROM Contact WHERE LastName=:Name];
        return con;
    }

    @auraEnabled(cacheable=true)
    public static List<Contact> getcontactList(String Name){
         List<Contact> con=[select Id,Name FROM Contact where LastName=:Name];
         return con;
    } */

    private String Id,LastName;
    public practice(String i,String n){
        Id=i;
        LastName=n;
    }
}