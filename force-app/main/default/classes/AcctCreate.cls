public with sharing class AcctCreate {
  @AuraEnabled
  public static Account CreateAcc(Account acc){
    try {
        insert acc;
        Account acct=[SELECT id,Name,Industry,Phone FROM Account WHERE Id=:acc.Id];
        return acct;
    } 
    catch (Exception e) {
       return null;
    }
  }


  @AuraEnabled
  public static Account getAccounts(String accId){
  Account a=new Account();
    try {
      a=[SELECT id,name,Industry,Phone FROM Account WHERE Id=:accId];
      return a;
    } 
    catch (Exception e) {
      return null;
    }
  }
}