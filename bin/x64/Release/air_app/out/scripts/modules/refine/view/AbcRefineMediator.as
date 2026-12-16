package modules.refine.view
{
   import com.ywxgame.face.IItemVo;
   import models.vo.players.ItemVo;
   import modules.EventMediator;
   import modules.refine.model.RefineProxy;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class AbcRefineMediator extends EventMediator implements IItemVo
   {
      
      protected var viewer:AbcRefineView;
      
      protected var proxy:RefineProxy;
      
      public function AbcRefineMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,param2,param3);
         viewer.newAddEventListener("event-click",onSendMessage);
         proxy = facade.retrieveProxy("RefineProxy") as RefineProxy;
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         itemToBag(param1.data);
      }
      
      private function itemToBag(param1:Object) : void
      {
         facade.sendNotification("CMD_ITEM_TRANSPOND",param1,"ITEM_TO_BAG");
         itemVo = null;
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
         var _loc2_:String = param1.getName();
         if("CLOSE_VIEW" === _loc2_)
         {
            if(itemVo)
            {
               itemToBag(itemVo);
            }
            viewer.removeFromParent();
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

