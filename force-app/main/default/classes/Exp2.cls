public with sharing class Exp2 {
    public static void beforeInsert(List<Opportunity>newOpp){
        for(Opportunity o:newOpp){
            if(o.Amount>=100000 && o.Amount<=500000)
                o.Description='Hot opportunity';
        }
    }
}