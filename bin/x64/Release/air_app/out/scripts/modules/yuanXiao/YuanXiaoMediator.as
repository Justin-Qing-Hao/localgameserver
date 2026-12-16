package modules.yuanXiao
{
   import models.managers.PlatformManager;
   import models.vo.module.ItemVoManager;
   import modules.BasicMediator;
   import modules.utils.Unify;
   import modules.yuanXiao.controller.ShowResultCmd;
   import modules.yuanXiao.model.YuanXiaoProxy;
   import modules.yuanXiao.view.YuanAnswerMediator;
   import org.moon.WarnBar;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class YuanXiaoMediator extends BasicMediator
   {
      
      private var viewer:YuanXiaoModule;
      
      private var proxy:YuanXiaoProxy;
      
      private var isTick:Boolean;
      
      public function YuanXiaoMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         viewer = param2 as YuanXiaoModule;
         viewer.newAddEventListener("complete",onGetReward);
      }
      
      private function onGetReward(param1:MoonEvent) : void
      {
         proxy.getReward({});
      }
      
      private function question(param1:* = null) : void
      {
         proxy.getQuestion(viewer.getSelect());
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         if(param1 == "btn_close")
         {
            removeMySelf();
         }
         else if(param1 == "btn_shop")
         {
            facade.sendNotification("CMD_CREATE_MODULE",12,"shop");
         }
         else if(param1 == "btn_recharge")
         {
            PlatformManager.getIns().goTopUp();
         }
         else if(viewer.isUseTicket == false)
         {
            question();
         }
         else if(isTick == false)
         {
            answerTicket();
         }
         else
         {
            question();
         }
      }
      
      private function answerTicket() : void
      {
         var _loc1_:String = null;
         var _loc3_:WarnBar = null;
         var _loc2_:int = viewer.yxVo.yuanxiaoPointTicket;
         if(Unify.checkTicket(_loc2_))
         {
            _loc1_ = ItemVoManager.getIns().getTipIdAndReplace(334,"num",_loc2_);
            _loc3_ = viewer.againSure(0,_loc1_,false,false,true);
            _loc3_.newAddEventListener("sure",onSure);
         }
      }
      
      private function onSure(param1:MoonEvent) : void
      {
         var _loc2_:WarnBar = param1.currentTarget as WarnBar;
         isTick = _loc2_.isTick;
         question();
      }
      
      override protected function initStartupCommand() : void
      {
         proxy = new YuanXiaoProxy();
         facade.registerProxy(proxy);
         facade.registerMediator(new YuanAnswerMediator("YUAN_ANSWER_MEDIATOR",viewComponent,moduleName));
         facade.registerCommand("SHOW_RESULT",ShowResultCmd);
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["UPDATE","UPDATE_SHOP"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "UPDATE":
            case "UPDATE_SHOP":
               break;
            default:
               return;
         }
         viewer.update();
      }
      
      override public function onRemove() : void
      {
         facade.removeProxy("YuanXiaoProxy");
         facade.removeMediator("YUAN_ANSWER_MEDIATOR");
         facade.removeCommand("SHOW_RESULT");
         super.onRemove();
      }
   }
}

