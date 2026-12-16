package modules.petEquip.view
{
   import com.ywxgame.face.IItemVo;
   import models.vo.players.ItemVo;
   import modules.EventMediator;
   import modules.petEquip.model.PetEquipProxy;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class AbcRefineMediator extends EventMediator implements IItemVo
   {
      
      protected var viewer:AbcRefineView;
      
      protected var proxy:PetEquipProxy;
      
      public function AbcRefineMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,param2,param3);
         viewer.newAddEventListener("event-click",onSendMessage);
         proxy = facade.retrieveProxy("PetEquipProxy") as PetEquipProxy;
         trace(proxy);
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
      }
      
      public function get itemVo() : ItemVo
      {
         return viewer.itemVo;
      }
      
      public function set itemVo(param1:ItemVo) : void
      {
         if(viewer.parent)
         {
            viewer.itemVo = param1;
         }
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "CLOSE_PET_REFINE_VIEW":
               viewer.removeFromParent();
               break;
            case "UPDATE_ITEM_DATA":
               itemVo = ItemVo(param1.getBody());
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

