package modules.double11Dog.view
{
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.double11Dog.model.D11DProxy;
   import modules.double11Dog.view.item.D11DCodeView;
   import modules.double11Dog.view.item.D11DListView;
   import modules.double11Dog.view.item.D11DLoopView;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class D11DPoolsMediator extends EventMediator
   {
      
      private var viewer:D11DPoolsView = new D11DPoolsView();
      
      private var proxy:D11DProxy;
      
      private var isGetRewardTime:Boolean;
      
      private var codeView:D11DCodeView;
      
      private var listView:D11DListView;
      
      private var loopView:D11DLoopView;
      
      public function D11DPoolsMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = facade.retrieveProxy("D11DProxy") as D11DProxy;
         codeView = new D11DCodeView(param3);
         listView = new D11DListView(param3);
         loopView = new D11DLoopView(param3);
         viewer.addChild(loopView);
         viewer.newAddEventListener("event-click",onClick);
         codeView.newAddEventListener("change",onChange);
         listView.newAddEventListener("event-click",onCheck);
         loopView.newAddEventListener("over",onOver);
      }
      
      protected function onOver(param1:MoonEvent) : void
      {
         proxy.lotteryOver(loopView.data);
         viewer.removeCover();
      }
      
      protected function onCheck(param1:MoonEvent) : void
      {
         proxy.checkCDKey(param1.data);
      }
      
      protected function onChange(param1:MoonEvent) : void
      {
         proxy.keyToDog(param1.data);
      }
      
      protected function onClick(param1:MoonEvent) : void
      {
         if(param1.data.type == 0)
         {
            proxy.active(param1.data);
         }
         else
         {
            proxy.dogToKey(param1.data);
         }
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         switch(param1)
         {
            case "btn_getMoney":
               proxy.getMoney({});
               break;
            case "btn_getDog":
               proxy.lottery({});
               viewer.addCover();
               break;
            case "btn_useCode":
               viewer.addChild(codeView);
               codeView.setCode();
               break;
            case "btn_myCode":
               if(D11DProxy.doubleDogVo.codeLog.length > 0)
               {
                  viewer.addChild(listView);
                  listView.update();
               }
               else
               {
                  viewer.alert(0,"暂无兑换码");
               }
               break;
            case "btn_web":
               Unify.openWebByUrl(D11DProxy.commonVo.url);
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_MID_CONTROL","CLOSE_VIEW","UPDATE_MONEY","OPEN_CODE","START_LOTTERY"];
      }
      
      override protected function renderComplete() : void
      {
         super.renderComplete();
         viewer.setRewardTime(isGetRewardTime);
         loopView.visible = !isGetRewardTime;
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "CLOSE_VIEW":
               viewer.removeFromParent();
               break;
            case "OPEN_MID_CONTROL":
               this.isGetRewardTime = param1.getBody();
               container.addChild(viewer);
               break;
            case "UPDATE_MONEY":
               viewer.update();
               break;
            case "OPEN_CODE":
               viewer.update();
               viewer.addChild(codeView);
               codeView.setCode(String(param1.getBody()));
               break;
            case "START_LOTTERY":
               loopView.data = param1.getBody();
               loopView.start();
         }
      }
      
      override public function onRemove() : void
      {
         codeView.removeFromParent(true);
         listView.removeFromParent(true);
         loopView.removeFromParent(true);
         codeView = null;
         listView = null;
         loopView = null;
         viewer.dispose();
         viewer = null;
         container = null;
      }
   }
}

