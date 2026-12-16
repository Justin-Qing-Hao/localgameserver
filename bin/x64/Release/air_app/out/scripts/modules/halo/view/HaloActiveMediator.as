package modules.halo.view
{
   import controllers.ClickRoleHead;
   import flash.display.Sprite;
   import models.EquipmentParam;
   import modules.EventMediator;
   import modules.halo.model.HaloProxy;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class HaloActiveMediator extends EventMediator
   {
      
      private var viewer:HaloActiveView = new HaloActiveView();
      
      private var proxy:HaloProxy;
      
      public function HaloActiveMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = facade.retrieveProxy("HaloProxy") as HaloProxy;
         viewer.newAddEventListener("event-click",onClick);
         viewer.newAddEventListener("change role",onClick);
         viewer.newAddEventListener("change",onChange);
      }
      
      protected function onClick(param1:MoonEvent) : void
      {
         if(param1.type == "event-click")
         {
            proxy.active(param1.data);
         }
         else
         {
            proxy.setHaloShow({
               "show":param1.data,
               "index":ClickRoleHead.index
            });
         }
      }
      
      protected function onChange(param1:MoonEvent) : void
      {
         if(param1.data.name == "btn_up_down")
         {
            proxy.upDown(param1.data);
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_ACTIVE","CLOSE_VIEW","UPDATE_HALO","UPDATE_ATTR","UPDATE_UP_DOWN","UPDATE_ROLE_HEAD","CMD_CHANGE_EQUIP"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "CLOSE_VIEW":
               viewer.removeFromParent();
               break;
            case "OPEN_ACTIVE":
               container.addChild(viewer);
               break;
            case "UPDATE_HALO":
               viewer.updateData(param1.getBody());
               viewer.updateRole();
               break;
            case "UPDATE_ATTR":
               viewer.update(1);
               break;
            case "UPDATE_UP_DOWN":
               viewer.upDown();
               break;
            case "UPDATE_ROLE_HEAD":
               viewer.updateRole();
               break;
            case "CMD_CHANGE_EQUIP":
               viewer.updateEquipment(param1.getBody() as EquipmentParam);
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

