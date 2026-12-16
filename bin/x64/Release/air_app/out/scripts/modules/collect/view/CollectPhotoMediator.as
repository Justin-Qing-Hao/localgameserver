package modules.collect.view
{
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.collect.model.CollectProxy;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class CollectPhotoMediator extends EventMediator
   {
      
      private var viewer:CollectPhotoView = new CollectPhotoView();
      
      private var proxy:CollectProxy;
      
      public function CollectPhotoMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = facade.retrieveProxy("CollectProxy") as CollectProxy;
         viewer.newAddEventListener("event-click",onClick);
         viewer.newAddEventListener("complete",onClick);
      }
      
      protected function onClick(param1:MoonEvent) : void
      {
         if(param1.type == "event-click")
         {
            proxy.photoRemove(param1.data);
         }
         else
         {
            proxy.photoReward(param1.data);
         }
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         if(param1 == "btn_close")
         {
            this.viewer.removeFromParent();
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_CS_PHOTO","UPDATE_PHOTO","UPDATE_PHOTO_REWARD","CLOSE_VIEW"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "CLOSE_VIEW":
               viewer.removeFromParent();
               break;
            case "OPEN_CS_PHOTO":
               container.addChild(viewer);
               viewer.update();
               break;
            case "UPDATE_PHOTO":
               if(viewer.parent)
               {
                  viewer.update();
               }
               break;
            case "UPDATE_PHOTO_REWARD":
               viewer.updateReward();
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

