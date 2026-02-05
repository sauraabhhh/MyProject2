trigger ChnageEventTrigger on Sales_Rep__chn (after insert) {
    if(Trigger.isInsert &&Trigger.isAfter){
        ChangeEventTriggerHandler.afterInsert(Trigger.new);
    }
}