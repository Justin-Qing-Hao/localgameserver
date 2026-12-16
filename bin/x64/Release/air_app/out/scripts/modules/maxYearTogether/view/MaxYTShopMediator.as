package modules.maxYearTogether.view
{
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.maxYearTogether.model.MaxYTProxy;
   import org.puremvc.as3.interfaces.INotification;
   
   public class MaxYTShopMediator extends EventMediator
   {
      
      private var viewer:MaxYTShopView = new MaxYTShopView();
      
      private var proxy:MaxYTProxy;
      
      public function MaxYTShopMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = facade.retrieveProxy("MaxYTProxy") as MaxYTProxy;
      }
      
      override protected function buttonHandler(param1:String) : void
      {
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_SHOP","CLOSE_VIEW","UPDATE_SHOP"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "CLOSE_VIEW":
               viewer.removeFromParent();
               break;
            case "OPEN_SHOP":
               container.addChild(viewer);
               break;
            case "UPDATE_SHOP":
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

