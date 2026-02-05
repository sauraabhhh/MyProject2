trigger ExecuteProgramProcess on TransactionJournal (after insert) {
    if(Trigger.isInsert && Trigger.isAfter){
        List<id> ids=new List<id>();
        
        for(TransactionJournal j:Trigger.new){
            ids.add(j.Id);
        }

        ClassForCoffeePurchase.pogramPRocess(ids);
    }
}