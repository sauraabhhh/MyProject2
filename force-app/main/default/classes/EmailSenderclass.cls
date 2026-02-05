public with sharing class EmailSenderclass implements Database.Batchable<sObject> {

    public class InnerClass{
        @invocableVAriable
        public List<LoyaltyProgramMember> programMember;
    }

    public EmailSenderclass() {

    }

    public Database.QueryLocator start(Database.BatchableContext BC){
        return Database.getQueryLocator('SELECT Id,MembershipNumber,ContactId from LoyaltyProgramMember where birthday_today__c =true  and ProgramId=\'0lpdL00000022aPQAQ\'');
    }

    public void execute(Database.BatchableContext BC,List<LoyaltyProgramMember> scope){
        System.debug(scope);
        system.debug('inside');

        List<EmailSenderclass.InnerClass> aa=new List<EmailSenderclass.InnerClass>();
        EmailSenderclass.innerClass a= new EmailSenderclass.innerClass();
        a.programMember=scope;
        aa.add(a);


        EmailSenderclass.creditBirthdayPoints(aa);
    }

    public void finish(Database.BatchableContext BC){
    }

    
    public static void sendEmail(List<Id> membersIds){
        List<LoyaltyProgramMember> contactIds=[SELECT ContactId FROM LoyaltyProgramMember WHERE Id IN:membersIds];
        List<Id> emails=new List<Id>();
        for(LoyaltyProgramMember c:contactIds){
            emails.add(c.ContactId);
        }

        Messaging.MassEmailMessage massEmail=new Messaging.MassEmailMessage();
        massEmail.setTargetObjectIds(emails);
        massEmail.setTemplateId('00XdL00000L2M0LUAV');
        massEmail.setSaveAsActivity(false);
        Messaging.SendEmailResult [] result=Messaging.sendEmail(new Messaging.MassEmailMessage[] {massEmail});
    }


    @invocableMethod(label='Birthday Email')
    public static void creditBirthdayPoints(List<InnerClass> var){
        System.debug('hello');
        SYstem.debug(var);
        JournalSubType journalSubTypes = [SELECT Id,JournalTypeId FROM JournalSubType WHERE Name='Birthday Reward'];
        List<LoyaltyProgramMember> programMembers=var[0].programMember;
        List<TransactionJournal> transJournalForNewMember=new List<TransactionJournal>();
        Map<Id,TransactionJournal> mapJournalStatus=new Map<Id,TransactionJournal>();

        for(LoyaltyProgramMember member:programMembers){
            TransactionJournal journal=new TransactionJournal();
            journal.JournalSubTypeId=journalSubTypes.Id;
            journal.JournalTypeId=journalSubTypes.JournalTypeId;
            journal.ActivityDate=Date.today();
            journal.MemberId=member.Id;
            journal.Status='Processed';
            transJournalForNewMember.add(journal);
        }

        insert transJournalForNewMember;

        for(TransactionJournal memeberJournal:transJournalForNewMember){
            SYstem.debug('put');
             mapJournalStatus.put(memeberJournal.Id,memeberJournal);
        }


        List<LoyaltyManagement.PointsInput> pointsInput=new List<LoyaltyManagement.PointsInput>();

        Date d=Date.today().addMonths(1);
        String expiryDate=d.year()+'-'+d.month()+'-'+d.day();

        for(TransactionJournal memeberJournal:transJournalForNewMember){
            LoyaltyManagement.PointsInputBuilder inputBuilder=new LoyaltyManagement.PointsInputBuilder();
            System.debug('transac = '+memeberJournal.Id);
            inputBuilder.setJournalId(memeberJournal.Id);
            inputBuilder.setLoyaltyProgramMemberId(memeberJournal.MemberId);
            inputBuilder.setPoints(100);                                        //credits 100 points to new users
            inputBuilder.setProgramCurrencyName('Maple Points');
            inputBuilder.setProgramName('MapleMart Rewards');
            //inputBuilder.setPointsExpirationDate(expiryDate);
            pointsInput.add(inputBuilder.build());
        }

        List<LoyaltyManagement.CreditPointsOutput> creditedPoints=LoyaltyManagement.LoyaltyResources.creditPoints(pointsInput);
        
        List<Id> failedJournals=new List<Id>();

        List<Id> newMembers=new List<Id>();

        System.debug('chedit points output '+creditedPoints);

        for(LoyaltyManagement.CreditPointsOutput output:creditedPoints){
            System.debug(output.getCurrencyName());
            System.debug(output.getLoyaltyProgramMemberId());
            System.debug(output.getProgramName());

            if(output.isSuccess()){
                System.debug('sucesfully credited');
                newMembers.add(output.getLoyaltyProgramMemberId());
            }

            else{
                //System.debug(output.getErrors());
                SYstem.debug('inside failed');
                failedJournals.add(output.getJournalId());
            }
        }
        
        if(!failedJournals.isEmpty()){
            List<TransactionJournal> journals= new List<TransactionJournal>();
            for(Id journalId:failedJournals){
                TransactionJournal journal=mapJournalStatus.get(journalId);
                System.debug(journal.status);
                System.debug(journal.JournalSubTypeId);
                journal.Status='Error';
                journals.add(journal);
            }
            update journals;
        }

        EmailSenderclass.sendEmail(newMembers);
    }
}