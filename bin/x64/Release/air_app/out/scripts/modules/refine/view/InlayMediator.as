package modules.refine.view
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
      
      override protected function buttonHandler(param1:String) : void
      {
         if(param1 == "btn1")
         {
            facade.sendNotification("OPEN_EXTRACT_MEDIATOR",itemVo);
         }
         else if(param1 == "btn2")
         {
            facade.sendNotification("OPEN_INHERIT_MEDIATOR",itemVo);
         }
         else if(param1 == "btn_yjxx")
         {
            if(itemVo)
            {
               if(itemVo.inlayInfo.length > 0)
               {
                  viewer.addCover(0.5);
                  proxy.uninlayAll({"entityId":itemVo.entityId});
               }
            }
         }
      }
      
      private function onInlayMessage(param1:MoonEvent) : void
      {
         viewer.addCover(0.5);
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
         return ["CLOSE_VIEW","OPEN_INLAY_MEDIATOR"];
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
      
      public function setStone(param1:Object) : void
      {
         InlayView(viewer).setStone(param1);
      }
   }
}

