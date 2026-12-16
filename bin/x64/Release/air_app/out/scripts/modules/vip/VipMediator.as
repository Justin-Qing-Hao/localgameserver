package modules.vip
{
   import com.ywxgame.models.manager.GiftBagManager;
   import models.proxys.RequestProxy;
   import models.vo.module.VIPVo;
   import modules.BasicMediator;
   import modules.utils.Unify;
   import org.puremvc.as3.interfaces.INotification;
   
   public class VipMediator extends BasicMediator
   {
      
      private var viewer:VipModule;
      
      public function VipMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         viewer = param2 as VipModule;
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         var hasGetVipGift:Boolean;
         var vipVo:VIPVo;
         var tipId:int;
         var giftId:int;
         var btnName:String = param1;
         super.buttonHandler(btnName);
         switch(btnName)
         {
            case "btn_recharge":
               Unify.goTopUp();
               break;
            case "btn_get":
               hasGetVipGift = viewer.hasGetVipGift;
               vipVo = viewer.currVipVo;
               tipId = hasGetVipGift ? 248 : 842;
               giftId = hasGetVipGift ? vipVo.giftBagId : vipVo.vipGiftBagId;
               viewer.againSure(tipId).backFunction = (function():*
               {
                  var back:Function;
                  return back = function():void
                  {
                     var _loc1_:RequestProxy = new RequestProxy();
                     _loc1_.sendMessage("scene.giftHandler.getGift",backFunction,{"giftId":giftId});
                  };
               })();
         }
      }
      
      private function backFunction(param1:Object) : void
      {
         trace(param1);
         GiftBagManager.getIns().initData(param1);
         facade.sendNotification("CMD_GIVE_ITEM",param1);
         facade.sendNotification("CMD_SHOW_ITEM",param1);
         viewer.updateGift();
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
         var _loc2_:String = param1.getName();
         if(_loc2_ == "UPDATE_MONEY" && viewer != null) viewer.refreshVip();
      }
      
      override public function listNotificationInterests() : Array
      {
         return nameList;
      }
      
      override protected function createNameList() : void
      {
         super.createNameList();
         nameList.push("UPDATE_MONEY");
      }
      
      override public function onRemove() : void
      {
         super.onRemove();
      }
   }
}

