/**
 * @description       : 
 * @author            : ChangeMeIn@UserSettingsUnder.SFDoc
 * @group             : 
 * @last modified on  : 01-05-2026
 * @last modified by  : ChangeMeIn@UserSettingsUnder.SFDoc
**/
public with sharing class AccountTriggerHandler {
    public AccountTriggerHandler() {

    }


    public static void updateMailingAddress(List<Account> oldAcc,List<Account> newAcc,map<Id,Account> newMap){

        
        List<Id> accIds=new List<Id>();

        for(Integer i=0;i<oldAcc.size();i++){
            if(oldAcc[i].BillingStreet!=newAcc[i].BillingStreet){
                System.debug(oldAcc[i].Name);
                System.debug('inside');
                accIds.add(newAcc[i].Id);
            }

            System.debug(accIds.size());

            List<Contact> relatedContacts=[SELECT id,Name,MailingStreet,AccountId FROM Contact WHERE AccountId in :accIds];

            List<Contact> updatedCont=new List<Contact>();

            for(Contact c:relatedContacts){
                System.debug(newMap.get(c.AccountId).BillingStreet);
                c.MailingStreet=newMap.get(c.AccountId).Billingstreet;
                updatedCont.add(c);
            }

            update updatedCont;
        }
    }

    public static void updateRelatedOwners(List<Account> oldAcc, List<Account> newAcc){

        Set<Id> accIds=new Set<Id>();
        Map<Id,Id> mapAccIdToOWner=new Map<Id,Id>();

        for(Integer i=0;i<oldAcc.size();i++){
            if(oldAcc[i].OwnerId!=newAcc[i].OwnerId){
                accIds.add(newAcc[i].Id);
                mapAccIdToOWner.put(oldAcc[i].Id, newAcc[i].OwnerId);
            }
        }

        List<Opportunity> accOpportunity=[SELECT id,OwnerID,AccountID,StageName From Opportunity where AccountId=:mapAccIdToOWner.keySet()];
        List<Case> accCase=[SELECT id,OwnerID,AccountId,Status From Case where AccountId=:mapAccIdToOWner.keySet()];

        List<Case> caseToUpdate=new List<Case>();
        List<Opportunity> oppToUpdate=new List<Opportunity>();

        for(Case c:accCase){
            if(c.Status!='Closed'){
                c.OwnerId=mapAccIdToOWner.get(c.AccountId);
                System.debug(c.Id+' is updating');
                caseToUpdate.add(c);
            }
        }


        for(Opportunity o:accOpportunity){  
            if(o.StageName!='Closed Won' && o.StageName!='Closed Lost'){
                o.OwnerId=mapAccIdToOWner.get(o.AccountId);
                System.debug(o.id+' is updating');
                oppToUpdate.add(o);
            }
        }

        update caseToUpdate;
        update oppToUpdate;

    }


    public static void preventDelete(List<Account> oldAcc){
        List<Id> acctId=new List<Id>();
        Map<Id,Integer> acctNotToDelete=new Map<ID,Integer>();

        for(Account a:oldAcc){
            acctId.add(a.Id);
        }

        AggregateResult [] contactsGrouped=[SELECT COUNT(id) size,AccountId FROM Contact WHERE AccountId in :acctId  group by AccountId having COUNT(id)>5];

        for(AggregateResult aggr:contactsGrouped){
                //acctNotToDelete.add((String)aggr.get('AccountId'));
            acctNotToDelete.put((String)aggr.get('AccountId'), (Integer) aggr.get('size'));
        }

        //List<Account> acct=[SELECT id FROM Account WHERE id=:acctNotToDelete.keySet()];

        for(Account a:oldAcc){
            if(acctNotToDelete.containsKey(a.ID)){
                a.addError('Cannot delete');
            }
        }
    }


    public static void autoCreateContact(List<Account> oldAcc,List<Account> newAcc){

        Map<Id,String> accMap=new Map<Id,String>();

        for(Integer i=0;i<oldAcc.size();i++){
            if(oldAcc[i].Industry!=newAcc[i].Industry && newAcc[i].Industry=='Finance'){
                accMap.put(newAcc[i].Id, newAcc[i].Name);
            }
        }

        List<Contact> autoCreatedContacts=new List<Contact>();

        for(Account a:newAcc){
            if(accMap.containsKey(a.Id)){
                Contact c =new Contact(lastname='Auto created contact '+a.Name);
                c.AccountId=a.id;
                autoCreatedContacts.add(c);
            }
        }

        insert autoCreatedContacts;
    }



    public static void preventUpdate(List<Account> oldAcc, List<Account> newAcc,Map<Id,Account> oldMap){

        List<Id> accId=new List<Id>();
        
        for(Integer i=0;i<oldAcc.size();i++){
            if((oldAcc[i].Type=='Customer - Channel' || oldAcc[i].Type=='Customer - Direct') && newAcc[i].Type=='Prospect'){
                accId.add(oldAcc[i].Id);
            }
        }

        List<Opportunity> singleClosedOppo = [SELECT AccountId FROM Opportunity WHERE StageName='Closed Won' and AccountId=:accId];

        set<Id> accountSingleOpp=new Set<Id>();

        for(Opportunity o:singleClosedOppo){
            accountSingleOpp.add(o.AccountId);
        }


        for(Account a:newAcc){
            if(accountSingleOpp.contains(a.Id)){
                a.addError('Closed Won present');
            }
        }
    }
}