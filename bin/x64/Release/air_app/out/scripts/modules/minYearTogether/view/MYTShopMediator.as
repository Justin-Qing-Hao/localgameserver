package modules.minYearTogether.view
{
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.minYearTogether.model.MYTProxy;
   import org.puremvc.as3.interfaces.INotification;
   
   public class MYTShopMediator extends EventMediator
   {
      
      private var viewer:MYTShopView = new MYTShopView();
      
      private var proxy:MYTProxy;
      
      public function MYTShopMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = facade.retrieveProxy("MYTProxy") as MYTProxy;
      }
      
      override protected function buttonHandler(param1:String) : void
      {
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_MYT_SHOP","UPDATE_SHOP","CLOSE_VIEW"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "CLOSE_VIEW":
               viewer.removeFromParent();
               break;
            case "OPEN_MYT_SHOP":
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

