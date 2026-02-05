public class FutureMethods implements Queueable{
    private integer count;
    public FutureMethods(Integer a){
        count=a;
    }

    public void execute(QueueableContext qc){
        if(count<2){
            for(Integer i=0;i<150+count;i++){
                insert new Contact(LastName='Contact'+i);
            }

            system.enqueueJob(new FutureMethods(count+1));
        }
    }
/* 
    public integer i=0;
    public iterable<Contact> start(Database.BatchableContext bc){
        String query='SELECT Id,Name FROM Contact where createdDate=TODAY';
        return database.getQueryLocator(query);
        return [SELECT Id,name,Description FROM contact where createdDate=Today];
    }

    public void execute(database.BatchableContext bc ,List<Contact> conts){
        i++;
        for(Contact con:conts){
            con.Description='updating description';
        }
        System.debug('updating the contacts');
        update conts;
    }


    public void finish(database.BatchableContext bc){
        System.debug('execution finished');
        AsyncApexJob job=[SELECT Id,Status,NumberOfErrors,CreatedBy.Email FROM AsyncApexJob WHERE Id=:bc.getJobId()];
        System.debug(job);

        Account a;

        if(i==0){
            a=new Account(Name='Batch Account');
        }
        else{
            a=new Account(Name='maintains state '+i);
        }
        insert a;
    }
 */
}