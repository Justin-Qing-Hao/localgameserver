package models.vo.module
{
   import com.wdcgame.utils.VoBasic;
   
   public class TongtianRiverEscortTargetVo extends VoBasic
   {
      
      public var id:Number;
      
      public var name:String;
      
      public var type:Number;
      
      public var openStallProbability:String;
      
      public var target_type:String;
      
      public var target_subType:String;
      
      public var target_num:String;
      
      public var targets:Array;
      
      public var nums:Array;
      
      public var jingshuNumScale:Number;
      
      public var activityId:Number;
      
      public function TongtianRiverEscortTargetVo()
      {
         super();
      }
      
      override public function buildFromObject(param1:Object) : void
      {
         super.buildFromObject(param1);
         targets = target_subType.split(";");
         nums = target_num.split(";");
      }
      
      public function get moneyName() : String
      {
         return "经书";
      }
      
      public function get moneyNum() : int
      {
         return int(nums[0]);
      }
      
      public function get moneyId() : int
      {
         return 101000021;
      }
      
      public function get propName() : String
      {
         return targets.length == 2 ? ItemVoManager.getIns().getPropName(propId) : "";
      }
      
      public function get propNum() : int
      {
         return int(nums[1] || 0);
      }
      
      public function get propId() : int
      {
         return int(targets[1]);
      }
      
      public function get moneyNameNum() : String
      {
         return moneyName + "x" + moneyNum;
      }
      
      public function get propNameNum() : String
      {
         return propName + "x" + propNum;
      }
   }
}

