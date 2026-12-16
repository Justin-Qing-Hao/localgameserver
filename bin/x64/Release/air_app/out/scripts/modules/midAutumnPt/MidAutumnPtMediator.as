package modules.midAutumnPt
{
   import modules.BasicMediator;
   import modules.midAutumn.view.MidShopMediator;
   import modules.midAutumnPt.model.MidAutPtProxy;
   import modules.midAutumnPt.view.MidPuzzleMediator;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class MidAutumnPtMediator extends BasicMediator
   {
      
      private var viewer:MidAutumnPtModule;
      
      private var proxy:MidAutPtProxy;
      
      public function MidAutumnPtMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         viewer = param2 as MidAutumnPtModule;
         viewer.newAddEventListener("change",onSendMessage);
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         facade.sendNotification("OPEN_MID_PUZZLE");
      }
      
      private function start() : void
      {
         proxy.start({"type":viewer.startType});
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         var _loc2_:int = 0;
         super.buttonHandler(param1);
         if(param1 == "btnStart")
         {
            if(Unify.checkBagItemCount("item common",1))
            {
               _loc2_ = viewer.startType;
               if(_loc2_ == 2)
               {
                  proxy.fastBuyItem({
                     "itemId":MidAutPtProxy.help.midAutumnPropId,
                     "backFun":start
                  });
               }
               else
               {
                  this.start();
               }
            }
         }
         else if(param1 == "btnShop")
         {
            facade.sendNotification("OPEN_MID_SHOP");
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
      
      override protected function initStartupCommand() : void
      {
         proxy = new MidAutPtProxy();
         facade.registerProxy(proxy);
         facade.registerMediator(new MidPuzzleMediator("MID_PUZZLE_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new MidShopMediator("MID_SHOP_MEDIATOR",viewComponent,moduleName));
      }
      
      override protected function createNameList() : void
      {
         super.createNameList();
         nameList.push("OPEN_MID_PUZZLE","CLOSE_SHOW_ITEM");
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
         switch(param1.getName())
         {
            case "OPEN_MID_PUZZLE":
            case "CLOSE_SHOW_ITEM":
               break;
            default:
               return;
         }
         viewer.update();
      }
      
      override public function onRemove() : void
      {
         facade.removeProxy("MidAutPtProxy");
         facade.removeMediator("MID_PUZZLE_MEDIATOR");
         facade.removeMediator("MID_SHOP_MEDIATOR");
      }
   }
}

