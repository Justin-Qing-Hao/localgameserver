package modules.refineEquip.view
{
   import flash.display.Sprite;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;

   public class REWashMediator extends REAbcMediator
   {

      public function REWashMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         viewer = new REWashView();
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
            if(REWashView(viewer).isTotalMaxValue)
            {
               proxy.alert(1075);
               return;
            }
         }
         if(param1 == "btn_submit")
         {
            proxy.wash(itemVo);
            REWashView(viewer).removeCurrAttr();
         }
         else if(param1 == "btn_bl")
         {
            proxy.washConfirm(itemVo,0);
         }
         else if(param1 == "btn_th")
         {
            proxy.washConfirm(itemVo,1);
         }
         else if(param1 == "btnMoneyWash")
         {
            proxy.wash(itemVo,1,null,REWashView(viewer).hasMaxValue);
            REWashView(viewer).removeCurrAttr();
         }
      }

      override public function listNotificationInterests() : Array
      {
         return ["CLOSE_VIEW_2","OPEN_WASH_MEDIATOR","UPDATE_WASH_EQUIP"];
      }

      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
         switch(param1.getName())
         {
            case "OPEN_WASH_MEDIATOR":
               container.addChild(viewer);
               break;
            case "UPDATE_WASH_EQUIP":
               if(itemVo && itemVo.entityId == param1.getBody().entityId)
                  REWashView(viewer).updateItemVo(param1.getBody());
         }
      }

      public function setNewAttr(param1:Object) : void
      {
         REWashView(viewer).setNewAttr(param1);
      }
   }
}
