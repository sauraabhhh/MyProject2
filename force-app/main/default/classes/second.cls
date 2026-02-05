/*public class second extends FirstClass{
   private integer t;
   public second(integer x,integer y){
      super(y);
      this.t=x;
   }
   public override void print(){
      System.debug('hello world');
   }
}
public class second extends FirstClass{
   public second(){
      super();
      System.debug('child class');
   }  
   public override void display(){
      System.debug('override parent virtual display');
   }
   public override void show(){
      System.debug('override parent show');
   }
}*/
public class second {
   public static void futureMethod(){
       System.debug('hello, welcome to future method');
   }
   public void display(){
      if(UserInfo.getFirstName()==NULL){
         System.debug(UserInfo.getFirstName());
         System.debug(UserInfo.getFirstName());
         System.debug(UserInfo.getFirstName());
         System.debug(UserInfo.getFirstName());
         System.debug(UserInfo.getFirstName());
         System.debug(UserInfo.getFirstName());
      }
      else {
         System.debug('not');
      }
   }
}