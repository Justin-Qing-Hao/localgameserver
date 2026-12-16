package modules.speedDevelop.view
{
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.speedDevelop.model.SDProxy;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class SDRechargeMediator extends EventMediator
   {
      
      private var viewer:SDRechargeView = new SDRechargeView();
      
      private var proxy:SDProxy;
      
      public function SDRechargeMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = facade.retrieveProxy("SDProxy") as SDProxy;
         viewer.newAddEventListener("event-click",onClick);
      }
      
      protected function onClick(param1:MoonEvent) : void
      {
         var e:MoonEvent = param1;
         proxy.againSure(214).backFunction = function():void
         {
            proxy.buyShop(e.data);
         };
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         if(param1 == "btn_gift")
         {
            proxy.getGift();
         }
         else
         {
            Unify.goTopUp();
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_SD_RECHARGE","SD_CLOSE_VIEW","UPDATE_RECHARGE","UPDATE_ITEM","UPDATE_MONEY"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "SD_CLOSE_VIEW":
               viewer.removeFromParent();
               break;
            case "OPEN_SD_RECHARGE":
               container.addChild(viewer);
               break;
            case "UPDATE_ITEM":
            case "UPDATE_RECHARGE":
            case "UPDATE_MONEY":
               facade.sendNotification("UPDATE_RED");
               if(viewer.parent)
               {
                  viewer.update();
               }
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

