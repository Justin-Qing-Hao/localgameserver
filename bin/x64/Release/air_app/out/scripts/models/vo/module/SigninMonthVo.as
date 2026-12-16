package models.vo.module
{
   import com.wdcgame.utils.VoBasic;
   
   public class SigninMonthVo extends VoBasic
   {
      
      public var id:String;
      
      public var signinMonth:Number;
      
      public var type:String;
      
      public var subType:Number;
      
      public var count:Number;
      
      public var type_zhizun:String;
      
      public var subType_zhizun:Number;
      
      public var count_zhizun:Number;
      
      public var signinPointTicket:Number;
      
      public var reSign_type:Number;
      
      public var reSign_subType:Number;
      
      public var reSign_count:Number;
      
      public var reType:Number;
      
      public function SigninMonthVo()
      {
         super();
      }
   }
}

