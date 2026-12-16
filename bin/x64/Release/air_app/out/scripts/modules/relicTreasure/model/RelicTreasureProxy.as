package modules.relicTreasure.model
{
   import models.vo.module.RelicEventVo;
   import models.vo.module.RelicTreasureVo;
   import modules.task.model.TaskProxy;
   import modules.utils.CreateComponent;
   import modules.utils.Unify;
   
   public class RelicTreasureProxy extends TaskProxy
   {
      
      public static const NAME:String = "RelicTreasureProxy";
      
      private static var ITEMID:Number = 0;
      
      public static var relicTreasure:Object = 0;
      
      public function RelicTreasureProxy(param1:String = null, param2:Object = null)
      {
         super("RelicTreasureProxy",param2);
      }
      
      public static function get itemId() : Number
      {
         var _loc1_:Array = null;
         if(ITEMID == 0)
         {
            _loc1_ = Unify.vos("RelicTreasure");
            ITEMID = Number(_loc1_[0].subType);
         }
         return ITEMID;
      }
      
      public static function isCanStart(param1:RelicTreasureVo, param2:int = 1) : Boolean
      {
         if(Unify.getItemNumById(RelicTreasureProxy.itemId) < param1.count)
         {
            if(param2 == 1)
            {
               CreateComponent.createAutoWarnBar("道具不足");
            }
            return false;
         }
         return true;
      }
      
      public static function hasNum(param1:RelicTreasureVo) : Boolean
      {
         var _loc2_:int = int(RelicTreasureProxy.rewardCnt(param1));
         if(_loc2_ <= 0)
         {
            CreateComponent.createAutoWarnBar("次数不足");
            return false;
         }
         return true;
      }
      
      public static function rewardCnt(param1:RelicTreasureVo) : int
      {
         var _loc3_:Object = RelicTreasureProxy.relicTreasure.progress[param1.id];
         var _loc2_:int = int(_loc3_ ? _loc3_.rewardCnt : 0);
         return param1.receiveNum - _loc2_;
      }
      
      public static function currPos() : int
      {
         return int(RelicTreasureProxy.relicTreasure.curId || 0);
      }
      
      public function beginRelic(param1:Object) : void
      {
         sendMessage("scene.activityHandler.beginRelicTreasure",beginRelicBack,param1,alwaycallBack);
      }
      
      private function beginRelicBack(param1:Object) : void
      {
         this.updateSaveData(param1);
         facade.sendNotification("UPDATE_EVENT",param1);
      }
      
      private function alwaycallBack(param1:Object) : void
      {
         if(param1.code != 200)
         {
            facade.sendNotification("CLOSE_VIEW");
         }
      }
      
      public function endRelic(param1:Object) : void
      {
         sendMessage("scene.activityHandler.endRelicTreasure",endRelicBack,param1);
      }
      
      private function endRelicBack(param1:Object) : void
      {
         var _loc2_:RelicEventVo = null;
         if(param1.eventId >= 5)
         {
            _loc2_ = Unify.vo(param1.eventId,"RelicEvent");
            param1["tips"] = _loc2_.describe;
            this.updateSaveData(param1);
         }
         else
         {
            facade.sendNotification("CMD_GIVE_ITEM",param1);
         }
         RelicTreasureProxy.relicTreasure = param1.relicTreasure;
         facade.sendNotification("UPDATE_VIEW",param1);
      }
   }
}

