@IsTest
public class NormalClassText {
    @TestSetup
    public static void dataForTest(){
        List<Account> accts=new List<Account>();
        Account a=new Account();
        a.name='test 1';
        accts.add(a);
        insert accts;
    }

    @isTest
    public static void performTest(){
        List<Account> acc=[SELECT id,name,Description,Phone FROM Account WHERE name='test 1'];
        NormalClass.updateAccounts(acc);
    }
}