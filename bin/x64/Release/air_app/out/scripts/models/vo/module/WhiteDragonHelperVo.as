package models.vo.module
{
   import com.wdcgame.utils.VoBasic;
   
   public class WhiteDragonHelperVo extends VoBasic
   {
      
      public var id:Number;
      
      public var activityId:Number;
      
      public var changeId:Number;
      
      public var continueTime:Number;
      
      public var buffTaskId:Number;
      
      public var roleConditions:Number;
      
      public var open_ticket:Number;
      
      public var open_type:String;
      
      public var open_subType:String;
      
      public var open_count:String;
      
      public var icon:String;
      
      public var buffIcon:String;
      
      public var shopId:String;
      
      public var titleIcon:String;
      
      public var titleName:Array;
      
      public function WhiteDragonHelperVo()
      {
         super();
      }
      
      public function get isBuffTaskCanReward() : Boolean
      {
         return false;
      }
   }
}

