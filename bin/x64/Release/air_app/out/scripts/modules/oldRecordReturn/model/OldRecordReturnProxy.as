package modules.oldRecordReturn.model
{
   import com.ywxgame.models.manager.OldRecordReturnManager;
   import com.ywxgame.models.manager.TaskManager;
   import com.ywxgame.models.vo.TaskDataVo;
   import modules.task.model.TaskProxy;
   
   public class OldRecordReturnProxy extends TaskProxy
   {
      
      public static const NAME:String = "OldRecordReturnProxy";
      
      public function OldRecordReturnProxy(param1:String = null, param2:Object = null)
      {
         super("OldRecordReturnProxy",param2);
      }
      
      override public function commit(param1:Object) : void
      {
         super.commit(param1);
      }
      
      override protected function commitBack(param1:Object) : void
      {
         var _loc5_:int = 0;
         var _loc4_:Object = null;
         if(param1.hasOwnProperty("give"))
         {
            _loc5_ = 0;
            while(_loc5_ < param1.give.length)
            {
               _loc4_ = param1.give[_loc5_];
               if(_loc4_.type == "coin")
               {
                  OldRecordReturnManager.getIns().addScore(_loc4_.count);
               }
               _loc5_++;
            }
         }
         var _loc2_:int = int(param1.quest.id);
         var _loc3_:TaskDataVo = TaskManager.getIns().getOldRecordTaskData(_loc2_);
         _loc3_.status = 3;
         super.commitBack(param1);
      }
      
      public function getReward(param1:Object) : void
      {
         sendMessage("scene.activityHandler.getReturnPointReward",getRewardBack,param1);
      }
      
      protected function getRewardBack(param1:Object) : void
      {
         this.updateSaveData(param1);
         OldRecordReturnManager.getIns().initData(param1);
         facade.sendNotification("UPDATE_ITEM");
      }
      
      public function getCodeReward(param1:Object) : void
      {
         sendMessage("scene.activityHandler.oldRecordInvite",getCodeRewardBack,param1);
      }
      
      protected function getCodeRewardBack(param1:Object) : void
      {
         this.updateSaveData(param1);
         OldRecordReturnManager.getIns().initData(param1);
         facade.sendNotification("UPDATE_ITEM");
      }
      
      public function requestAll(param1:Object) : void
      {
         sendMessage("scene.activityHandler.getAllMyInvite",requestAllBack,param1);
      }
      
      protected function requestAllBack(param1:Object) : void
      {
         OldRecordReturnManager.getIns().initData(param1);
         facade.sendNotification("UPDATE_ALL_OLD",param1.invitee);
         facade.sendNotification("UPDATE_LIGHT_EFFECT");
      }
      
      public function getInviteReward(param1:Object) : void
      {
         sendMessage("scene.activityHandler.getInviteReward",getInviteRewardBack,param1);
      }
      
      protected function getInviteRewardBack(param1:*) : void
      {
         this.updateSaveData(param1);
         this.requestAllBack(param1);
      }
      
      public function removeOldPlayer(param1:Object) : void
      {
         sendMessage("scene.activityHandler.removeInvitee",removeOldPlayerBack,param1);
      }
      
      protected function removeOldPlayerBack(param1:*) : void
      {
         facade.sendNotification("REMOVE_OLD_PLAYER",param1.uid);
      }
   }
}

