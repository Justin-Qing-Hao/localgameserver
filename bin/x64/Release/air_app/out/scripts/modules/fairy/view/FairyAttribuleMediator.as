package modules.fairy.view
{
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.fairy.model.FairyProxy;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class FairyAttribuleMediator extends EventMediator
   {
      
      private var viewer:FairyAttribuleView = new FairyAttribuleView();
      
      private var proxy:FairyProxy;
      
      public function FairyAttribuleMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = facade.retrieveProxy("FairyProxy") as FairyProxy;
         viewer.newAddEventListener("event-click",onClick);
      }
      
      protected function onClick(param1:MoonEvent) : void
      {
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         if(param1 == "btn_train")
         {
            facade.sendNotification("OPEN_FAIRY_TRAIN");
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_FAIRY_ATTR","CLOSE_VIEW","UPDATE_SELECT","UPDATE_TRAIN"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "CLOSE_VIEW":
               viewer.removeFromParent();
               break;
            case "OPEN_FAIRY_ATTR":
               container.addChild(viewer);
               break;
            case "UPDATE_SELECT":
               viewer.setData(param1.getBody());
               break;
            case "UPDATE_TRAIN":
               viewer.updateTrain();
         }
      }
      
      override public function onRemove() : void
      {
         viewer.newRemoveEventListener("event-click",onClick);
         viewer.dispose();
         viewer = null;
         container = null;
      }
   }
}

