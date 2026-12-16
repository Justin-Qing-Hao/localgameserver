package modules.refine.view
{
   import flash.display.Sprite;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class WashMediator extends AbcRefineMediator
   {
      
      public function WashMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         viewer = new WashView();
         super(param1,viewer,param3);
         container = param2 as Sprite;
         viewer.newAddEventListener("event-up",onClickWash);
      }
      
      private function onClickWash(param1:MoonEvent) : void
      {
         proxy.washOne(param1.data);
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         if(param1 == "btn_submit" || param1 == "btnMoneyWash")
         {
            if(WashView(viewer).isTotalMaxValue)
            {
               proxy.alert(1075);
               return;
            }
         }
         if(param1 == "btn_submit")
         {
            proxy.wash(itemVo);
            WashView(viewer).removeCurrAttr();
         }
         else if(param1 == "btn_bl")
         {
            proxy.washConfirm(itemVo,0);
            WashView(viewer).sure(0);
         }
         else if(param1 == "btn_th")
         {
            proxy.washConfirm(itemVo,1);
            WashView(viewer).sure(1);
         }
         else if(param1 == "btnMoneyWash")
         {
            proxy.wash(itemVo,1,null,WashView(viewer).hasMaxValue);
            WashView(viewer).removeCurrAttr();
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["CLOSE_VIEW","OPEN_WASH_MEDIATOR"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
         var _loc2_:String = param1.getName();
         if("OPEN_WASH_MEDIATOR" === _loc2_)
         {
            container.addChild(viewer);
         }
      }
      
      public function setNewAttr(param1:Object) : void
      {
         WashView(viewer).setNewAttr(param1);
      }
   }
}

