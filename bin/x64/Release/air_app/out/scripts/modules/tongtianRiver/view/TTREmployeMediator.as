package modules.tongtianRiver.view
{
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.tongtianRiver.model.TTRProxy;
   import modules.utils.time.TimeFactory;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class TTREmployeMediator extends EventMediator
   {
      
      private var viewer:TTREmployeView = new TTREmployeView();
      
      private var proxy:TTRProxy;
      
      public function TTREmployeMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = facade.retrieveProxy("TTRProxy") as TTRProxy;
         viewer.newAddEventListener("event-click",onClick);
      }
      
      private function onClick(param1:MoonEvent) : void
      {
         facade.sendNotification("HIRE_READY",param1.data);
         viewer.removeFromParent();
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         switch(param1)
         {
            case "btn_close":
               viewer.removeFromParent();
               break;
            case "btn_apply":
               proxy.employeApply({});
               break;
            case "btn_refresh":
               this.requestList();
         }
      }
      
      private function requestList() : void
      {
         if(TimeFactory.getIns().getContentTime(viewer.timeName) == null)
         {
            viewer.setRefreshTime();
            proxy.employeList({});
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_TTR_EMPLOYE","HIRE_LIST","HIRE_APPLY"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "OPEN_TTR_EMPLOYE":
               container.addChild(viewer);
               this.requestList();
               break;
            case "HIRE_APPLY":
               if(viewer.parent)
               {
                  viewer.update();
               }
               break;
            case "HIRE_LIST":
               viewer.setData(param1.getBody());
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

