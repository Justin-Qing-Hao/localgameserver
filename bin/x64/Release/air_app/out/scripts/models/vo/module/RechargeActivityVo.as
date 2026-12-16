package models.vo.module
{
   import com.wdcgame.utils.VoBasic;
   
   public class RechargeActivityVo extends VoBasic
   {
      
      public var id:Number;
      
      public var rewardId:Number;
      
      public var rewardId2:Number;
      
      public var type:Number;
      
      public var name:String;
      
      public var icon:String;
      
      public var underTime:String;
      
      public var shelfTime:String;
      
      public var showUnderTime:String;
      
      public var showShelfTime:String;
      
      public var describe:String;
      
      public var position:String;
      
      public var onceRechargeNum:Number;
      
      public var receiveNum:Number;
      
      public function RechargeActivityVo()
      {
         super();
      }
   }
}

