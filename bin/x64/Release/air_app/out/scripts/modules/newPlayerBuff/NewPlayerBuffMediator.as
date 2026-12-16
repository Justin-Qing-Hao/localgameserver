package modules.newPlayerBuff
{
   import com.ywxgame.models.manager.GiftBagManager;
   import models.configs.CommonConfig;
   import models.proxys.RequestProxy;
   import modules.BasicMediator;
   
   public class NewPlayerBuffMediator extends BasicMediator
   {
      
      private var viewer:NewPlayerBuffModule;
      
      public function NewPlayerBuffMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         viewer = param2 as NewPlayerBuffModule;
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         var proxy:RequestProxy;
         var btnName:String = param1;
         super.buttonHandler(btnName);
         if(btnName == "btn_get")
         {
            proxy = new RequestProxy();
            proxy.sendMessage("scene.giftHandler.getTongTianBuff",function(param1:Object):void
            {
               proxy.alert(0,"领取成功");
               facade.sendNotification("CMD_GIVE_ITEM",param1);
               GiftBagManager.getIns().pushGiftId(CommonConfig.tongtianBuffGiftId);
               facade.sendNotification("CLOSE_MODULE_BTN","newPlayerBuff");
               removeMySelf();
            });
         }
      }
   }
}

