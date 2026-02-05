/**
 * @description       : 
 * @author            : ChangeMeIn@UserSettingsUnder.SFDoc
 * @group             : 
 * @last modified on  : 01-10-2026
 * @last modified by  : ChangeMeIn@UserSettingsUnder.SFDoc
**/
trigger ContactTrigger on Contact (before insert,after insert,after update,before delete) {
    if(Trigger.isBefore){
        if(Trigger.isInsert){
            ContactTriggerHandler.makeActive(Trigger.new);
        }

        if(Trigger.isDelete){
            ContactTriggerHandler.preventDeletetion(Trigger.old);       
        }
    }

    if(Trigger.isAfter){
        if(Trigger.isInsert || Trigger.isUpdate){
            ContactTriggerHandler.updateAccountStatus(Trigger.new);
        }

        if(Trigger.isUpdate){
            ContactTriggerHandler.updateCaseEmail(Trigger.old,Trigger.new);
        }
    }
}