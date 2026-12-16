package modules.wing.view
{
   import com.ywxgame.models.manager.BagModelManager;
   import com.ywxgame.models.manager.WingManager;
   import flash.display.Sprite;
   import models.configs.CommonConfig;
   import models.vo.module.ItemVoManager;
   import models.vo.players.BagVO;
   import models.vo.players.ItemVo;
   import models.vo.wing.FeatherVo;
   import modules.EventMediator;
   import modules.wing.model.WingProxy;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class WingFeatherMediator extends EventMediator
   {
      
      private var viewer:WingFeatherView = new WingFeatherView();
      
      private var proxy:WingProxy;
      
      public function WingFeatherMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = facade.retrieveProxy("WingProxy") as WingProxy;
         viewer.newAddEventListener("event-click",onClick);
         viewer.newAddEventListener("BAG_EXTEND",onBagExtend);
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         var _loc5_:Array = CommonConfig.featherResolve.split(";");
         var _loc4_:int = int(_loc5_[0]);
         var _loc3_:int = int(_loc5_[1]);
         var _loc2_:BagVO = BagModelManager.getIns().feathers;
         facade.sendNotification("CMD_SELL_MORE_ITEM",{
            "bagVo":_loc2_,
            "tipId":591,
            "start":1,
            "total":_loc3_,
            "type":"feather"
         });
      }
      
      protected function onClick(param1:MoonEvent) : void
      {
         var wingItemVo:ItemVo;
         var itemVo:ItemVo;
         var pos:int;
         var param:Object;
         var featherVo:FeatherVo;
         var str:String;
         var e:MoonEvent = param1;
         var data:Object = e.data;
         if(data.type == 1)
         {
            wingItemVo = WingManager.getIns().currWingItemVo;
            if(wingItemVo == null)
            {
               proxy.unActivite();
               return;
            }
            itemVo = data.itemVo;
            pos = WingManager.getIns().getInlayEmptyPos(wingItemVo);
            if(pos >= 0)
            {
               param = {
                  "entityId":wingItemVo.entityId,
                  "featherEntityId":itemVo.entityId,
                  "i":pos
               };
               proxy.featherInlay(param);
            }
            else
            {
               viewer.alert(0,"羽毛镶嵌已满");
            }
         }
         else if(data.type == 6)
         {
            featherVo = ItemVoManager.getIns().getConfigVoById(data.itemVo.id,"Feather") as FeatherVo;
            str = ItemVoManager.getIns().getTipIdAndReplaces(321,"num",[featherVo.name,String(featherVo.resolveNum)]);
            viewer.againSure(0,str).backFunction = (function():*
            {
               var back:Function;
               return back = function():void
               {
                  proxy.featherDiscard({"entityId":data.itemVo.entityId});
               };
            })();
         }
      }
      
      protected function onBagExtend(param1:MoonEvent) : void
      {
         proxy.bagExtend(param1.data);
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_WING_FEATHER","CLOSE_VIEW","UPDATE_DISCARD","UPDATE_INLAY","CLOSE_WASH","UPDATE_ITEM","UPDATE_DISCARD_MORE"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "CLOSE_VIEW":
               viewer.removeFromParent();
               break;
            case "OPEN_WING_FEATHER":
               container.addChild(viewer);
               break;
            case "UPDATE_DISCARD":
            case "UPDATE_INLAY":
               viewer.update();
               break;
            case "CLOSE_WASH":
               viewer.updateMoney();
               break;
            case "UPDATE_ITEM":
               if(viewer.parent)
               {
                  viewer.updateItem();
                  viewer.updateMore();
               }
               break;
            case "UPDATE_DISCARD_MORE":
               viewer.updateMore();
         }
      }
      
      override public function onRemove() : void
      {
         viewer.newRemoveEventListener("event-click",onClick);
         viewer.newRemoveEventListener("BAG_EXTEND",onBagExtend);
         viewer.dispose();
         viewer = null;
         container = null;
      }
   }
}

