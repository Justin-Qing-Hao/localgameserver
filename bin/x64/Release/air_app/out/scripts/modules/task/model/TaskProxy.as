package modules.task.model
{
   import com.ywxgame.models.manager.EventManager;
   import com.ywxgame.models.manager.EveryDaySetting;
   import com.ywxgame.models.manager.TaskManager;
   import localachievement.AchievementBridge;
   import models.constants.Const;
   import models.managers.CommandModelManager;
   import models.managers.UserModelManager;
   import models.proxys.RequestProxy;
   import models.vo.module.ItemVoManager;
   import modules.utils.CreateComponent;
   import modules.utils.Unify;
   
   public class TaskProxy extends RequestProxy
   {
      
      public static const NAME:String = "TaskProxy";
      
      public var isShowItem:Boolean = true;
      
      public function TaskProxy(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
      }
      
      public static function getTaskLabel(param1:int) : int
      {
         if(ItemVoManager.getIns().hasConfigVoById(param1,"TaskType"))
         {
            return ItemVoManager.getIns().getConfigVoById(param1,"TaskType").label;
         }
         return int(String(param1).substr(0,2));
      }
      
      public function commit(param1:Object) : void
      {
         if(AchievementBridge.handles(param1))
         {
            AchievementBridge.commit(this,param1);
            return;
         }
         sendMessage("scene.questHandler.commitQuest",commitBack,param1);
         facade.sendNotification(Const.NEXT_GUIDE);
      }
      
      protected function commitBack(param1:Object) : void
      {
         param1.from = "task";
         facade.sendNotification("CMD_GIVE_ITEM",param1);
         TaskManager.getIns().type = getTaskLabel(param1.quest.id);
         TaskManager.getIns().stateGetReward(param1.quest.id);
         facade.sendNotification("UPDATE_ITEM",3);
         facade.sendNotification("UPDATE_TASK_NAVIGATE");
         if(param1.quest.id == 1305)
         {
            facade.sendNotification("CMD_INIT_CARD_HOUSE","cardHouse");
         }
         if(isShowItem)
         {
            facade.sendNotification("CMD_SHOW_ITEM",param1);
         }
         else
         {
            facade.sendNotification("GET_REWARD_SHOW_ALL",param1);
         }
         EventManager.emit("update task",param1);
      }
      
      public function accept(param1:Object) : void
      {
         sendMessage("scene.questHandler.acceptQuest",acceptBack,param1);
      }
      
      private function acceptBack(param1:Object) : void
      {
         this.updateDayNum(param1);
         TaskManager.getIns().type = getTaskLabel(param1.quest.id);
         TaskManager.getIns().stateAccept(param1.quest);
         facade.sendNotification("UPDATE_ITEM");
         facade.sendNotification("UPDATE_TASK_NAVIGATE");
      }
      
      public function getWanted(param1:Object) : void
      {
         sendMessage("scene.questHandler.getWantedQuestList",getWantedBack,param1);
      }
      
      private function getWantedBack(param1:Object) : void
      {
      }
      
      public function giveup(param1:Object) : void
      {
         sendMessage("scene.questHandler.giveUpQuest",giveupBack,param1);
      }
      
      private function giveupBack(param1:Object) : void
      {
         this.updateDayNum(param1);
         TaskManager.getIns().stateGiveup(param1.qId);
         facade.sendNotification("UPDATE_ITEM");
         facade.sendNotification("UPDATE_TASK_NAVIGATE");
      }
      
      public function addProgress(param1:Object) : void
      {
         sendMessage("scene.questHandler.activeAddQuestProgress",addProgressBack,param1);
      }
      
      private function addProgressBack(param1:Object) : void
      {
         Unify.player.quxiefu = 0;
         var _loc2_:Object = param1.quest.data;
         TaskManager.getIns().type = getTaskLabel(_loc2_.id);
         TaskManager.getIns().updateProgress(_loc2_);
         facade.sendNotification("UPDATE_ITEM");
      }
      
      public function goToBattle(param1:int) : void
      {
         if(ItemVoManager.getIns().isLevelNum(param1))
         {
            CommandModelManager.goToBattle(param1,UserModelManager.getIns().getCurretPlayerInfo().pMode,false,1,null);
            facade.sendNotification("CLOSE_MODULE");
         }
         else
         {
            CreateComponent.createAutoWarnBar("",3,184);
         }
      }
      
      public function goToCreateTeam(param1:int) : void
      {
         facade.sendNotification("CMD_CREATE_MODULE",{},"createTeam");
         facade.sendNotification("CLOSE_MODULE");
      }
      
      public function updateDayNum(param1:Object) : void
      {
         if(param1.everyDaySetting)
         {
            EveryDaySetting.getIns().initData(param1);
            facade.sendNotification("UPDATE_TASK_NUM");
         }
      }
   }
}

