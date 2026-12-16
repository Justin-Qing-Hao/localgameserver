package modules.giftBag.view
{
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.giftBag.model.GiftBagProxy;
   import modules.rechargeThank.model.RechargeThankProxy;
   import org.puremvc.as3.interfaces.INotification;
   
   public class XiaoFeiDeYuanBaoMediator extends EventMediator
   {
      
      private var viewer:XiaoFeiDeYuanBaoView = new XiaoFeiDeYuanBaoView();
      
      private var proxy:GiftBagProxy;
      
      public function XiaoFeiDeYuanBaoMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = facade.retrieveProxy("GiftBagProxy") as GiftBagProxy;
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         switch(param1)
         {
            case "btn_close":
               facade.sendNotification("CLOSE_MODULE");
               break;
            case "btnMallYB":
               proxy.openModule("mallYuanbao",null,true);
               break;
            case "btnMall":
               proxy.openModule("mall",null,true);
               break;
            case "btnLog":
               viewer.openLog();
               break;
            case "btnGet":
               sendMessage();
         }
      }
      
      protected function sendMessage() : void
      {
         var _loc1_:RechargeThankProxy = new RechargeThankProxy();
         _loc1_.getConsumeGift({"id":viewer.vo.id});
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["xiaoFeiDeYuanBao","CMD_GIVE_ITEM"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "xiaoFeiDeYuanBao":
               container.addChild(viewer);
               break;
            case "CMD_GIVE_ITEM":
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

