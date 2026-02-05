@isTest
public with sharing class secondTest {
    @TestSetup
    static void makeData(){
        Profile p=[SELECT id FROM Profile WHERE Name='System Administrator'];
        Contact c=new Contact(FirstName='Contact',LastName='Test1');
        insert c;
        Contact testContact = [SELECT Id FROM Contact WHERE FirstName = 'Contact' AND LastName = 'Test1'];

        User testUser = new User(
            FirstName = 'Test_Dhruvik',
            LastName = 'User',
            Email = 'testuser@example.com',
            Username = 'testing124@gmail.com',
            Alias = 'test' + String.valueOf(System.currentTimeMillis()).right(3),
            TimeZoneSidKey = 'America/Los_Angeles',
            LocaleSidKey = 'en_US',
            EmailEncodingKey = 'UTF-8',
            ProfileId = p.Id, // ✅ Using JET Store Community User profile
            LanguageLocaleKey = 'en_US',
           // ContactId = testContact.Id, // ✅ Community Users must be linked to a Contact
            Country = 'Netherlands'
            
        );
        insert testUser;
    }
    @isTest
    private static void performTest(){
        user u=[SELECT Id FROM User WHERE FirstName='Test_Dhruvik'];
        System.runAs(u){
            second s=new second();
            s.display();
            second.futureMethod();
      }

    }
}