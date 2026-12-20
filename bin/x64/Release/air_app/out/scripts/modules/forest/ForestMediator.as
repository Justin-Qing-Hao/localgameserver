package modules.forest
{
   import localfix.LocalDailyUI;
   import models.managers.CommandModelManager;
   import models.managers.UserModelManager;
   import models.proxys.RequestProxy;
   import models.vo.module.ItemVoManager;
   import modules.BasicMediator;
   import modules.sweep.model.SweepProxy;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class ForestMediator extends BasicMediator
   {
      
      private var viewer:ForestModule;
      
      public function ForestMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         viewer = param2 as ForestModule;
         viewer.newAddEventListener("event-click",onClick);
      }
      
      protected function onClick(param1:MoonEvent) : void
      {
         var _loc2_:int = int(param1.data.id);
         if(param1.data.sweep)
         {
            openSweep({"id":300113,"type":4});
            return;
         }
         if(LocalDailyUI.nativeStageClick(_loc2_))
         {
            return;
         }
         if(param1.dataType)
         {
            goFight(_loc2_);
         }
         else
         {
            facade.sendNotification("CMD_AGAIN_FIGHT",_loc2_);
         }
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         var _loc4_:int = 0;
         var _loc3_:Object = null;
         super.buttonHandler(param1);
         var _loc2_:int = viewer.dungeonId;
         switch(param1)
         {
            case "btn_sweep":
               _loc4_ = 1;
               _loc2_ = SweepProxy.getLastIdByType(_loc4_);
               if(_loc2_ == -1)
               {
                  viewer.alert(1116);
               }
               else
               {
                  openSweep({
                     "id":_loc2_,
                     "type":_loc4_
                  });
               }
               break;
            case "btn_buy":
               _loc3_ = {
                  "dungeonName":_loc2_ == 300113 ? "丹熏山" : "神兽森林",
                  "money":viewer.money
               };
               _loc3_.dungeonId = _loc2_;
               _loc3_.route = "scene.copyHandler.copyBuyCount";
               _loc3_.cb = buyCountBack;
               facade.sendNotification("CMD_BUY_BATTLE_COUNT",_loc3_);
         }
      }
      
      protected function buyCountBack(param1:Object) : void
      {
         var _loc4_:RequestProxy = null;
         var _loc3_:int = 0;
         if(param1.copyNum)
         {
            _loc4_ = new RequestProxy();
            _loc4_.updateSaveData(param1);
            LocalDailyUI.applyDailyCount(param1.dungeon);
            _loc4_.alert(0,"购买成功");
            for(var _loc2_:String in param1.copyNum)
            {
               _loc3_ = int(param1.copyNum[_loc2_]);
               ItemVoManager.getIns().getLevelRecordById(Number(_loc2_)).dailyCount = _loc3_;
            }
         }
         viewer.updateCount();
      }
      
      public function openSweep(param1:Object) : void
      {
         facade.sendNotification("CLOSE_MODULE");
         facade.sendNotification("CMD_CREATE_MODULE",param1,"sweep");
      }
      
      private function goFight(param1:int) : void
      {
         CommandModelManager.goToBattle(param1,UserModelManager.getIns().getCurretPlayerInfo().pMode,false,1,null);
         facade.sendNotification("CLOSE_MODULE");
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
         var _loc2_:String = param1.getName();
         if("" !== _loc2_)
         {
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return nameList;
      }
      
      override protected function createNameList() : void
      {
         super.createNameList();
      }
      
      override public function onRemove() : void
      {
         super.onRemove();
      }
   }
}

