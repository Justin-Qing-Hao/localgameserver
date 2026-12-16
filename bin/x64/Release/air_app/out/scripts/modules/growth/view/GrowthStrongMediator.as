package modules.growth.view
{
   import com.ywxgame.models.manager.PetHorseManager;
   import flash.display.Sprite;
   import models.vo.module.StrongerVo;
   import modules.EventMediator;
   import modules.growth.model.GrowthProxy;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class GrowthStrongMediator extends EventMediator
   {
      
      private var viewer:GrowthStrongView = new GrowthStrongView();
      
      private var proxy:GrowthProxy;
      
      public function GrowthStrongMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         viewer.newAddEventListener("event-click",onSendMessage);
         proxy = facade.retrieveProxy("RefineProxy") as GrowthProxy;
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         var _loc2_:StrongerVo = param1.data as StrongerVo;
         if(_loc2_.type == "0")
         {
            proxy.openModule(_loc2_.name,null,true);
         }
         else if(_loc2_.type == "1")
         {
            proxy.openModule("changeStrong",_loc2_.name);
         }
         else if(_loc2_.type == "pet")
         {
            if(PetHorseManager.getIns().petNumber > 0)
            {
               proxy.openModule(_loc2_.name,null,true);
            }
            else
            {
               proxy.alert(0,_loc2_.tips);
            }
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["CLOSE_VIEW","OPEN_GROWTH_STRONG_MEDIATOR"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "CLOSE_VIEW":
               viewer.removeFromParent();
               break;
            case "OPEN_GROWTH_STRONG_MEDIATOR":
               container.addChild(viewer);
         }
      }
      
      override public function onRemove() : void
      {
         viewer.dispose();
         viewer = null;
         container = null;
      }
   }
}

