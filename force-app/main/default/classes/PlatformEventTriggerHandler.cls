public with sharing class PlatformEventTriggerHandler {
    public PlatformEventTriggerHandler() {

    }

    public static void afterInsert(List<PlatformEvent__e> newEvents){
        List<PlatformEvent__e> events=newEvents;

        for(PlatformEvent__e evt:events){
            System.debug('Age: '+evt.Age__c);
            System.debug('Event Name: '+evt.Event_Name__c);
            System.debug('is Eligibe: '+evt.isEligible__c);
            System.debug(evt.EventUuid);
            System.debug('hello');
            System.debug(evt);
        }
    }
}