public with sharing class Exp5Acc {
    public static void uponInsert(list<Account>newAcc){
        for(Account a:newAcc){
            if(a.Industry=='Media')
                a.Rating='Hot';
        }
    }

    public static void uponUpdate(List<Account>up){
        For(Account a:up){
            if(a.Industry=='Media')
                a.Rating='Hot';
        }
    }
}