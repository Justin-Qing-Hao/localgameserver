package modules.midAutumnMc
{
   import com.ywxgame.models.manager.EveryDaySetting;
   import flash.utils.setTimeout;
   import modules.BasicMediator;
   import modules.midAutumn.utils.MidConfigConst;
   import modules.midAutumn.view.MidRecordMediator;
   import modules.midAutumn.view.MidShopMediator;
   import modules.midAutumnMc.model.MidMcProxy;
   import modules.utils.Unify;
   import org.puremvc.as3.interfaces.INotification;
   
   public class MidAutumnMcMediator extends BasicMediator
   {
      
      private var viewer:MidAutumnMcModule;
      
      private var proxy:MidMcProxy;
      
      public function MidAutumnMcMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         viewer = param2 as MidAutumnMcModule;
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         var freeNum:int;
         var btnName:String = param1;
         super.buttonHandler(btnName);
         if(btnName == "btnStart")
         {
            freeNum = MidConfigConst.midAutumnDayNum - EveryDaySetting.getIns().boCakeCnt;
            if(viewer.data.type == 2)
            {
               if(Unify.checkTicket(MidConfigConst.midAutumnTicket))
               {
                  viewer.againSure(0,"确定花费" + MidConfigConst.midAutumnTicket + "点券制作一次?").backFunction = (function():*
                  {
                     var backFun:Function;
                     return backFun = function():void
                     {
                        start();
                     };
                  })();
               }
            }
            else
            {
               if(viewer.data.type == 1 && viewer.hasItem == false)
               {
                  viewer.alert(0,"面粉数量不足");
                  return;
               }
               this.start();
            }
         }
         else if(btnName == "btn_zqsd")
         {
            facade.sendNotification("OPEN_MID_SHOP");
         }
         else if(btnName == "btn_hdjl")
         {
            facade.sendNotification("OPEN_MID_RECORD");
         }
      }
      
      override public function setInitData(param1:Object) : void
      {
         if(param1.localData == "shop")
         {
            facade.sendNotification("OPEN_MID_SHOP");
         }
      }
      
      private function start() : void
      {
         if(Unify.hasCdTime("MidAutumnMcModule",2,"请勿点击太快"))
         {
            return;
         }
         viewer.addCover(3);
         viewer.playMusic();
         setTimeout((function():*
         {
            var delay:Function;
            return delay = function():void
            {
               proxy.boCake(viewer.data);
            };
         })(),1000);
      }
      
      override protected function initStartupCommand() : void
      {
         proxy = new MidMcProxy("MidMcProxy");
         facade.registerProxy(proxy);
         facade.registerMediator(new MidShopMediator("MID_SHOP_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new MidRecordMediator("MID_RECORD_MEDIATOR",viewComponent,moduleName));
      }
      
      override protected function createNameList() : void
      {
         super.createNameList();
         nameList.push("BOBING_STOP");
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
         var _loc2_:String = param1.getName();
         if("BOBING_STOP" === _loc2_)
         {
            viewer.removeCover();
            viewer.update();
         }
      }
      
      override public function onRemove() : void
      {
         facade.removeProxy("MidMcProxy");
         facade.removeMediator("MID_SHOP_MEDIATOR");
         facade.removeMediator("MID_RECORD_MEDIATOR");
         super.onRemove();
      }
   }
}

