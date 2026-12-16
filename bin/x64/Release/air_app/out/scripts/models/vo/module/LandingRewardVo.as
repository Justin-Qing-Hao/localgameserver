package models.vo.module
{
   import com.wdcgame.utils.VoBasic;
   
   public class LandingRewardVo extends VoBasic
   {
      
      public var id:int;
      
      public var landingType:int;
      
      public var type:String;
      
      public var subType:String;
      
      public var count:String;
      
      public var activityId:int;
      
      public var icon:String;
      
      public var describe:String;
      
      public var name:String;
      
      public var ticket:Number;
      
      public var shopId:Number;
      
      public function LandingRewardVo()
      {
         super();
      }
   }
}

