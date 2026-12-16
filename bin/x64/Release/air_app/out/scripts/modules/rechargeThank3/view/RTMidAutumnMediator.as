package modules.rechargeThank3.view
{
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.shop.model.ShopProxy;
   import org.puremvc.as3.interfaces.INotification;
   
   public class RTMidAutumnMediator extends EventMediator
   {
      
      private var viewer:RTMidAutumnView = new RTMidAutumnView();
      
      public function RTMidAutumnMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
      }
      
      protected function sendMessage() : void
      {
         var _loc1_:ShopProxy = new ShopProxy();
         _loc1_.buyShop(viewer.param);
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         if(param1 == "btn_close")
         {
            viewer.removeFromParent();
         }
         else if(param1 == "btn_get")
         {
            sendMessage();
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_MID_AUT","UPDATE_MONEY","UPDATE_RECHARGE"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "OPEN_MID_AUT":
               container.addChild(viewer);
               viewer.update();
               break;
            case "UPDATE_MONEY":
            case "UPDATE_RECHARGE":
               if(viewer.parent)
               {
                  viewer.update();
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

