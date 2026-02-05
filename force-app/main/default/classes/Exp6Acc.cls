public with sharing class Exp6Acc {
    public static void updated(list<Account>accts,list<Account>AcctoBe){
        set<Account> acc=new set<Account>();
        map<id,String> m=new map<id,String>();

        for(integer i=0;i<accts.size();i++){
            if(accts[i].Phone!=AcctoBe[i].Phone)
                m.put(AcctoBe[i].Id,AcctoBe[i].Phone);    
        }

        list<Contact> con=[SELECT AccountId,Id,HomePhone FROM Contact WHERE AccountId in :m.keySet()];
        for(Contact c:con){
            c.HomePhone=m.get(c.AccountID);
        }
        update con;
/*
    set<id> accId=new set<id>();
    for(integer i=0;i<accts.size();i++){
        if(accts[i].Phone!=AcctoBe[i].Phone)
             accId.add(AcctoBe[i].Id);
    }
    list<Contact> c=new list<Contact>();
    list<Account>acct=[SELECT Phone,Id,(SELECT HomePhone FROM Contacts) FROM Account WHERE ID IN :accId];
    for(Account a:acct){
        for(integer i=0;i<a.Contacts.size();i++){
            a.Contacts[i].HomePhone=a.Phone;
            c.add(a.Contacts[i]);
        }
    }
    update c;*/

    }
}