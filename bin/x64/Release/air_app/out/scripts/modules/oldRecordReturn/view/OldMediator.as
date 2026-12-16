package modules.oldRecordReturn.view
{
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.oldRecordReturn.model.OldRecordReturnProxy;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class OldMediator extends EventMediator
   {
      
      private var viewer:OldView = new OldView();
      
      private var proxy:OldRecordReturnProxy;
      
      public function OldMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = facade.retrieveProxy("OldRecordReturnProxy") as OldRecordReturnProxy;
         viewer.newAddEventListener("complete",onClick);
         viewer.newAddEventListener("event-click",onClick);
         viewer.newAddEventListener("start",onClick);
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         if(param1 == "btn_close")
         {
            facade.sendNotification("CLOSE_MODULE");
         }
      }
      
      protected function onClick(param1:MoonEvent) : void
      {
         var _loc2_:String = null;
         if(param1.type == "complete")
         {
            proxy.commit(param1.data);
         }
         else if(param1.type == "event-click")
         {
            proxy.getReward(param1.data);
         }
         else if(param1.type == "start")
         {
            _loc2_ = viewer.code;
            if(_loc2_ != "")
            {
               proxy.getCodeReward({"code":_loc2_});
            }
            else
            {
               proxy.alert(0,"邀请码不能为空");
            }
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["oldRecord","UPDATE_ITEM"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "oldRecord":
               container.addChild(viewer);
               break;
            case "UPDATE_ITEM":
               if(viewer.parent)
               {
                  viewer.update();
               }
         }
      }
      
      override public function onRemove() : void
      {
         viewer.newRemoveEventListener("complete",onClick);
         viewer.newRemoveEventListener("event-click",onClick);
         viewer.dispose();
         viewer = null;
         container = null;
      }
   }
}

