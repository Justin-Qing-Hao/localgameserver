package modules.midAutumn
{
   import models.managers.PlatformManager;
   import models.vo.module.ItemVoManager;
   import models.vo.module.MidAutumnPointsVo;
   import modules.BasicMediator;
   import modules.midAutumn.model.MidAutumnProxy;
   import modules.midAutumn.utils.MidConfigConst;
   import modules.midAutumn.view.MidControlMediator;
   import modules.midAutumn.view.MidRecordMediator;
   import modules.midAutumn.view.MidRuleMediator;
   import modules.midAutumn.view.MidShopMediator;
   import modules.utils.Unify;
   import org.puremvc.as3.interfaces.INotification;
   
   public class MidAutumnMediator extends BasicMediator
   {
      
      private var viewer:MidAutumnModule;
      
      private var proxy:MidAutumnProxy;
      
      public function MidAutumnMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         viewer = param2 as MidAutumnModule;
      }
      
      override protected function initStartupCommand() : void
      {
         proxy = new MidAutumnProxy();
         facade.registerProxy(proxy);
         facade.registerMediator(new MidRuleMediator("MID_CONTROL_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new MidControlMediator("MID_RULE_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new MidRecordMediator("MID_RECORD_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new MidShopMediator("MID_SHOP_MEDIATOR",viewComponent,moduleName));
         facade.sendNotification("OPEN_MID_CONTROL");
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         var btnName:String = param1;
         super.buttonHandler(btnName);
         switch(btnName)
         {
            case "btn_zqsd":
               facade.sendNotification("OPEN_MID_SHOP");
               break;
            case "btn_hdgz":
               facade.sendNotification("OPEN_MID_RULE");
               break;
            case "btn_hdjl":
               facade.sendNotification("OPEN_MID_RECORD");
               break;
            case "btn_start":
               if(viewer.data.type == 2)
               {
                  if(Unify.checkTicket(MidConfigConst.midAutumnTicket))
                  {
                     viewer.againSure(0,"确定花费" + MidConfigConst.midAutumnTicket + "点券博饼一次?").backFunction = (function():*
                     {
                        var backFun:Function;
                        return backFun = function():void
                        {
                           proxy.boCake(viewer.data);
                           viewer.addCover();
                        };
                     })();
                  }
               }
               else
               {
                  proxy.boCake(viewer.data);
                  viewer.addCover();
               }
               break;
            case "btn_shop":
               facade.sendNotification("CMD_CREATE_MODULE",null,"mall");
               break;
            case "btn_recharge":
               PlatformManager.getIns().goTopUp();
         }
      }
      
      override public function setInitData(param1:Object) : void
      {
         super.setInitData(param1);
         if(param1.localData == "shop")
         {
            facade.sendNotification("OPEN_MID_SHOP");
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["BOBING_STOP","PLAY_MUSIC","NF_CODE_ERROR","UPDATE_MONEY","UPDATE_ITEM","CLOSE_MODULE"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:MidAutumnPointsVo = null;
         super.handleNotification(param1);
         switch(param1.getName())
         {
            case "BOBING_STOP":
               viewer.removeCover();
               viewer.update();
               _loc2_ = ItemVoManager.getIns().getConfigVoById(MidConfigConst.bcid,"MidAutumnPoints") as MidAutumnPointsVo;
               viewer.alert(0,_loc2_.describe);
               break;
            case "PLAY_MUSIC":
               viewer.playMusic();
               break;
            case "NF_CODE_ERROR":
               viewer.removeCover();
               break;
            case "UPDATE_MONEY":
            case "UPDATE_ITEM":
               viewer.update();
         }
      }
      
      override public function onRemove() : void
      {
         facade.sendNotification("UPDATE_LIGHT_EFFECT");
         facade.removeProxy("MidAutumnProxy");
         facade.removeMediator("MID_CONTROL_MEDIATOR");
         facade.removeMediator("MID_RULE_MEDIATOR");
         facade.removeMediator("MID_RECORD_MEDIATOR");
         facade.removeMediator("MID_SHOP_MEDIATOR");
      }
   }
}

