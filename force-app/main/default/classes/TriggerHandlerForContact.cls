public with sharing class TriggerHandlerForContact {
    public static void forBeforeInsert(List<Contact>cont ){
        for(Contact con:cont){
            if(con.Description==null){
                con.Description='Adding a contact Dsription';
            }
        }
    }

    public static void forAfterInsert(List<contact>con){
        List<Opportunity> oppToAdd=new List<Opportunity>();
        for(Contact contc:con){
            Opportunity newOpp=new Opportunity(NAme='Opportunity '+contc.Name,StageName='Prospecting',CloseDate=System.today());
            newOpp.ContactId=contc.Id;
            oppToAdd.add(newOpp);
        }
        insert oppToAdd;
    }
}


