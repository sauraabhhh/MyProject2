/**
 * @description       : 
 * @author            : ChangeMeIn@UserSettingsUnder.SFDoc
 * @group             : 
 * @last modified on  : 12-15-2025
 * @last modified by  : ChangeMeIn@UserSettingsUnder.SFDoc
**/
@isTest
public with sharing class TestApex {
    public TestApex() {

    }

    @isTest
    private static void performTest(){

        user self=[SELECT id from user where name='Saurabh Parab' limit 1];
        System.runAs(self){
                Profile p = [
                SELECT Id 
                FROM Profile 
                WHERE Name = 'Standard Platform User'
                LIMIT 1
                ];

            userrole ur=[select id,name from UserRole where id='00EdL000005GH1PUAW' ];

            User u = new User(
                FirstName = 'Test',
                LastName  = 'dhruvik d',
                Alias     = 'duser',
                Email     = 'dhruvikd@example.com',
                Username  = 'dhruvikd123@example.com', // MUST be globally unique
                ProfileId = p.Id,
                TimeZoneSidKey = 'Asia/Kolkata',
                LocaleSidKey   = 'en_IN',
                EmailEncodingKey = 'UTF-8',
                LanguageLocaleKey = 'en_US',
                IsActive=true,
                UserRoleId=ur.id
            );

            insert u;


            Contact con = new Contact(
            FirstName = 'dhruvik dh',
            LastName  = 'dudhatrad',
            Email     = 'rahul.dhruvikd@example.com',
            Phone     = '9876543210'
            );

            insert con;
        }
    }
}