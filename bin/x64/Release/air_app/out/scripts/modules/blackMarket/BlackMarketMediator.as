package modules.blackMarket
{
   import com.ywxgame.models.manager.EveryDaySetting;
   import models.managers.PlatformManager;
   import models.managers.UserModelManager;
   import models.managers.VipModelManager;
   import models.proxys.RequestProxy;
   import models.vo.module.BlackMarketVo;
   import modules.BasicMediator;
   import modules.utils.Unify;
   import org.moon.TipsManager;
   import org.moon.event.MoonEvent;
   
   public class BlackMarketMediator extends BasicMediator
   {
      
      private var viewer:BlackMarketModule;
      
      private var proxy:RequestProxy;
      
      public function BlackMarketMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         viewer = param2 as BlackMarketModule;
         viewer.newAddEventListener("event-click",onClick);
         requestData();
      }
      
      private function onClick(param1:MoonEvent) : void
      {
         buy(param1.data);
      }
      
      private function buy(param1:Object) : void
      {
         var tip:String;
         var unit:String;
         var data:Object = param1;
         var needNum:int = 0;
         var ownNum:Number = 0;
         var vo:BlackMarketVo = data.vo;
         var count:int = vo.sell_count;
         var shopId:int = vo.id;
         if(vo.consume_subType == "ticket")
         {
            needNum = vo.consume_count;
            ownNum = UserModelManager.getIns().getCurretPlayerInfo().pointTicket;
            tip = "点券不足";
            unit = "点券";
         }
         else if(vo.consume_subType == "spirit")
         {
            needNum = vo.consume_count;
            ownNum = UserModelManager.getIns().getCurretPlayerInfo().spirit;
            tip = "灵魂不足";
            unit = "灵魂";
         }
         if(ownNum >= needNum)
         {
            tip = TipsManager.buy(needNum,unit,count,vo.name);
            viewer.againSure(0,tip,true).backFunction = (function():*
            {
               var callFun:Function;
               return callFun = function():void
               {
                  proxy.sendMessage(viewer.BM_BUY,backBuy,{"shopId":vo.id});
               };
            })();
         }
         else
         {
            viewer.alert(0,tip);
         }
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         var num:int;
         var str:String;
         var btnName:String = param1;
         super.buttonHandler(btnName);
         switch(btnName)
         {
            case "btn_recharge":
               PlatformManager.getIns().goTopUp();
               break;
            case "btn_refresh":
               num = viewer.ticketNum;
               str = Unify.tip(264,num);
               viewer.againSure(0,str).backFunction = function():void
               {
                  proxy.sendMessage(viewer.BM_REFRESH,backData);
               };
               break;
            case "btn_free":
               proxy.sendMessage(viewer.BM_REFRESH_FREE,backData);
         }
      }
      
      private function requestData() : void
      {
         proxy = new RequestProxy();
         proxy.sendMessage(viewer.BM_GETDATA,backData);
      }
      
      private function backData(param1:Object) : void
      {
         VipModelManager.getIns().setVipCount(param1);
         EveryDaySetting.getIns().initData(param1);
         facade.sendNotification("CMD_CONSUME_ITEM",param1);
         viewer.setData(param1);
         viewer.updateMoney();
      }
      
      private function backBuy(param1:Object) : void
      {
         backData(param1);
         facade.sendNotification("CMD_GIVE_ITEM",param1);
         facade.sendNotification("CMD_SHOW_ITEM",param1);
      }
      
      override public function onRemove() : void
      {
         proxy = null;
         viewer.newRemoveEventListener("event-click",onClick);
         super.onRemove();
      }
   }
}

