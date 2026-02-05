trigger Exp5Acc on Account (before insert,before update) {
    if(trigger.isInsert && trigger.isBefore){
        List<Account> newAccTobe=trigger.new;
        Exp5Acc.uponInsert(newAccTobe);
    }
    else if(trigger.isUpdate && trigger.isBefore){
        LIst<Account>newAcc=trigger.new;
        Exp5Acc.uponUpdate(newAcc);
    }
}