package modules.petEquip.view
{
   import flash.display.Sprite;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class InlayMediator extends AbcRefineMediator
   {
      
      public function InlayMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         viewer = new InlayView();
         super(param1,viewer,param3);
         container = param2 as Sprite;
         viewer.newAddEventListener("change",onInlayMessage);
      }
      
      private function onInlayMessage(param1:MoonEvent) : void
      {
         if(param1.dataType == 0)
         {
            proxy.uninlay(param1.data);
         }
         else if(param1.dataType == 1)
         {
            proxy.inlay(param1.data);
         }
         else if(param1.dataType == 2)
         {
            proxy.upgradeGemHole(param1.data);
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["CLOSE_PET_REFINE_VIEW","UPDATE_ITEM_DATA","OPEN_INLAY_MEDIATOR"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
         var _loc2_:String = param1.getName();
         if("OPEN_INLAY_MEDIATOR" === _loc2_)
         {
            container.addChild(viewer);
         }
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         if(param1 == "btnZL")
         {
            proxy.inject({"entityId":viewer.itemVo.entityId});
         }
         else if(param1 == "btn_yjxx")
         {
            itemVo && proxy.uninlayAll({"entityId":itemVo.entityId});
         }
      }
   }
}

