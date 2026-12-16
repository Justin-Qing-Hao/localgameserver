package modules.maxYearTogether.view
{
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.maxYearTogether.model.MaxYTProxy;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class MaxYTJiziMediator extends EventMediator
   {
      
      private var viewer:MaxYTJiziView = new MaxYTJiziView();
      
      private var proxy:MaxYTProxy;
      
      public function MaxYTJiziMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = facade.retrieveProxy("MaxYTProxy") as MaxYTProxy;
         viewer.newAddEventListener("event-click",onClick);
      }
      
      protected function onClick(param1:MoonEvent) : void
      {
         proxy.buyShop(param1.data);
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_JIZI","CLOSE_VIEW","UPDATE_MONEY"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "CLOSE_VIEW":
               viewer.removeFromParent();
               break;
            case "OPEN_JIZI":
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

