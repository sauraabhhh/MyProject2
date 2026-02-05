/**
 * @description       : 
 * @author            : ChangeMeIn@UserSettingsUnder.SFDoc
 * @group             : 
 * @last modified on  : 12-15-2025
 * @last modified by  : ChangeMeIn@UserSettingsUnder.SFDoc
**/
public with sharing class AsyncApex implements Database.Batchable<Contact>,Database.allowsCallouts,Database.stateful {
    public AsyncApex() {

    }

    public integer count=0;

    @future(callout=true)
    public static void futureExecute(){
        System.debug('hello');
        for(Integer i=0;i<5;i++){
            System.debug(i);
        }

        Http h=new Http();
        HttpRequest req =new HttpRequest();
        req.setEndpoint('https://api.postalpincode.in/pincode/403507');
        req.setMethod('GET');

        HttpResponse response=h.send(req);
        if(response.getStatusCode()==200){
            System.debug(response.getBody());
            System.debug(JSON.deserializeUntyped(response.getBody()));
        }
        else{
            System.debug('bye');
        }


        for(integer i=0;i<150;i++){
            Contact c=[SELECT id FROM Contact Limit 1];
        }
    }

    /* public void execute(QueueableContext qc){
        System.debug(AsyncInfo.getCurrentQueueableStackDepth());
        System.debug('hello Saurabh');
        //System.enqueueJob(new AsyncApex());
    }
 */
/* 
    public Database.QueryLocator start(Database.BatchableContext bc){
        system.debug('start');
        return Database.getQueryLocator('SELECT id,lastname from Contact');
    } */


    public Iterable<Contact> start(Database.BatchableContext bc){
        system.debug('start');
        return [SELECT id,lastname from Contact];
    }

    public void execute(Database.BatchableContext bc,List<Contact> cont){
        System.debug('inside batch');
        system.debug(++count);
        for(Contact c:cont){
            System.debug(c.LastName);
        }
    }


    public void finish(Database.BatchableContext bc){
        System.debug('completed');
        AsyncApexJob job=[SELECT id From AsyncApexJob where id=:bc.getJobId()];
        System.debug('job id '+job.id);
    }

}