trigger PlatformEventTrigger on PlatformEvent__e (after insert) {
    if(Trigger.isInsert && Trigger.isAfter){
        List<PlatformEvent__e> events=Trigger.new;
        PlatformEventTriggerHandler.afterInsert(events);
    }
}