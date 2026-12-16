package modules.minYearTogether.view
{
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.minYearTogether.model.MYTProxy;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class MYTFontMediator extends EventMediator
   {
      
      private var viewer:MYTFontView = new MYTFontView();
      
      private var proxy:MYTProxy;
      
      public function MYTFontMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         viewer.newAddEventListener("event-click",onClick);
         proxy = facade.retrieveProxy("MYTProxy") as MYTProxy;
      }
      
      protected function onClick(param1:MoonEvent) : void
      {
         proxy.buyShop(param1.data);
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_MYT_FONT","UPDATE_MONEY","CLOSE_VIEW"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "CLOSE_VIEW":
               viewer.removeFromParent();
               break;
            case "OPEN_MYT_FONT":
               container.addChild(viewer);
               break;
            case "UPDATE_MONEY":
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

