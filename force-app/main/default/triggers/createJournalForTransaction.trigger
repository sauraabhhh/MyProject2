trigger createJournalForTransaction on CoffeePurchase__c (after insert) {
    if(Trigger.isInsert && Trigger.isAfter){
        ClassForCoffeePurchase.createTransactionalJournal(Trigger.new);
    }
}