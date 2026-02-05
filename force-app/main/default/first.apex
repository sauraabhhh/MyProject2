/*public abstract class FirstClass{
    public FirstClass(){
       System.debug('parent constructor');
    }
    public abstract void print();
    public virtual void display(){
       System.debug('parent virtual function');
    }
   }

public class second extends FirstClass{
    public second(){
       super();
       System.debug('child class');
    }
    public override void print(){
       System.debug('override print');
    }            
    public override void display(){
       System.debug('override parent virtual display');
    }
 }*/
/*list<second> child=new list<second>();
list<FirstClass> child_parent=child;   //upcasting 

list<second> c=(list<second>)child_parent; ///downcasting 

list<FirstClass> f=new list<FirstClass>();
list<second> s=(list<second>)f;//downcasting failed  cannot convert parent to child object unless the object was initially initialised to child
public class abc{
   public string name='parab';
   public virtual void main(){
      System.debug('base class');
   }
}

public class pqr extends abc{
   public string name='saurabh';
   public override void main(){
      System.debug('sub class');
   }
}

public class xyz{
   public void display(){
      pqr p=new pqr();
      System.debug(p.name);
      System.debug(((abc)p).name);
      integer i=89;
      double d=(double)i;
      System.debug(d);
      p.main();
      ((abc)p).main();
      abc a=new abc();
      a.main();
   }
}

xyz o=new xyz();
o.display();*/

/*list<FirstClass> fc=new list<FirstClass>();
fc.add(new FirstClass('apple'));
fc.add(new FirstClass('cat'));
fc.add(new FirstClass('dog'));
fc.add(new FirstClass('banana'));
fc.add(new FirstClass('aeroplane'));
System.debug(fc);
second s=new second();
fc.sort(s);
System.debug(fc);

Account a=new Account(name='anush');
insert a;
System.debug(a.name);
System.debug(a.BillingAddress);
System.debug(a.isset('name'));
System.debug(a.isset('BillingAddress'));
sObject s=new Account(name='sahil');
System.debug(s.id);
System.debug(s.get('name'));
s.put('BillingCity','goa');
System.debug(s.get('BillingCity'));
Account a=new Account(name='prasant');
insert a;
System.debug(a.BillingCity);
a.BillingCity='pune';
update a;
Contact a=new Contact(LastName='deepu');
insert a;
System.debug(a.ID);
Account bu=[SELECT Name,ID FROM Account WHERE Name='prasant' LIMIT 1];
System.debug(bu);
a.AccountID=bu.ID;
update a;
System.debug(a.AccountID);*/

/*list<contact> c=new list<contact>();
contact c2=new contact(LastName='yash',Title='good');
Contact c1=new contact(LastName='vitesh');

Account acc=new Account(IDExternal__c='2TY7C2F5Q1');
c2.Account=acc;
c1.Account=acc;

c.add(c1);
c.add(c2);

Account a=new Account(IDExternal__c='2TY7C2F5Q1',name='frid');
upsert a IDExternal__c;
upsert c;*/
/*Account a=new Account(name='apple',IDExternal__c='2pyswbi70');
Account b=new Account(name='ball',IDExternal__c='3pyswbi70');
Account cd=new Account(name='cat',IDExternal__c='4pyswbi70');
Account d=new Account(name='dog',IDExternal__c='5pyswbi70');

Account [] acc=new Account[]{a,b,cd,d};
Account z=new Account(IDExternal__c='2pyswbi70');
Contact c=new Contact(LastName='fruits',Account=z);
database.insert(acc,false);
insert c;

Account aa=[SELECT IDExternal__c FROM Account WHERE IDExternal__c='2pyswbi70' limit 1];
Account bb=[SELECT IDExternal__c FROM Account WHERE IDExternal__c='3pyswbi70' limit 1];
Account cc=[SELECT IDExternal__c FROM Account WHERE IDExternal__c='4pyswbi70' limit 1];
Account dd=[SELECT IDExternal__c FROM Account WHERE IDExternal__c='5pyswbi70' limit 1];
list<Account> li=new List<Account>{aa,dd};
database.merge(bb,li,false);*/

//Account []i=[SELECT IDExternal__c FROM Account WHERE IDExternal__c='2pyswbi70' ALL ROWS];
//undelete i;
//Account a=[SELECT IDExternal__c FROM Account WHERE IDExternal__c='3wyswbi70' limit 1 ];
//Account b=[SELECT IDExternal__c FROM Account WHERE IDExternal__c='4wyswbi70' limit 1 ];
//Account []acc=new Account[]{a,b};
//database.deleteResult [] sr=database.delete(acc,false);
//Account i=[SELECT IDExternal__c FROM Account WHERE IDExternal__c='2wyswbi70' limit 1 ];
//undelete i;
//Lead l =new Lead(LastName='khavne',company='infosys');
//insert l;


/*Lead l=[SELECT id FROM LEAD WHERE LastName='lotle' LIMIT 1];

database.LeadConvert lc=new database.LeadConvert();
lc.setleadID(l.id);
LeadStatus ls=[SELECT ID,ApiName FROM LeadStatus WHERE isConverted=true limit 1];
lc.setConvertedStatus(ls.ApiName);

database.LeadConvertResult r=database.convertLead(lc);*/

/*Account a=[SELECT ID,name FROM Account WHERE name='jog'];
//Lead l=new Lead(lastname='vijay',company='atharva');
//insert l;

Lead l1=[SELECT id FROM Lead WHERE lastname='vijay' limit 1];
database.LeadConvert lc=new database.LeadConvert();
lc.setleadID(l1.id);
lc.setAccountID(a.id);

LeadStatus ls=[SELECT id,ApiName FROM LeadStatus WHERE isConverted=true LIMIT 1];

lc.setConvertedStatus(ls.ApiName);

database.LeadConvertResult lcr= database.convertLead(lc);
System.debug(lcr.success);*/


//Account a=[SELECT ID FROM Account WHERE name='gauti' LIMIT 1];
/*Lead l=new Lead(company='cogni',lastname='sharma');
insert l;

database.LeadConvert lc=new database.LeadConvert();
lc.setLeadID(l.ID);

LeadStatus ls=[SELECT ID,ApiName FROM LeadStatus WHERE isConverted=true LIMIT 1];
System.debug(ls.ID);
System.debug(lc.getLeadID());
System.debug(ls.ApiName);

lc.setConvertedStatus(ls.ApiName);

database.LeadConvertResult lcr=database.convertLead(lc);

if(lcr.isSuccess()){
   System.debug(lcr.getLeadID()+' '+ lcr.getAccountID()+' '+lcr.getContactID());
}

AggregateResult[] ar=[SELECT Rating,ownership,COUNT(Name) cn,GROUPING(Rating) rt,GROUPING(ownership)ow FROM Account GROUP BY CUBE(Rating,ownership)];
map<string,map<string,integer>> m=new map<string,map<string,integer>>();
for(AggregateResult a:ar){
   string s=(string)a.get('Rating');
   String j=(string) a.get('ownership');
   integer i=(integer)a.get('cn');
   if(!m.containsKey(s))
      m.put(s,new map<string,integer>());
   m.get(s).put(j,i);
}
System.debug(ar);
System.debug(m);*/
//GROUPING(Rating) rt,GROUPING(ownership) ow
/*List<FirstClass> f=new List<FirstClass>();
f.add(new FirstClass('f'));
f.add(new FirstClass('e'));
f.add(new FirstClass('A'));
f.add(new FirstClass('D'));
System.debug(f);
f.sort();
System.debug(f);

Account []a=[SELECT name FROM Account OFFSET 5];
System.debug(a.size());*/





/*List<Account> accs=[SELECT FIELDS(STANDARD) FROM Account];
map<ID,Account> m=new map<ID,Account>();
for(Account a:accs)
   m.put(a.ID,a);
System.debug(m.keySet().size());*/





/*list<Employee__c> e=[SELECT ID,Active__c,AccountName__c FROM Employee__c WHERE name LIKE 'a%' OR name LIKE 'k%'];
System.debug(e);
database.deleteResult [] dr=database.delete(e,false);
System.debug(dr);*/





/*list<Contact> c=new list<Contact>();
c.add(new Contact(lastname='con5',AccountID=[SELECT ID FROM Account WHERE name='soham' limit 1][0].Id));
c.add(new Contact(lastname='con6',AccountID=[SELECT ID FROM Account WHERE name='soham' limit 1][0].Id));
c.add(new Contact(lastname='dhruv2',AccountID=[SELECT ID FROM Account WHERE name='dhruvik' limit 1][0].Id));
insert c;*/


/*list<Contact> c=[SELECT Id FROM Contact WHERE LastName IN ('con5','con6','dhruv2')];
delete c;*/

//FutureMethods f=new FutureMethods();
//Id batchId=database.execute(f);

/*MainClass m =new MainClass();
Id batchID=database.executeBatch(m,2);
System.debug(batchId);*/


/*
MainClass m=new MainClass();
Id batchId=database.executeBatch(m,3);*/

//second.futureMethod();
//interfaceClass i=new interfaceClass();
//id asy=system.enqueueJob(i);
//MainClass m=new MainClass();
//id BatchId=database.executeBatch(m,3);
//id a=system.enqueueJob(m);
//AsyncOptions op=new AsyncOptions();
//op.DuplicateSignature=QueueableDuplicateSignature.Builder().addString('hello').addInteger(10).Build();
/*List<Account>a=[SELECT id,name FROM Account WHERE name='parabsanjay'];
MainClass m=new MainClass(a);
Id i=System.enqueueJob(m);
System.debug(i);
System.debug([SELECT id From AsyncApexJob where id=:i]);
System.debug('hello guys');*/
/* second s=new second();
s.display(); */
/* integer []c=new integer[]{4,24,8};
list<Integer> b=new List<integer>{3,5,32,5,1};
system.debug(b);
integer[] a=b;
system.debug(c);

Map<Integer,String> m=new Map< */
/* List<Account> acc=[SELECT id,Name FROM Account LIMIT 2];
List<practice> p=new List<practice>();
for(Account a:acc){
   system.debug(a);
   p.add(new practice(a.id,a.name));
}
System.debug(system.JSON.serialize(acc));
System.debug(system.JSON.serialize(p));

System.JSONGenerator json=System.JSON.createGenerator(true);
json.writeStartObject();
   json.writeFieldName('Account records');
   json.writeObject(p);
json.writeEndObject();

system.debug(json.getAsString());
system.debug(system.json.serialize(acc)); */



/* String jsonResponse='[{"LastName":"Saurabh","Phone":"9028026505"},{"LastName":"Sanjay","Phone":"951852"}]';
List<Contact>con=(List<Contact>)JSON.deserializeStrict(jsonResponse, List<Contact>.class);
system.debug(con); */

/* List<Contact>con=[SELECT LastName,Id FROM Contact LIMIT 2];
List<practice> p=new List<practice>();
for(Contact c:con){
   p.add(new practice(c.Id,c.LastName));
}
system.debug(p);
String json=System.JSON.serialize(p);
system.debug(json);
 */


/* System.JSONGenerator json=System.JSON.createGenerator(true);
json.writeStartObject();
json.writeFieldName('practice');
json.writeObject(p);
json.writeEndObject();
String response=json.getAsString();
System.debug(response); */
/* System.debug('desierialized');
System.debug(System.JSON.deserialize(json, List<practice>.class)); */

/* System.JSONParser parser=System.JSON.createParser(json);
while(parser.nextToken()!=null){
   if(parser.getCurrentToken()==JSONToken.FIELD_NAME && parser.getText()=='LastName'){
      parser.nextToken();
      system.debug('lastname =' +parser.getText());
   }
}
 */


/* List<Contact> con=[SELECT Id,LastName FROM Contact LIMIT 2];
List<practice> po=new List<practice>();
for(Contact c:con){
   practice p=new practice(c.Id,c.LastName);
   po.add(p);
}
System.debug(System.JSON.serialize(po));
String json=System.JSON.serialize(po);

System.JSONGenerator generator=System.JSON.createGenerator(true);
generator.writeStartObject();
generator.writeObjectField('Contacts', po);
generator.writeEndObject();

System.debug(generator.getAsString());



System.JSONParser parser=System.json.createParser(generator.getAsString());

while(parser.nextToken()!=NULL){
   if(parser.getCurrentToken()==System.JSONToken.FIELD_NAME && parser.getText()=='LastName'){
      System.debug('LastName ='+parser.getText());
   }
   else if(parser.getCurrentToken()==System.JSONToken.FIELD_NAME && parser.getText()=='Id'){
      parser.nextToken();
      System.debug('Id ='+parser.getText());
   }
   else if(parser.getCurrentToken()==System.JSONToken.START_OBJECT){
      system.debug('new contact');
   }
   else if(parser.getCurrentToken()==System.JSONToken.END_OBJECT){
      system.debug('contact end');
   }
   else if(parser.getCurrentToken()==System.JSONToken.FIELD_NAME && parser.getText()=='Contacts'){
      System.debug('started');
   }
   else if(parser.getCurrentToken()==System.JSONToken.START_ARRAY){
      continue;
   }
   else{
      continue;
   }KO
} */


//System.debug(PostalPincode.getPostOffice('411027'));
//System.debug(System.JSON.deserialize(json, List<PostalPincode>.class));

/* Map<Integer,String> m=new MAp<Integer,String>();
m.put(10,'Saurabh');
System.debug(m); */

/* List<Contact> con=[SELECT id ,lastName FROM Contact LIMIT 3];
String json=System.JSON.serialize(con);
System.debug(json);

List<Contact> c=(List<Contact>) System.JSON.deserialize(json, List<Contact>.class);
System.debug(c);
 */

//RestRequestClass.getData();

/* RefreshClass r=new RefreshClass();
System.debug(r.getContact()); */

/* List<Opportunity> opps=[select AccountId,Account.Name,Name,CreatedDate,Id,StageName from Opportunity where AccountId!=null ORDER BY Account.id];

Map<id,Opportunity> recentOpp=new Map<Id,Opportunity>();

for(Opportunity o:opps){
   SYstem.debug(o);
      if(!recentOpp.isEmpty() && recentOpp.containsKey(o.AccountId)){
         System.debug('check if present');
         if(o.CreatedDate > recentOpp.get(o.AccountId).CreatedDate){
            recentOpp.put(o.AccountId,o);
            System.debug('updating');
            system.debug(o.AccountId);
         }
      }
      else if(recentOpp.isEmpty() || !recentOpp.containsKey(o.AccountId)){
         recentOpp.put(o.AccountId,o);
         System.debug('adding');
         system.debug(o.AccountId);
      }
}
System.debug(recentOpp.keySet());

List<Id> ids=new List<Id>(recentOpp.keySet());

for(Integer i=0;i<ids.size();i++){
   System.debug(recentOpp.get(ids[i]));
}
FutureMethods.futureMethods(ids); */
/* System.debug('will exceute');
id batchjob=database.executeBatch(new FutureMethods(),3000);
system.debug('after batch '+batchjob);
 */
/* delete [SELECT Id FROM Contact where CreatedDate=YESTERDAY ]; */

/* system.enqueueJob(new FutureMethods(0)); */

/* List<TransactionJournal> journals = [
    SELECT Id
    FROM TransactionJournal
    LIMIT 2
];

JSONGenerator gen = JSON.createGenerator(true); // 'true' = pretty print
gen.writeStartObject(); // {

gen.writeFieldName('inputs');
gen.writeStartArray(); // "inputs": [

for (TransactionJournal j : journals) {
    gen.writeStartObject(); // {
    gen.writeStringField('transactionJournalId', j.Id);
    gen.writeEndObject();   // }
}

gen.writeEndArray(); // ]
gen.writeEndObject(); // }

String jsonString = gen.getAsString();
System.debug('Payload with JSONGenerator: ' + jsonString); */

/* 
 List<TransactionJournal> journals = [
    SELECT Id
    FROM TransactionJournal
    LIMIT 2
];

JSONGenerator gen = JSON.createGenerator(true); // 'true' = pretty print
gen.writeStartObject(); // {

gen.writeStartArray(); // "inputs": [

for (TransactionJournal j : journals) {
    gen.writeStartObject(); // {
    gen.writeStringField('transactionJournalId', j.Id);
    gen.writeEndObject();   // }
}

gen.writeEndArray(); // ]
gen.writeEndObject(); // }

String jsonString = gen.getAsString();
System.debug('Payload with JSONGenerator: ' + jsonString); */

/* String jsonString='[{"actionName": "getTier","errors": null,"invocationId": null,"isSuccess": true,"outcome": null,"outputValues": {"TierName": "Latte","SequenceNumber": 3,"LoyaltyProgramMemberId": "0lMdN000002rcQzUAI","TierGroupName": "Coffee Themed Loyalty Tie","ProgramName": "Trailblazer Coffee Program"},"sortOrder": -1,"version": 1}]';
System.debug(JSON.deserializeUntyped(jsonString));
List<VariableClass> v=(List<VariableClass>)JSON.deserialize(jsonString, List<VariableClass>.class);
System.debug(v[0].OutputValues); */
/* List<TransactionJournal> j = [
    SELECT Id, MemberId 
    FROM TransactionJournal where id='0lVdN000002XkXZUA0' LIMIT 1
];

ClassForCoffeePurchase.innerClass wrapper = new ClassForCoffeePurchase.innerClass();
wrapper.journals = j;

List<ClassForCoffeePurchase.innerClass> inputList = new List<ClassForCoffeePurchase.innerClass>();
inputList.add(wrapper);

ClassForCoffeePurchase.tierPRocessing(inputList); */

/* List<Integer> a=new list<Integer>();
a.add(1);

List<Integer> b=new list<Integer>();
b.add(2);

List<List<Integer>> c=new List<List<Integer>>();
c.add(a);
c.add(b);

SYstem.debug(c);

List<Integer> flatList = new List<Integer>();

for (List<Integer> innerList : c) {
    flatList.addAll(innerList);
}

System.debug(flatList);
 */

/* Map<String,LoyaltyTier> maps=new Map<String,LoyaltyTier>();

List<LoyaltyTier> tier=[SELECT name,MinimumEligibleBalance,MaximumEligibleBalance,SequenceNumber FROM LoyaltyTier where LoyaltyTierGroup.name='Maple Tiers' order by SequenceNumber];
System.debug(tier);

for(LoyaltyTier t:tier){
   maps.put(t.Name,t);
}

SYstem.debug(maps.get('Platinum').MaximumEligibleBalance);
List<String> s=new List<String>(maps.keySet());
System.debug(s);
double d=null;
System.debug(d);
 */

//LoyaltyMemberCurrencyHandler.TierProcessingTriggerOnMemberCurrencyHandler();

/* TransactionJournal j=[SELECT TransactionAmount,MemberId FROM TransactionJournal where id='0lVdL0000001NAfUAM'];
 List<LoyaltyManagement.PointsInput> pointsInput=new List<LoyaltyManagement.PointsInput>();


            LoyaltyManagement.PointsInputBuilder builder=new LoyaltyManagement.PointsInputBuilder();
            builder.setLoyaltyProgramMemberId(j.MemberId);
            builder.setProgramName('MapleMart Rewards');
            builder.setProgramCurrencyName('Maple Points');

                Decimal points=j.TransactionAmount;
                builder.setPoints(100);

            builder.setJournalId(j.Id);
            pointsInput.add(builder.build());


        List<LoyaltyManagement.CreditPointsOutput> o=LoyaltyManagement.LoyaltyResources.creditPoints(pointsInput);
 */


/* List<Account> accts=[select id ,name from account where name='Saurabh'];
Integer d=2;

for(Integer i=0;i<accts.size();i++){
   if((i/2)*2==i){
      accts[i].Name='Sapar';
   }

   else{
      accts[i].Phone='9028028';
   }
}

for(Account a:accts){
   a.Name='Saurabh';
}

update accts; */

//PlatformEvents e= new PlatformEvents();

/* 
Exp1.createAccounts(); */


/* List<Account> accts=new List<Account>();

for(Integer i =0;i<2001;i++){
   Account a =new Account(Name='Account '+i);
   accts.add(a);
}

insert accts; */

/* for(Account a:[SELECT Name FROM Account]){
   a.Phone='9028026505';
   update a;
} */

/* String a='Saurabh\'o';
System.debug(String.escapeSingleQuotes(a));
System.debug(a); */

/* try{
   Account a=[SELECT id from Account];
   System.debug(a);
}

catch(Exception e){
   System.debug(e);
} */


/* AsyncApex.futureExecute();
System.enqueueJob(new AsyncApex());
for(integer i=0;i<100;i++){
   Contact c=[SELECT id FROM Contact Limit 1];
} */


//System.scheduleBatch(new AsyncApex(), 'new bach job',1);
Opportunity a=[SELECT id,OwnerId FROM Opportunity where id='006dL00000IIO7yQAH'];
a.OwnerId='005dL000006lEfBQAU';
update a;
System.debug(a.OwnerId);