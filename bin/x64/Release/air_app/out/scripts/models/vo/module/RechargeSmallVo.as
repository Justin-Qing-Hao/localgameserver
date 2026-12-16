package models.vo.module
{
   import com.wdcgame.utils.VoBasic;
   
   public class RechargeSmallVo extends VoBasic
   {
      
      public var id:Number;
      
      public var rechargeTicket:Number;
      
      public var preId:Number;
      
      public var type:String;
      
      public var subType:String;
      
      public var count:String;
      
      public var rechargeActivityId:Number;
      
      public function RechargeSmallVo()
      {
         super();
      }
   }
}

