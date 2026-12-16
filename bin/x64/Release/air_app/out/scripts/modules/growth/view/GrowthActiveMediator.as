package modules.growth.view
{
   import flash.display.Sprite;
   import flash.utils.setTimeout;
   import modules.EventMediator;
   import modules.growth.model.GrowthProxy;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class GrowthActiveMediator extends EventMediator
   {
      
      private var viewer:GrowthActiveView = new GrowthActiveView();
      
      private var proxy:GrowthProxy;
      
      public function GrowthActiveMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         var mediatorName:String = param1;
         var viewComponent:Object = param2;
         var assetName:String = param3;
         super(mediatorName,viewer,assetName);
         container = viewComponent as Sprite;
         viewer.newAddEventListener("event-click",onSendMessage);
         proxy = facade.retrieveProxy("RefineProxy") as GrowthProxy;
         setTimeout(function():void
         {
            proxy && proxy.submitStrong();
         },2000);
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         var _loc3_:Object = null;
         var _loc2_:int = 0;
         if(param1.dataType == "1")
         {
            _loc3_ = param1.data;
            proxy.isShowItem = true;
            if(_loc3_.hasOwnProperty("id"))
            {
               proxy.commit({"qId":_loc3_.id});
            }
            else
            {
               proxy.openModule(_loc3_.open,_loc3_.param,true);
            }
         }
         else
         {
            _loc2_ = int(param1.data.split("btnGet")[1]);
            proxy.getReward({"id":_loc2_});
         }
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         var _loc2_:int = 0;
         if(param1 == "btnGetAll")
         {
            facade.sendNotification("OPEN_GET_REWARD_MEDIATOR");
         }
         else
         {
            proxy.isShowItem = true;
            _loc2_ = int(param1.split("btnGet")[1]);
            proxy.getReward({"id":_loc2_});
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["CLOSE_VIEW","OPEN_GROWTH_ACTIVE_MEDIATOR","UPDATE_ITEM"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "CLOSE_VIEW":
               viewer.removeFromParent();
               break;
            case "OPEN_GROWTH_ACTIVE_MEDIATOR":
               container.addChild(viewer);
               break;
            case "UPDATE_ITEM":
               viewer.update();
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

