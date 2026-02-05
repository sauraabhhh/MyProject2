/**
 * @description       : 
 * @author            : ChangeMeIn@UserSettingsUnder.SFDoc
 * @group             : 
 * @last modified on  : 01-05-2026
 * @last modified by  : ChangeMeIn@UserSettingsUnder.SFDoc
**/
trigger AccountTrigger on Account (after update,before delete,before update) {
    if(Trigger.isAfter){
        if(Trigger.isUpdate){
            List<Account> oldAcc=Trigger.old;
            List<Account> newAcc=Trigger.new;   
            AccountTriggerHandler.updateMailingAddress(oldAcc, newAcc,Trigger.newMap);
            AccountTriggerHandler.updateRelatedOwners(oldAcc, newAcc);
        }
    }

    if(Trigger.isBefore){
        if(Trigger.isDelete){
            AccountTriggerHandler.preventDelete(Trigger.old);
        }

        if(Trigger.isUpdate){
            AccountTriggerHandler.autoCreateContact(Trigger.old, Trigger.new);  
            AccountTriggerHandler.preventUpdate(Trigger.old,Trigger.new,Trigger.oldMap);  
        }
    }
}