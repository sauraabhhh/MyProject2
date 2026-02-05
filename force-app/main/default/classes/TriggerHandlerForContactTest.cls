@isTest
public class TriggerHandlerForContactTest {
    @TestSetup
    static void createTestDate(){
        Contact c=new Contact();
        c.LastName='contact test ';
        insert c;
    }

    @isTest
    public static void performTest(){
        TriggerHandlerForContact.forAfterInsert(new List<Contact>());
        TriggerHandlerForContact.forBeforeInsert(new List<contact>());
    }
}