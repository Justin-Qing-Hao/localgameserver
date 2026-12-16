package modules.activity.view
{
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class ActivityInputMediator extends EventMediator
   {
      
      private var viewer:ActivityInputView = new ActivityInputView();
      
      public function ActivityInputMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         viewer.newAddEventListener("event-click",onSendMessage);
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         var _loc2_:int = 0;
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         if(param1 == "btn_submit")
         {
            Unify.openWebByUrl(viewer.vo.webUrl);
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["UPDATE_ITEM"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:String = param1.getName();
         if("UPDATE_ITEM" !== _loc2_)
         {
         }
      }
      
      public function get view() : ActivityInputView
      {
         return viewer;
      }
      
      override public function onRemove() : void
      {
         viewer.dispose();
         viewer = null;
         container = null;
      }
   }
}

