/*trigger FirstTrigger on Account (before insert,after insert) {
    //System.debug(trigger.new[0].name);
    //System.debug(trigger.new[0].Industry);
    if(trigger.isInsert){
        //System.debug(trigger.new[0].Industry);
        if(trigger.isBefore && trigger.new[0].Industry=='Media'){
            //auto insert fields
            trigger.new[0].Rating='Hot';
        }
        else if(trigger.isafter){
            Date da=Date.newInstance(2024,03,27);
            Opportunity o=new Opportunity(Name='Business Analyst',StageName='Qualification',CloseDate=da);
            o.AccountID=Trigger.new[0].Id;
            insert o;
            System.debug(Trigger.newMap);
        }
    }
}*/




/*trigger FirstTrigger on Account(before update,after update){
    List <Account> old_acc=Trigger.old;
    List<Account> new_acc=Trigger.new;
    if(Trigger.isUpdate){ 
        if(Trigger.isBefore)
            FirstClass.beforeinsert(old_acc,new_acc);
        else if(Trigger.isAfter)
            FirstClass.afterinsert(old_acc,new_acc);
    }
}*/





/*trigger FirstTrigger on Lead(before insert){
    if(Trigger.isBefore && Trigger.new[0].Sub_Status__c=='Converted to case'){
        Trigger.new[0].Sub_Status__c.addError('cannot be converted during inserting');
    }
}*/








/*trigger FirstTrigger on Contact(after insert,after delete){
    if(trigger.isInsert || trigger.isDelete){
        list<Contact> con=new list<Contact>();

        if(trigger.isInsert)
            con=trigger.new;
        else if(trigger.isDelete)
            con=trigger.old;

        set<Id> accId=new set<Id>();

            for(Contact c:con){
                if(c.AccountID!=null)
                    accId.add(c.AccountID);
            }   
    
        List<Account> acc=[SELECT Contact_Count__c,(SELECT Id FROM Contacts) FROM Account WHERE Id IN :accId];

        for(Account a:acc){
            a.Contact_Count__c=a.Contacts.size();
        }

        update acc;
    }
}*/








trigger FirstTrigger on Employee__c(after insert,before insert){
if(!FirstClass.isExecuted){
    if(trigger.isInsert){

        if(trigger.isBefore){
           FirstClass.total=trigger.new.size();
        }
        else{
            FirstClass.success=trigger.new.size();
            FirstClass.isExecuted=true;
        }
    }
}
 }
 
 
 
 /*trigger FirstTrigger on Employee__c(after undelete,before delete){
    if(trigger.isDelete && trigger.isBefore){
        list<Employee__c>emp=trigger.old;
        for(Employee__c e:emp){
            if(e.Active__c)
                e.addError('the employee is active');
        }
    }
    else if(trigger.isUndelete){
        list<Employee__c> emp=trigger.new;
        list<Employee__c> empToUpdate=new list<Employee__c>();
        for(Employee__c e:emp){
            Employee__c empl=new Employee__c();
            empl.Id=e.Id;
            empl.Active__c=true;
            empToUpdate.add(empl);
        }
        update empToUpdate;
    }

 }*/









 /*trigger FirstTrigger on Account(before insert,before update,before delete){
    if(trigger.isInsert && trigger.isBefore){
        list<Account> newAccToBe=trigger.new;
        for(Account a:newAccToBe){
            a.Description='Account inserting and Description updated';
        }
    }
    else if(trigger.isUpdate && trigger.isBefore){
        List<Account> oldAcc=trigger.old;
        List<Account> updatedAcc=trigger.new;

            for(integer i=0;i<oldAcc.size();i++){
                if(oldAcc[i].Phone!=updatedAcc[i].Phone)
                   updatedAcc[i].Description='Phone no has been updated';
            }
    }
    else if(trigger.isDelete && trigger.isBefore){
        List<Account>accts=trigger.old;
        for(Account a:accts){
            if(a.Active__c)
               a.addError('You cannot delete out of business Account');
        }
    }
 }*/









 /*trigger FirstTrigger on Opportunity(after insert,after update,after delete){
    if(trigger.isAfter){

        List<Opportunity> newOpp=trigger.new;
        AggregateResult[] ag=[SELECT AccountID accId,SUM(Amount) sum FROM Opportunity GROUP BY AccountID];

        map<Id,Decimal> m=new map<Id,Decimal>();
          For(AggregateResult a:ag){
            Id k=(Id)a.get('accId');
            Decimal v=(Decimal)a.get('sum');
            m.put(k,v);
          }

        if(Trigger.isInsert){
           List<Account> accts=[SELECT Id,AnnualRevenue FROM Account WHERE Id IN :m.keySet()];
           For(Account a:accts){
            a.AnnualRevenue=m.get(a.Id);
           }
           update accts;
        }



        else if(trigger.isUpdate){
            List<Opportunity>oldOpp=trigger.old;
            set<Id> toUpdate=new set<Id>();

            for(integer i=0;i<oldOpp.size();i++){
                if(oldOpp[i].Amount!=newOpp[i].Amount){
                    toUpdate.add(newOpp[i].AccountID);
                }
            }

            List<Account> accts=[SELECT Id,AnnualRevenue FROM Account WHERE Id IN :toUpdate];
            For(Account a:accts)
                a.AnnualRevenue=m.get(a.Id);    
            update accts;

        }

        else if(trigger.isDelete){
            List<Opportunity> delOpp=trigger.old;
            set<Id> toUpdate=new set<Id>();

            for(Opportunity o:delOpp)
                toUpdate.add(o.AccountID);

            List<Account> accts=[SELECT Id,AnnualRevenue FROM Account WHERE Id IN :toUpdate];
            For(Account a:accts)
                a.AnnualRevenue=m.get(a.Id);
            update accts;
        }
    }
 }*/