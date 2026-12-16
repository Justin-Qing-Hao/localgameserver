package modules.formations.view
{
   import com.ywxgame.models.manager.BagModelManager;
   import flash.display.Sprite;
   import models.configs.CommonConfig;
   import models.vo.players.BagVO;
   import modules.EventMediator;
   import modules.formations.model.ForProxy;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class ForBagMediator extends EventMediator
   {
      
      protected var viewer:ForBagView;
      
      protected var proxy:ForProxy;
      
      public function ForBagMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         this.createViewer();
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = facade.retrieveProxy("DTZFProxy") as ForProxy;
         viewer.newAddEventListener("BAG_EXTEND",onBagExtend);
         viewer.newAddEventListener("event-click",onClick);
      }
      
      protected function createViewer() : void
      {
         viewer = new ForBagView();
      }
      
      protected function onClick(param1:MoonEvent) : void
      {
         var _loc5_:Array = null;
         var _loc4_:int = 0;
         var _loc3_:int = 0;
         var _loc2_:BagVO = null;
         if(param1.data.type == "1")
         {
            proxy.equip(param1.data);
         }
         else if(param1.data.type == "2")
         {
            proxy.unequip(param1.data);
         }
         else if(param1.data.type == "3")
         {
            _loc5_ = CommonConfig.formationFlagResolve.split(";");
            _loc4_ = int(_loc5_[0]);
            _loc3_ = int(_loc5_[1]);
            _loc2_ = BagModelManager.getIns().formationFlags;
            facade.sendNotification("CMD_SELL_MORE_ITEM",{
               "bagVo":_loc2_,
               "tipId":744,
               "start":_loc4_,
               "total":_loc3_,
               "type":"formationFlag"
            });
         }
         else if(param1.data.type == "6")
         {
            proxy.discard(param1.data);
         }
      }
      
      protected function onBagExtend(param1:MoonEvent) : void
      {
         proxy.bagExtend(param1.data);
      }
      
      protected function get nameList() : Array
      {
         return ["UPDATE_ITEM","SELECT_ITEM","UPDATE_FLAG","CLOSE_VIEW"];
      }
      
      override public function listNotificationInterests() : Array
      {
         var _loc1_:Array = nameList;
         _loc1_.push("OPEN_BAG");
         return _loc1_;
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "OPEN_BAG":
               container.addChild(viewer);
               viewer.updateMoney();
               break;
            case "CLOSE_VIEW":
               viewer.removeFromParent();
               break;
            case "UPDATE_ITEM":
               viewer.updateBag();
               break;
            case "SELECT_ITEM":
               viewer.update(param1.getBody());
               break;
            case "UPDATE_FLAG":
               viewer.updateFlag();
         }
      }
      
      override public function onRemove() : void
      {
         viewer.newRemoveEventListener("BAG_EXTEND",onBagExtend);
         viewer.newRemoveEventListener("event-click",onClick);
         viewer.dispose();
         viewer = null;
         container = null;
      }
   }
}

