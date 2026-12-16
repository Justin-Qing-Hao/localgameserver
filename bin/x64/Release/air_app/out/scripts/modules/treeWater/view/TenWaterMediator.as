package modules.treeWater.view
{
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.treeWater.model.TreeWaterProxy;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class TenWaterMediator extends EventMediator
   {
      
      private var viewer:TenWaterModule = new TenWaterModule();
      
      private var proxy:TreeWaterProxy;
      
      public function TenWaterMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = facade.retrieveProxy("TreeWaterProxy") as TreeWaterProxy;
         viewer.newAddEventListener("event-click",onClick);
      }
      
      private function onClick(param1:MoonEvent) : void
      {
         proxy.gameStart({});
      }
      
      override public function onRegister() : void
      {
         viewer = viewComponent as TenWaterModule;
         super.onRegister();
         viewer.backFunction = backFunction;
      }
      
      private function backFunction(param1:int) : void
      {
         if(viewer.isPlayGame)
         {
            proxy.gameOver({"score":param1});
         }
         else
         {
            proxy.alert(0,"试玩结束");
         }
         viewer.removeFromParent();
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_TEN_WATER"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:String = param1.getName();
         if("OPEN_TEN_WATER" === _loc2_)
         {
            container.addChild(viewer);
            viewer.start();
         }
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         var _loc2_:String = param1;
         if("btn_close" === _loc2_)
         {
            viewer.removeFromParent();
         }
      }
      
      override public function onRemove() : void
      {
         viewer.removeFromParent(true);
         viewer = null;
         super.onRemove();
      }
   }
}

