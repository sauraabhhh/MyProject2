trigger Exp9Opp on Opportunity (before update) {
    if(trigger.isUpdate && trigger.isbefore){
        Exp9Opp.updated(trigger.old,trigger.new);
    }
}