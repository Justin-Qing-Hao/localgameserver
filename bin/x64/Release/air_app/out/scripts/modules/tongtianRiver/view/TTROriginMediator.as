package modules.tongtianRiver.view
{
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.tongtianRiver.model.TTRProxy;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class TTROriginMediator extends EventMediator
   {
      
      private var viewer:TTROriginView = new TTROriginView();
      
      private var proxy:TTRProxy;
      
      public function TTROriginMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = facade.retrieveProxy("TTRProxy") as TTRProxy;
         viewer.newAddEventListener("OPEN_TTR_EMPLOYE",onOpenEmploye);
         viewer.newAddEventListener("event-click",onClick);
      }
      
      private function onClick(param1:MoonEvent) : void
      {
         proxy.buyTarget(param1.data);
      }
      
      private function onOpenEmploye(param1:MoonEvent) : void
      {
         facade.sendNotification("OPEN_TTR_EMPLOYE");
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         switch(param1)
         {
            case "btn_close":
               viewer.removeFromParent();
               break;
            case "btn_refresh":
               if(viewer.isMaxGood)
               {
                  viewer.alert(0,"已经刷到最好，无需再刷");
               }
               else
               {
                  proxy.refresh({});
               }
               break;
            case "btn_start":
               proxy.escort(viewer.hireData);
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_TTR_ORIGIN","UPDATE_DATA","HIRE_READY","CLOSE_VIEW"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "OPEN_TTR_ORIGIN":
               container.addChild(viewer);
               viewer.setInitDataHandler();
               break;
            case "UPDATE_DATA":
               viewer.setInitDataHandler();
               break;
            case "HIRE_READY":
               viewer.setHire(param1.getBody());
               break;
            case "CLOSE_VIEW":
               viewer.removeFromParent();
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

