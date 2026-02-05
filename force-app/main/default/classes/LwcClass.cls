/**
 * @description       : 
 * @author            : ChangeMeIn@UserSettingsUnder.SFDoc
 * @group             : 
 * @last modified on  : 01-30-2026
 * @last modified by  : ChangeMeIn@UserSettingsUnder.SFDoc
**/
public with sharing class LwcClass {
   /*  @AuraEnabled(Cacheable=true)
    public static List<Account> getAccount(){
        try {
            List<Account> acc=[SELECT id,Name,Industry,Phone,Rating FROM ACCOUNT WHERE Name='dw'];
            return acc;
        } catch (Exception e) {
            System.debug(e.getMessage());
            return null;
        }
    }   

    @AuraEnabled
    public static Integer createAcc(String name){
        system.debug('inside');
        List<Account> accList=new List<Account>();
        if(name!=Null){
            Account a=new Account(Name=name);
            accList.add(a);
        }
        system.debug('inside');
        if(!accList.isEmpty()){
            insert accList;
            system.debug('insertion done');
            return 1;
        }
        else {
            return 0;
        }
    }

    @AuraEnabled(cacheable=true)
    public static List<Contact> getContacts(){
        try {
            List<Contact> con=[SELECT Id,Name,Phone FROM Contact];
            return con;

        } catch (Exception e) {
            return null;
        }
    } */

    @AuraEnabled(cacheable=true)
    public static List<Account> getAccounts(){
        try {
            List<Account> accts=[SELECT Id,Name From Account Limit 5];
            return accts;
        } catch (Exception e) {
            throw new AuraHandledException(e.getMessage());
        }
    }

    @AuraEnabled(cacheable=true)
    public static List<Account> getAccountsParams(String id){
        try {
            List<Account> accts=[SELECT Id,Name From Account where id=:id];
            return accts;
        } catch (Exception e) {
            throw new AuraHandledException(e.getMessage());
        }
    }

    @AuraEnabled
    public static Account updateRecordApex(String id){
        try {
            Account acct=[SELECT Id,Name From Account WHERE Id=:id];
            acct.Name+=' Up';
            update acct;
            return acct;
        } catch (Exception e) {
            throw new AuraHandledException(e.getMessage());
        }
    }
}