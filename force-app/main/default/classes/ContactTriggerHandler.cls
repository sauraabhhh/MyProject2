/**
 * @description       : 
 * @author            : ChangeMeIn@UserSettingsUnder.SFDoc
 * @group             : 
 * @last modified on  : 01-10-2026
 * @last modified by  : ChangeMeIn@UserSettingsUnder.SFDoc
**/
public with sharing class ContactTriggerHandler {
    public ContactTriggerHandler() {

    }

    public static void makeActive(List<Contact> newCon){
        List<Id> conIds=new List<Id>();

        for(Contact c:newCon){
            if(c.isPrimary__c && c.AccountId!=null){
                conIds.add(c.AccountId);
            }
        }

        List<Contact> contactsToUpdate=[SELECT id,isPrimary__c FROM Contact WHERE AccountId IN :conIds AND isPrimary__c=true];

        for(Contact c:contactsToUpdate){
            c.isPrimary__c=false;
        }

        update contactsToUpdate;
    }


    public static void updateAccountStatus(List<Contact> newContact){
        
        Set<Id> accIds=new Set<Id>();

        for(Contact c:newContact){
            if(c.AccountId!=null){
                accIds.add(c.AccountId);
            }
        }

        List<Contact> relatedContactcs=[SELECT AccountId,inActive__c FROM Contact WHERE AccountId In :accIds];

        Set<Id> nonDormantAccts=new Set<Id>();

        for(Contact c:relatedContactcs){
            if(!c.inActive__c){
                nonDormantAccts.add(c.AccountId);
            }
        }

        List<Account> accts=[SELECT Status__c,Dormant_date__c FROM Account WHERE Id IN :accIds];


        for(Account a:accts){
            if(nonDormantAccts.contains(a.Id)){
                a.Status__c='Normal';
            }
            else{
                a.Status__c='Dormant';
                a.Dormant_date__c=Date.today();
            }
        }

        update accts;


       /*  List<Id> dormantAccts=new List<Id>();

        for(Id accId:accIds){
            if(!nonDormantAccts.contains(accId)){
                dormantAccts.add(accId);
            }
        }

        List<Account> accts=[SELECT Status__c,Dormant_date__c FROM Account WHERE Id IN :dormantAccts];

        List<Account> updateAccounts=new List<Account>();

        for(Account a:accts){
            a.Status__c='Dormant';
            a.Dormant_date__c=Date.today();
            updateAccounts.add(a);
        }

        List<Account> acctsNonDormant=[SELECT Status__c,Dormant_date__c FROM Account WHERE Id IN :nonDormantAccts];

        for(Account a:acctsNonDormant){
            a.Status__c='Normal';
            updateAccounts.add(a);
        }

        update updateAccounts; */

    }



    public static void updateCaseEmail(List<Contact> oldContact,List<Contact> newContact){
        
        Map<Id,String> contactIds=new Map<Id,String>();

        for(Integer i=0;i<oldContact.size();i++){
            if(oldContact[i].Email!=newContact[i].Email){
                contactIds.put(newContact[i].Id, newContact[i].Email);
            }
        }

        List<Case> cases=[SELECT Contact_Email__c,ContactId FROM Case WHERE ContactId in :contactIds.keySet() AND Status!='Closed'];

        for(Case c:cases){
            c.Contact_Email__c=contactIds.get(c.ContactId);
        }

        update cases;
    }


    public static void preventDeletetion(List<Contact> conts){

        set<Id> contactIds=new Set<Id>();

        for(Contact c:conts){
            contactIds.add(c.Id);
        }

        List<Account> accts=[SELECT Primary_Contact__c,Id FROM Account WHERE Primary_Contact__c in :contactIds];

        set<Id> actualContactIds=new Set<Id>();

        for(Account a:accts){
            actualContactIds.add(a.Primary_Contact__c);
        }

        for(Contact c:conts){
            if(actualContactIds.contains(c.Id)){
                c.addError('cannot delete the contact. Primary contact of an account');
            }
        }
    }
}