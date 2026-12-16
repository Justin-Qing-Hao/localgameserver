package modules.wing.view
{
   import com.ywxgame.models.manager.WingManager;
   import flash.display.Sprite;
   import models.vo.players.ItemVo;
   import models.vo.wing.WingFacadeVo;
   import modules.EventMediator;
   import modules.wing.model.WingProxy;
   import modules.wing.utils.WingConst;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class WingFacdeMediator extends EventMediator
   {
      
      private var viewer:WingFacdeView = new WingFacdeView();
      
      private var proxy:WingProxy;
      
      public function WingFacdeMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = facade.retrieveProxy("WingProxy") as WingProxy;
         viewer.newAddEventListener("event-click",onClick);
      }
      
      protected function onClick(param1:MoonEvent) : void
      {
         var _loc4_:int = int(param1.dataType.type);
         var _loc3_:ItemVo = WingManager.getIns().currWingItemVo;
         var _loc2_:WingFacadeVo = param1.data as WingFacadeVo;
         if(_loc4_ == -1)
         {
            facade.sendNotification(WingConst.CHANGE_WING_FACADE,_loc2_.id);
            return;
         }
         if(_loc3_ == null)
         {
            proxy.unActivite();
            return;
         }
         if(_loc4_ == 0)
         {
            proxy.facadeActive({
               "entityId":_loc3_.entityId,
               "facadeId":_loc2_.id
            });
         }
         else if(_loc4_ == 1)
         {
            proxy.facadeChange({
               "entityId":_loc3_.entityId,
               "facadeId":_loc2_.id
            });
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_WING_FACDE","CLOSE_VIEW","UPDATE_SELECT_WING","UPDATE_FACADE"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "CLOSE_VIEW":
               viewer.removeFromParent();
               break;
            case "OPEN_WING_FACDE":
               container.addChild(viewer);
               break;
            case "UPDATE_SELECT_WING":
               viewer.setData(param1.getBody());
               break;
            case "UPDATE_FACADE":
               viewer.update();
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

