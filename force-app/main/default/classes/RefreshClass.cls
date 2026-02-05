public with sharing class RefreshClass {
    @AuraEnabled(cacheable=true)
    public static List<Contact> getContact(){
        List<Contact> con=[SELECT Id,LastName FROM Contact];
        return con;
    }

    @AuraEnabled(cacheable=false)
    public static List<Contact>  getTheContact(String Id,String name){
        List<Contact> con=[SELECT Id,LastName FROM Contact WHERE Id=:Id];
        List<Contact> cc=new List<Contact>();

        for(Contact c:con){
            c.LastName=name;
            cc.add(c);
        }

        update cc;
        return cc;
    }
}