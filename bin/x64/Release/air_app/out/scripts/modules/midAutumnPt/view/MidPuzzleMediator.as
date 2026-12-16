package modules.midAutumnPt.view
{
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.midAutumnPt.model.MidAutPtProxy;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class MidPuzzleMediator extends EventMediator
   {
      
      private var viewer:MidPuzzleView = new MidPuzzleView();
      
      private var proxy:MidAutPtProxy;
      
      public function MidPuzzleMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = facade.retrieveProxy("MidAutPtProxy") as MidAutPtProxy;
         viewer.newAddEventListener("event-click",onSendMessage);
         viewer.newAddEventListener("complete",onSendMessage);
      }
      
      protected function onSendMessage(param1:MoonEvent) : void
      {
         if(param1.type == "event-click")
         {
            proxy.openBoxShowItem();
         }
         else
         {
            proxy.complete({"type":0});
         }
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         var str:String;
         var btnName:String = param1;
         if(btnName == "btn_close")
         {
            proxy.againSure(866).backFunction = this.viewer.removeFromParent;
         }
         else if(btnName == "btnFree")
         {
            proxy.complete({"type":1});
         }
         else if(btnName == "btnTicket")
         {
            str = Unify.tip(857,MidAutPtProxy.help.ticketComplete);
            proxy.againSure(0,str).backFunction = function():void
            {
               proxy.complete({"type":2});
            };
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_MID_PUZZLE","OPEN_BOX","CLOSE_SHOW_ITEM"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:Object = null;
         switch(param1.getName())
         {
            case "OPEN_MID_PUZZLE":
               container.addChild(viewer);
               viewer.initData();
               break;
            case "OPEN_BOX":
               _loc2_ = param1.getBody();
               if(_loc2_.type == 1 || _loc2_.type == 2)
               {
                  viewer.ticketComplete();
               }
               break;
            case "CLOSE_SHOW_ITEM":
               if(viewer.parent)
               {
                  viewer.removeFromParent();
               }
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

