public with sharing class Exp7Acc {
 public static void updateIt(List<Account>accts,List<Account>new_acc,map<Id,Account>mapp){
    System.debug('hi');

    map<Id,Account> mappy=new map<Id,Account>();
    for(integer i=0;i<new_acc.size();i++){
        System.debug('checking');
        if(accts[i].BillingCity!=new_acc[i].BillingCity ||accts[i].BillingState!=new_acc[i].BillingState ||accts[i].BillingCountry!=new_acc[i].BillingCountry ||accts[i].BillingPostalCode!=new_acc[i].BillingPostalCode ||accts[i].BillingStreet!=new_acc[i].BillingStreet){
           mappy.put(new_acc[i].Id,new_acc[i]);
           System.debug('inside');
        }
        else{
            System.debug(accts[i].BillingCity);
            System.debug(new_acc[i].BillingAddress);
            System.debug('something');
        }
    }
    System.debug('hi');
    list<contact> con=new list<contact>();
    list<Account> acc=[SELECT Id,(SELECT MailingCity,MailingPostalCode,MailingCountry,MailingStreet FROM Contacts) FROM Account WHERE Id IN :mappy.keySet()];
    for(Account a:acc){
        for(Contact c:a.Contacts){
            System.debug('con');
            c.MailingCity=mappy.get(a.Id).BillingCity;
            c.MailingPostalCode=mappy.get(a.Id).BillingPostalCode;
            c.MailingStreet=mappy.get(a.Id).BillingStreet;
            c.MailingState=mappy.get(a.Id).BillingState;
            c.MailingCountry=mappy.get(a.Id).BillingCountry;
            con.add(c);
        }
        System.debug('hi');
    }
    update con;
 }

 public static void deleteIt(list<Account>acc){
    for(Account a:acc){
       if(a.createdDate.date().daysBetween(date.today())==7){
        System.debug(a.createdDate.date().daysBetween(date.today()));
        a.addError('created 7 days back');
       }
    }
 }
}