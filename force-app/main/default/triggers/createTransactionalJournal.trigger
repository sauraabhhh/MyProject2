trigger createTransactionalJournal on Coffee_Transaction__c (after insert) {
    if (Trigger.isAfter && Trigger.isInsert) {
        LoyaltyProgram programId=[SELECT Id FROM LoyaltyProgram WHERE Name='Trailblazer Coffee Club' LIMIT 1];
        JournalSubType journalTypeId=[SELECT Id,Journaltype.Id,Name FROM journalSubtype WHERE Name ='Purchase'];

        List<TransactionJournal> journals=new List<TransactionJournal>();
        Map<Id,Coffee_Transaction__c> transactionMap=Trigger.newMap;

        List<Id> transactionIds=new List<Id>(transactionMap.keySet());
        
        for(Id coffeeIds:transactionIds){
            TransactionJournal j=new TransactionJournal();
            j.TransactionAmount=transactionMap.get(coffeeIds).Amount__c;
            j.Transaction_Date__c=transactionMap.get(coffeeIds).TransactionDate__c;
            j.ActivityDate=Datetime.now();
            j.Status='Pending';
            J.LoyaltyProgramId=programId.Id;
            J.MemberId=transactionMap.get(coffeeIds).MemberId__c;
            j.JournalTypeId=journalTypeId.Journaltype.Id;
            j.journalSubTypeId=journalTypeId.Id;
            journals.add(j);
        }

        insert journals;
    }
}
