package modules.nationalDay
{
   import com.ywxgame.models.manager.SignInRewardManager;
   import models.proxys.RequestProxy;
   import models.vo.module.ItemVoManager;
   import models.vo.module.NationalDayRewardVo;
   import modules.BasicMediator;
   import modules.utils.ResigninView;
   import org.moon.event.MoonEvent;
   
   public class NationalDayMediator extends BasicMediator
   {
      
      private var viewer:NationalDayModule;
      
      private var proxy:RequestProxy;
      
      protected var resigninView:ResigninView;
      
      protected var param:Object;
      
      public function NationalDayMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         viewer = param2 as NationalDayModule;
         viewer.newAddEventListener("event-click",onClick);
         proxy = new RequestProxy();
         proxy.sendMessage("scene.activityHandler.getNationalDaySignInInfo",backData);
         resigninView = new ResigninView();
         resigninView.newAddEventListener("event-click",onResign);
         resigninView.hideShopBtn();
         resigninView.showTip(694);
      }
      
      protected function onResign(param1:Object) : void
      {
         var _loc2_:int = int(param1.data);
         param["type"] = _loc2_;
         proxy.sendMessage("scene.activityHandler.nationalDayReSignIn",backFunction,param);
      }
      
      protected function onClick(param1:MoonEvent) : void
      {
         var money:int;
         var e:MoonEvent = param1;
         var data:Object = e.data;
         var vo:NationalDayRewardVo = data.vo as NationalDayRewardVo;
         param = {"rewardId":data.rewardId};
         switch(data.type)
         {
            case 0:
               proxy.sendMessage("scene.activityHandler.nationalDaySignIn",backFunction,param);
               break;
            case 1:
               param["day"] = vo.id;
               viewer.addChild(resigninView);
               resigninView.setData(data.vo);
               break;
            case 2:
               money = int(data.ticket);
               param["type"] = 2;
               param["day"] = vo.id;
               viewer.againSure(0,ItemVoManager.getIns().getTipReplace(498,money)).backFunction = (function():*
               {
                  var back:Function;
                  return back = function():void
                  {
                     proxy.sendMessage("scene.activityHandler.nationalDayReSignIn",backFunction,param);
                  };
               })();
               break;
            case 3:
               proxy.sendMessage("scene.activityHandler.getNationDayAccumulativeReward",backFunction,e.data);
         }
      }
      
      protected function backFunction(param1:Object) : void
      {
         resigninView.removeFromParent();
         facade.sendNotification("CMD_GIVE_ITEM",param1);
         facade.sendNotification("CMD_SHOW_ITEM",param1);
         facade.sendNotification("CMD_CONSUME_ITEM",param1);
         this.backData(param1);
      }
      
      protected function backData(param1:Object) : void
      {
         SignInRewardManager.getIns().nationalDay = param1;
         viewer.setData(param1);
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         super.buttonHandler(param1);
      }
      
      override public function onRemove() : void
      {
         super.onRemove();
      }
   }
}

