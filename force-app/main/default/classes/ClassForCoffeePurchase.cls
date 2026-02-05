public with sharing class ClassForCoffeePurchase implements Queueable,Database.AllowsCallouts{
  private String jsonString;

    public ClassForCoffeePurchase(String str) {
        jsonString=str;
    }

    public static void createTransactionalJournal(List<CoffeePurchase__c> coffeePurchase){

        LoyaltyProgram program=[SELECT Id from LoyaltyProgram WHERE Name='Trailblazer Coffee Program' LIMIT 1];
        JournalType journalType=[SELECT id FROM JournalType WHERE Name='Accrual' LIMIT 1];
        JournalSubType journalSubType=[SELECT id FROM JournalSubType WHERE Name='Purchase' LIMIT 1];

        List<TransactionJournal> transactionalJournals=new List<TransactionJournal>();

        for(CoffeePurchase__c cp:coffeePurchase){
            if(cp.Bill_Amount__c>=200){
                TransactionJournal journal=new TransactionJournal();
                journal.TransactionAmount=cp.Bill_Amount__c;
                journal.ActivityDate=cp.createdDate;
                journal.MemberId=cp.LoyaltyMemberId__c;
                journal.LoyaltyProgramId=program.Id;
                journal.JournalTypeId=journalType.Id;
                journal.JournalSubTypeId=journalSubType.Id;
                journal.Status='Pending';
                transactionalJournals.add(journal);
            }

        }

        if(!transactionalJournals.isEmpty()){
            insert transactionalJournals;
        }
    }

    @future(callout=true)
    public static void pogramPRocess(List<Id> createdJournals){
        JSONGenerator gen = JSON.createGenerator(true); // 'true' = pretty print
        gen.writeStartObject(); // {

        gen.writeFieldName('inputs');
        gen.writeStartArray(); // "inputs": [

        for (Id j : createdJournals) {
            gen.writeStartObject(); // {
            gen.writeStringField('transactionJournalId', j);
            gen.writeEndObject();   // }
        }

        gen.writeEndArray(); // ]
        gen.writeEndObject(); // }


        http h=new http();
        HttpRequest req=new HttpRequest();
        req.setEndpoint('callout:namedLoyalty/services/data/v64.0/actions/standard/runProgramProcessForTransactionJournal');
        req.setMethod('POST');
        req.setHeader('Content-Type', 'application/json');
        req.setBody(gen.getAsString());
        HttpResponse res=h.send(req);
        if(res.getStatusCode()==200){
            String jsonString=res.getBody();
        }
        SYstem.debug('helo');
    }



    @InvocableMethod(label='tier processing' callout=true)
    public static void tierPRocessing(List<Id> ids){
        SYstem.debug('Inside');

     /*    List<TransactionJournal> journals=new List<TransactionJournal>();
        for(List<TransactionJournal> j:journal){
            journals.addAll(j);
        } */
        List<TransactionJournal> journals=[SELECT id,MemberId from TransactionJournal where Id IN:ids];
        

      /*   List<TransactionJournal> journals = new List<TransactionJournal>();
        for (JournalWrapper wrap : inputList) {
            journals.addAll(wrap.journals);
        } */

        //List<TransactionJournal> journals=journal[0];
        JSONGenerator gen=JSON.createGenerator(true);
        gen.writeStartObject();
        gen.writeFieldName('inputs');
        gen.writeStartArray();

        for(TransactionJournal j:journals){
            gen.writeStartObject();
            gen.writeStringField('LoyaltyProgramMemberId',j.MemberId);
            gen.writeStringField('ProgramName','Trailblazer Coffee Program');
            gen.writeStringField('ProgramCurrencyName','Qualifying points');
            gen.writeEndObject();
        }

        gen.writeEndArray();
        gen.writeEndObject();
        System.debug('going outside');
        //getPoints(gen.getAsString());

        ClassForCoffeePurchase c=new ClassForCoffeePurchase(gen.getAsString());
        Id job=System.enqueueJob(c);
        System.debug('job id'+job);
    }


    public void execute(QueueableContext qc){
        Http h=new Http();
        HttpRequest req=new HttpRequest();
        req.setEndpoint('callout:namedLoyalty/services/data/v64.0/actions/standard/getPointsBalance');
        req.setMethod('POST');
        req.setHeader('Content-Type', 'application/json');
        req.setBody(jsonString);
        HttpResponse resp=h.send(req);

        if(resp.getStatusCode()==200){
            String jsonString=resp.getBody();
            List<VariableClass> points=(List<VariableClass>)JSON.deserialize(jsonString,List<VariableClass>.class);
            for(VariableClass v:points){
                if(v.isSuccess){
                    Contact c=new Contact();
                    c.LastName='saurabhp'+v.outputValues.PointsBalance;
                    //insert c;
                }
            }
        }
    }
}