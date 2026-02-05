trigger Exp3 on Case (after insert) {
    if(trigger.isInsert && trigger.isAfter){
        List<Case> c=trigger.new;
        Exp3.insertCase(c); 
    }
}