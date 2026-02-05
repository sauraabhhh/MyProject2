trigger Exp1 on Account (before insert,after insert,before update) {
    if(trigger.isInsert && trigger.isBefore){
        List<Account> acc=trigger.new;
        Exp1.beforeInsert(acc);
    }
    else if(trigger.isInsert && trigger.isAfter){
        List<Account>acc=trigger.new;
        Exp1.afterInsert(acc);
    }
    else if(trigger.isUpdate && trigger.isBefore){
        List<Account>accToUpdate=trigger.old;
        List<Account>accUpdated=trigger.new;
        Exp1.beforeUpdate(accToUpdate,accUpdated);
    }
}