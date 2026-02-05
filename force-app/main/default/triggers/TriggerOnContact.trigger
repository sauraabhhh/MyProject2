trigger TriggerOnContact on Contact (before insert,after insert) {
    if(trigger.isBefore && trigger.isInsert){
        List<Contact> cont=trigger.new;
        TriggerHandlerForContact.forBeforeInsert(cont);
    }   
    else{
        List<Contact>con=trigger.new;
        TriggerHandlerForContact.forAfterInsert(con);
    }
}