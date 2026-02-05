@isTest
public class FirstClassTest {
    @isTest
    public static void performTest(){
        test.startTest();
        FirstClass f=new FirstClass();
        system.enqueueJob(f);
        test.stoptest();
    }
}