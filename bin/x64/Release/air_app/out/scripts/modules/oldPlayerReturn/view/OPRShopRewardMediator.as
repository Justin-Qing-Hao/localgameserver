package modules.oldPlayerReturn.view
{
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.oldPlayerReturn.model.OldPlayerReturnProxy;
   import org.puremvc.as3.interfaces.INotification;
   
   public class OPRShopRewardMediator extends EventMediator
   {
      
      private var viewer:OPRShopRewardView = new OPRShopRewardView();
      
      private var proxy:OldPlayerReturnProxy;
      
      public function OPRShopRewardMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = facade.retrieveProxy("OldPlayerReturnProxy") as OldPlayerReturnProxy;
      }
      
      override protected function renderComplete() : void
      {
         super.renderComplete();
         viewer.getRewardHandler = getRewardHandler;
      }
      
      protected function getRewardHandler() : void
      {
         proxy.getLoginReward({});
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         if(param1 == "btn_close")
         {
            facade.sendNotification("CLOSE_MODULE");
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_OPR_SHOP_REWARD","UPDATE_LOGIN_REWARD","UPDATE_SHOP"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "OPEN_OPR_SHOP_REWARD":
               container.addChild(viewer);
               break;
            case "UPDATE_SHOP":
               viewer.updateShop();
               break;
            case "UPDATE_LOGIN_REWARD":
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

