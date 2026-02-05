public with sharing class Exp9Opp {
    public Exp9Opp() {

    }
    public static void updated(list<Opportunity>old_opp,list<Opportunity>new_opp){
        for(integer i=0;i<old_opp.size();i++){
            if(old_opp[i].StageName!=new_opp[i].StageName && new_opp[i].StageName=='Closed Lost' && new_opp[i].Description==null)
                new_opp[i].addError('cannot');
        }
    }
}