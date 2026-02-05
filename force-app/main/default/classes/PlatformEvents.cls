public with sharing class PlatformEvents {
    public PlatformEvents() {
      /*   List<PlatformEvent__e> events=new List<PlatformEvent__e>();
        PlatformEvent__e evt=new PlatformEvent__e();
        evt.Age__c=24;
        evt.Event_Name__c='Saurabh Parab';
        evt.isEligible__c=true;

        events.add(evt);
        System.debug('good');

        List<Database.SaveResult> results=EventBus.publish(events);

        System.debug('good');

        for(Database.SaveResult sr:results){
            if(sr.isSuccess()){
                System.debug('success'+ sr);
            }
            else{
                System.debug(sr.getErrors());
                System.debug(sr.getId());
            }
        }

        System.debug(Limits.getPublishImmediateDML()); */
    
        List<CompleteTransaction__e> events=new List<CompleteTransaction__e>();
        CompleteTransaction__e evt=new CompleteTransaction__e();
        evt.isWorking__c=false;
        events.add(evt);

        CompleteTransaction__e evtt=new CompleteTransaction__e();
        evtt.isWorking__c=true;
        events.add(evtt);

        
        System.debug('good');

        List<Database.SaveResult> results=EventBus.publish(events,new PLatformEventHandler());
        
        System.debug('good');
       
        for(Database.SaveResult sr:results){
            if(sr.isSuccess()){
                System.debug('success'+ sr);
            }
            else{
                System.debug(sr.getErrors());
                System.debug(sr.getId());
            }    
        }


        //System.debug(Limits.getDmlStatements());
        
    }
}