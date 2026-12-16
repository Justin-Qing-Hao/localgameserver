package modules.demonTower.model
{
   import com.ywxgame.models.manager.DTManager;
   import localfix.LocalDemonTowerUI;
   import models.configs.CommonConfig;
   import models.managers.TowerModelManager;
   import models.proxys.RequestProxy;
   
   public class DTProxy extends RequestProxy
   {
      
      public static const NAME:String = "DTProxy";
      
      public function DTProxy(param1:String = null, param2:Object = null)
      {
         super("DTProxy",param2);
      }
      
      public function getInfo(param1:int = 0) : void
      {
         if(LocalDemonTowerUI.isLocal())
         {
            LocalDemonTowerUI.info(param1);
            return;
         }
         sendMessage("scene.demonTowerHandler.switchToLayer",getInfoBack,{"layer":param1});
      }
      
      private function getInfoBack(param1:Object) : void
      {
         DTManager.getIns().initData(param1);
         facade.sendNotification("UPDATE_DATA");
      }
      
      public function start(param1:Object) : void
      {
         if(LocalDemonTowerUI.isLocal())
         {
            LocalDemonTowerUI.start(param1);
            return;
         }
         var _loc2_:int = DTManager.getIns().currId;
         var _loc3_:Array = DTManager.getIns().towerIds;
         TowerModelManager.getIns().type = param1.type;
         TowerModelManager.getIns().init(_loc2_,_loc3_,null);
         facade.sendNotification("CLOSE_MODULE");
      }
      
      public function buyCount() : void
      {
         var _loc1_:Object = {"money":CommonConfig.demonTowerChallengeTicket};
         _loc1_.route = "scene.demonTowerHandler.buyChallengeNum";
         _loc1_.dungeonName = "镇妖塔";
         _loc1_.cb = buyCountBack;
         facade.sendNotification("CMD_BUY_BATTLE_COUNT",_loc1_);
      }
      
      private function buyCountBack(param1:Object) : void
      {
         this.alert(0,"购买成功");
         this.updateSaveData(param1);
         getInfoBack(param1);
      }
   }
}

