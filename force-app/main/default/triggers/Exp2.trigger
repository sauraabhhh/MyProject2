trigger Exp2 on Opportunity (before insert) {
    if(trigger.isInsert && trigger.isBefore){
        List<Opportunity> newOpp=trigger.new;
        Exp2.beforeInsert(newOpp);
    }
}