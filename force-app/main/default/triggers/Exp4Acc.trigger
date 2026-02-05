trigger Exp4Acc on Account (before insert,before update) {
    if(trigger.isBefore){
        if(trigger.isInsert){
            list<Account>accts=trigger.new; 
            Exp4Acc.insertCopy(accts);
        }
        else if(trigger.isUpdate){
            list<Account>oldAcc=trigger.old;
            list<Account>newAcc=trigger.new;
            Exp4Acc.updateCopy(oldAcc,newAcc);
        }
    }
}