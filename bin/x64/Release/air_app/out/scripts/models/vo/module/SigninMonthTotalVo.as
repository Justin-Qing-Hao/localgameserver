package models.vo.module
{
   import com.wdcgame.utils.VoBasic;
   
   public class SigninMonthTotalVo extends VoBasic
   {
      
      public var id:String;
      
      public var signinMonth:Number;
      
      public var totalNum:Number;
      
      public var type:String;
      
      public var subType:String;
      
      public var count:String;
      
      public var type_zhizun:String;
      
      public var subType_zhizun:String;
      
      public var count_zhizun:String;
      
      public function SigninMonthTotalVo()
      {
         super();
      }
   }
}

