package modules.sweep.view
{
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import modules.EventMediator;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class MiniSweepMediator extends EventMediator
   {
      
      private var viewer:MiniSweepView;
      
      public function MiniSweepMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         viewer = new MiniSweepView(param2 as MovieClip);
         super(param1,viewer,param3);
         container = param2 as Sprite;
         this.renderComplete();
         viewer.newAddEventListener("event-click",onSendMessage);
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         if(param1.data.type == "propItem")
         {
            facade.sendNotification("CMD_USE_ITEM",param1.data);
         }
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         if(param1 == "btn_add")
         {
            viewer.addPropPanel();
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["USE_ITEM","UPDATE_SWEEP"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
         switch(param1.getName())
         {
            case "USE_ITEM":
               viewer.alert(0,"使用成功，扫荡能量+10");
               viewer.updatePropPanel();
               break;
            case "UPDATE_SWEEP":
               viewer.updateText();
         }
      }
   }
}

