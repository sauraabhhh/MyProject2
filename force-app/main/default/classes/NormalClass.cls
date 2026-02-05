public  class NormalClass {
    public static void updateAccounts(List<account> accts){
        List<Account> updatedAccounts=new List<Account>();
        for(Account a:accts){
            if(a.Phone==null){
                a.Phone='9028026505';
                a.Description='Account number updated';
                updatedAccounts.add(a);
            }
        }
        update updatedAccounts;
    }
}