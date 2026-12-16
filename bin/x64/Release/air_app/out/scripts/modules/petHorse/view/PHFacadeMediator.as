package modules.petHorse.view
{
   import flash.display.Sprite;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class PHFacadeMediator extends PHAbagMediator
   {
      
      public function PHFacadeMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         viewer = new PHFacadeView();
         super(param1,viewer,param3);
         container = param2 as Sprite;
      }
      
      override protected function onSendMessage(param1:MoonEvent) : void
      {
         if(param1.dataType == "active")
         {
            proxy.facadeActive(param1.data);
         }
         else if(param1.dataType == "use")
         {
            proxy.facadeUse(param1.data);
         }
         else if(param1.dataType == "show")
         {
            proxy.facadeShow(param1.data);
         }
         else
         {
            proxy.switchover(param1.data);
         }
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         if(param1 == "btn_close")
         {
            viewer.removeFromParent();
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         super.listNotificationInterests();
         list.push("OPEN_PH_FACE_MEDIATOR");
         list.push("UPDATE_FACADE");
         return list;
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:Object = null;
         switch(param1.getName())
         {
            case "OPEN_PH_FACE_MEDIATOR":
               _loc2_ = param1.getBody();
               container.addChild(viewer);
               viewer.setData(_loc2_);
               break;
            case "UPDATE_FACADE":
            case "PET_UPDATE":
               if(viewer.parent)
               {
                  viewer.updateItem();
               }
         }
      }
      
      override public function onRemove() : void
      {
         viewer.dispose();
         viewer = null;
         container = null;
      }
   }
}

