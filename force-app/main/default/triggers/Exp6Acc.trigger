trigger Exp6Acc on Account (after update) {
    if(trigger.isAfter && trigger.isUpdate){
        List<Account>old_val=trigger.old;
        List<Account>new_val=trigger.new;
        Exp6Acc.updated(old_val,new_val);
    }
}