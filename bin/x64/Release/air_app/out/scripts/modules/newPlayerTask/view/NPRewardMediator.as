package modules.newPlayerTask.view
{
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.newPlayerTask.model.NewPlayerTaskProxy;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class NPRewardMediator extends EventMediator
   {
      
      private var viewer:NPRewardView = new NPRewardView();
      
      private var proxy:NewPlayerTaskProxy;
      
      public function NPRewardMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = facade.retrieveProxy("NewPlayerTaskProxy") as NewPlayerTaskProxy;
         viewer.newAddEventListener("event-click",onClick);
      }
      
      private function onClick(param1:MoonEvent) : void
      {
         proxy.commit(viewer.paramGet);
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         if(param1 == "btnBuy")
         {
            proxy.buy(viewer.paramBuy);
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_NP_REWARD","CLOSE_VIEW","UPDATE_ITEM","UPDATE_MONEY","UPDATE_TASK_NAVIGATE"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "CLOSE_VIEW":
               viewer.removeFromParent();
               break;
            case "OPEN_NP_REWARD":
               container.addChild(viewer);
               setData(param1.getBody());
               break;
            case "UPDATE_ITEM":
               viewer.update();
               break;
            case "UPDATE_MONEY":
               if(viewer.parent)
               {
                  viewer.update();
               }
            case "UPDATE_TASK_NAVIGATE":
               if(viewer.parent)
               {
                  viewer.update();
               }
         }
      }
      
      private function setData(param1:Object) : void
      {
         var _loc2_:Object = proxy.getDataByDay(int(param1));
         viewer.setData(_loc2_);
      }
      
      override public function onRemove() : void
      {
         viewer.dispose();
         viewer = null;
         container = null;
      }
   }
}

