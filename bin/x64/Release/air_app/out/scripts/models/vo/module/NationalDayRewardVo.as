package models.vo.module
{
   import com.wdcgame.utils.VoBasic;
   
   public class NationalDayRewardVo extends VoBasic
   {
      
      public var id:Number;
      
      public var data:String;
      
      public var btnTitle:String;
      
      public var rewardIds:Vector.<Number>;
      
      public var title:Vector.<String>;
      
      public var tabbarIndex:int = 0;
      
      public var signinPointTicket:Number;
      
      public var buyPointTicket:Number;
      
      public var reSign_type:String;
      
      public var reSign_subType:String;
      
      public var reSign_count:int;
      
      public function NationalDayRewardVo()
      {
         super();
      }
   }
}

