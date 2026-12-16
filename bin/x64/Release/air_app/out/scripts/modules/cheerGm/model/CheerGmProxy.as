package modules.cheerGm.model
{
   import com.ywxgame.models.manager.CheerGmManager;
   import com.ywxgame.models.manager.EveryDaySetting;
   import models.proxys.RequestProxy;
   import modules.utils.Unify;
   
   public class CheerGmProxy extends RequestProxy
   {
      
      public static const NAME:String = "CheerGmProxy";
      
      private var cheerData:Object;
      
      public function CheerGmProxy(param1:String = null, param2:Object = null)
      {
         super("CheerGmProxy",param2);
      }
      
      public function getWorld(param1:Object) : void
      {
         sendMessage("scene.activityHandler.getNPCCheerData",getWorldBack,param1);
      }
      
      private function getWorldBack(param1:Object) : void
      {
         if(cheerData)
         {
            cheerData["tips"] = Unify.tip(584,[CheerGmManager.getIns().npcName,cheerData.addCheerVal]);
            this.updateSaveData(cheerData);
            if(cheerData.eventType == 1)
            {
               alert(0,"再来一次");
            }
         }
         CheerGmManager.getIns().initWorld(param1);
         facade.sendNotification("UPDATE_WORLD");
      }
      
      public function addFree(param1:Object) : void
      {
         sendMessage("scene.activityHandler.gmCheer",addCheekBack,param1);
      }
      
      public function addTicket(param1:Object) : void
      {
         sendMessage("scene.activityHandler.gmCheerWithTicket",addCheekBack,param1);
      }
      
      private function addCheekBack(param1:Object) : void
      {
         this.cheerData = param1;
         EveryDaySetting.getIns().initData(param1);
         CheerGmManager.getIns().initPerson(param1);
         facade.sendNotification("UPDATE_PERSON",param1);
      }
      
      public function getGmCheerReward(param1:Object) : void
      {
         sendMessage("scene.activityHandler.getGmCheerReward",getGmCheerRewardBack,param1);
      }
      
      private function getGmCheerRewardBack(param1:Object) : void
      {
         CheerGmManager.getIns().initPerson(param1);
         this.updateSaveData(param1);
         facade.sendNotification("UPDATE_WORLD");
      }
   }
}

