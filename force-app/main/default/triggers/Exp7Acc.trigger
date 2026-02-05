trigger Exp7Acc on Account (after update,before delete) {
    if(trigger.isUpdate && trigger.isAfter){
        List<Account> old_acc=trigger.old;
        List<Account> new_acc=trigger.new;
        map<Id,Account>new_map=trigger.newMap;
        System.debug('tri');
        Exp7Acc.updateIt(old_acc,new_acc,new_map);
    }
    else if(trigger.isDelete && trigger.isBefore){
        List<Account>old_acc=trigger.old;
        System.debug('hie');
        Exp7Acc.deleteIt(old_acc);
    }
}