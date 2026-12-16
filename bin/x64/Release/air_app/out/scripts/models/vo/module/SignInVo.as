package models.vo.module
{
   import com.wdcgame.utils.VoBasic;
   
   public class SignInVo extends VoBasic
   {
      
      public var id:Number;
      
      public var data:String;
      
      public var type:String;
      
      public var subType:String;
      
      public var count:String;
      
      public var signinPointTicket:int;
      
      public var reSign_type:String;
      
      public var reSign_subType:String;
      
      public var reSign_count:int;
      
      public var icon:String;
      
      public var reType:Number;
      
      public var aheadTicket:Number;
      
      public var prevId:Number;
      
      public var nextId:Number;
      
      public function SignInVo()
      {
         super();
      }
   }
}

