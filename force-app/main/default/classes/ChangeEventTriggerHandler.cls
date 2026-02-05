public with sharing class ChangeEventTriggerHandler {
    public static void afterInsert(List<ContactChangeEvent> changeEVents){

        List<Task> allTask=new List<Task>();

        for(ContactChangeEvent event:changeEVents){
            EventBus.ChangeEventHeader header=event.ChangeEventHeader;

            if(header.changetype=='CREATE'){
                Task t=new Task();
                t.Subject='Test CDC 3';
                alltask.add(t);
            }

            else if(header.changetype=='UPDATE'){
                for(String field:header.changedfields){
                    if(field=='Email'){
                        for(String recordId:header.recordids){
                            Task t=new Task();
                            t.Subject='Test CDC 3';
                            t.WhoId=recordId;
                            alltask.add(t);
                        }
                    }
                }
            }
        }

        insert allTAsk;
    }
}