public with sharing class Exp3 {
   public static void insertCase(List<Case> newCase){
    map<Id,String> m=new map<Id,String>();
    for(Case c:newCase){
        if(c.AccountID!=NULL){
            String v=(String)c.CaseNumber;
            m.put(c.AccountID,v);
        }
    }
    List<Account> caseAcc=[SELECT Id,Latest_Case_Number__c FROM Account WHERE Id IN:m.keySet()];
    for(Account a:caseAcc){
        a.Latest_Case_Number__c=m.get(a.Id);
    }
    update caseAcc;
}
}