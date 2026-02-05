public class interfaceClass implements system.queueable{
    public void execute(system.queueableContext qc){
        list<Account> accts=database.query('SELECT id,phone FROM Account WHERE name=\'parabsanjay\'');
        list<Account> acc=new list<Account>();
        for(Account a:accts){
            a.Phone='';
            acc.add(a);
        }
        database.saveResult []result =database.update(acc,true);
    System.debug('welcome to queuable interface');
}
}