/*public abstract class FirstClass {
    private integer a;
    public FirstClass(integer a){
       this.a=a;
    }
    
    public void display(){
        System.debug('a= '+a);
    }

    public abstract void print();
}

public virtual class FirstClass{
 public FirstClass(){
    System.debug('parent constructor');
 }
 public virtual void print(){
    System.debug('print');
 }
 public virtual void display(){
    System.debug('parent virtual function');
 }
 public virtual void show(){
    System.debug('parent show');
 }
}
public class FirstClass implements comparable {
 public string x;
   public FirstClass(string a){
      x=a;
   }

   public integer compareTo(object f){
      FirstClass a=(FirstClass)f;
      if(this.x<a.x)
         return -1;
      else if(this.x > a.x)
      	return 1;
      else
         return 0;
   }
}*/








/*public class FirstClass{
   public static void beforeinsert(List<Account> o,List<Account> n){
      for(integer i=0;i<o.size();i++){
         if(o[i].phone!= n[i].phone)
            n[i].Description='phone number updated';
      }
   }
   public static void afterInsert(List<Account> o,List<Account> n){
      List<Opportunity>opp;
      for(integer i=0;i<o.size();i++){
         if(o[i].phone!=n[i].phone){
            opp=[SELECT ID,Account_Phone__c FROM Opportunity WHERE AccountID=:n[i].Id];
            for(integer j=0;j<opp.size();j++)
               opp[j].Account_Phone__c=n[i].phone;
            update opp;
            opp.clear();
         }
      }
   }
}*/










/*public class FirstClass{
   public static void beforeDelete(List<Employee__c>e){
      for(Employee__c emp:e){
         if(emp.Active__c)
            emp.addError('active employees cannot be deleted');
      }
   }

   public static void afterDelete(List<Employee__c>e){
      set<Id> accId=new set<Id>();

      for(Employee__c emp:e){
         if(emp.AccountName__c!=null){
            accId.add(emp.AccountName__c);
         }
      }

      AggregateResult [] ag=[SELECT COUNT(Id) c,AccountName__c a FROM Employee__c GROUP BY AccountName__c];
      map<Id,integer> m=new map<Id,integer>();

         for(AggregateResult a:ag){
         Id k=(Id)a.get('a');
         integer v=(integer)a.get('c');
         m.put(k,v);
         }

         System.debug(m);

         Account []p=[SELECT Id FROM Account WHERE Id IN :accId];

         for(Account a:p){
            a.Employee_count__c=m.get(a.Id);
            System.debug(a.Employee_Count__c);
         }
         update p;
}
}*/





/*public class FirstClass{
   public static integer total=0;
   public static integer success=0;
   public static boolean isExecuted=false;

   public static void sendEmail(){
      list<String> receivers=new list<String>();
      list<String> cc=new list<String>();
      receivers.add('saurabhsp029@gmail.com');
      cc.add('gkhavanewadkar@gmail.com');
      string h='total = '+FirstClass.Total +'\n';
      String hh='Success = '+FirstClass.success+'\n';
      Integer failed=FirstClass.Total-FirstClass.success;
      string hhh='Failed = '+failed;

      String body=h+hh+hhh;
      Messaging.SingleEmailMessage email=new Messaging.SingleEmailMessage();
      email.setToAddresses(receivers);
      email.setSubject('insertion logs');
      email.setPlainTextBody(body);
      email.setCcAddresses(cc);
      Messaging.sendEmailResult[] result=Messaging.sendEmail(new list<Messaging.SingleEmailMessage>{email});
      for(Messaging.sendEmailResult e:result){
         if(e.isSuccess())
            System.debug('emailsent');
      }
   }

}







public static void afterDelete(List<Employee__c>e){
   set<Id> accId=new set<Id>();

   for(Employee__c emp:e){
      if(emp.AccountName__c!=null){
         accId.add(emp.AccountName__c);
      }
   }

   AggregateResult [] ag=[SELECT COUNT(Id) c,AccountName__c a FROM Employee__c GROUP BY AccountName__c];
   map<Id,integer> m=new map<Id,integer>();

      for(AggregateResult a:ag){
      Id k=(Id)a.get('a');
      integer v=(integer)a.get('c');
      m.put(k,v);
      }

      System.debug(m);

      list<Account> p=[SELECT Id FROM Account WHERE Id IN :accId];

      for(Account a:p){
         a.Employee_count__c=m.get(a.Id);
         System.debug(a.Employee_Count__c);
      }
      update p;
}*/

public class FirstClass implements system.queueable{
   public void execute(System.queueableContext qc){
      System.debug('third class');
      System.debug(qc.getJobId());
   }
}