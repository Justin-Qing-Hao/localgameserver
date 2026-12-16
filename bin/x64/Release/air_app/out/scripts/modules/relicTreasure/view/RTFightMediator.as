package modules.relicTreasure.view
{
   import flash.display.Sprite;
   import models.managers.CommandModelManager;
   import models.managers.UserModelManager;
   import models.vo.module.RelicTreasureVo;
   import modules.EventMediator;
   import modules.relicTreasure.model.RelicTreasureProxy;
   import org.puremvc.as3.interfaces.INotification;
   
   public class RTFightMediator extends EventMediator
   {
      
      private var viewer:RTFightView = new RTFightView();
      
      private var proxy:RelicTreasureProxy;
      
      public function RTFightMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = facade.retrieveProxy("RelicTreasureProxy") as RelicTreasureProxy;
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         var _loc2_:RelicTreasureVo = null;
         if(param1 == "btn_close")
         {
            viewer.removeFromParent();
         }
         else
         {
            _loc2_ = viewer.vo;
            if(RelicTreasureProxy.isCanStart(_loc2_) && RelicTreasureProxy.hasNum(_loc2_))
            {
               if(_loc2_.eventId == "2")
               {
                  facade.sendNotification("OPEN_RT_GUESS",_loc2_);
                  viewer.removeFromParent();
               }
               proxy.beginRelic({"id":_loc2_.id});
            }
         }
      }
      
      private function startFight() : void
      {
         CommandModelManager.goToBattle(viewer.eVo.dungeonId,UserModelManager.getIns().getCurretPlayerInfo().pMode,false,1,null);
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_RT_FIGHT","UPDATE_EVENT","UPDATE_VIEW"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "UPDATE_VIEW":
               viewer.removeFromParent();
               break;
            case "UPDATE_EVENT":
               if(viewer.parent)
               {
                  startFight();
               }
               break;
            case "OPEN_RT_FIGHT":
               container.addChild(viewer);
               viewer.setData(param1.getBody());
         }
      }
      
      override public function onRemove() : void
      {
         viewer.removeFromParent(true);
         viewer = null;
         container = null;
      }
   }
}

