package modules.magicWeapon.view
{
   import com.ywxgame.models.manager.BagModelManager;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import modules.EventMediator;
   import modules.magicWeapon.model.MagicWeaponProxy;
   import org.puremvc.as3.interfaces.INotification;
   
   public class MagicTwoSureMediator extends EventMediator
   {
      
      private var viewer:MagicTwoSureView = new MagicTwoSureView();
      
      private var bagType:int;
      
      private var proxy:MagicWeaponProxy;
      
      public function MagicTwoSureMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = facade.retrieveProxy("MagicWeaponProxy") as MagicWeaponProxy;
      }
      
      override protected function renderComplete() : void
      {
         super.renderComplete();
         viewer.btnReset.addEventListener("click",onClick);
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         var param:Object;
         var itemId:int;
         var itemCount:int;
         var e:MouseEvent = param1;
         var send:* = function():void
         {
            if(itemCount != 0)
            {
               proxy.reset(param);
            }
            else
            {
               viewer.fastBuyItem({
                  "itemId":itemId,
                  "backFun":proxy.reset,
                  "params":[param]
               });
            }
         };
         if(viewer.hasBadNum == false)
         {
            if(viewer.isWashCz)
            {
               viewer.alert(945);
               return;
            }
         }
         param = proxy.param;
         itemId = int(param.itemId);
         itemCount = BagModelManager.getIns().getUseItemNumById(itemId);
         if(param.attr == 2 && viewer.isFiveMax)
         {
            proxy.againSure(1203).backFunction = send;
         }
         else
         {
            send();
         }
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         if(param1 == "btn_sure")
         {
            proxy.resetTwo({"confirm":1});
            viewer.alert(189);
         }
         else
         {
            proxy.resetTwo({"confirm":0});
            viewer.alert(190);
         }
         viewer.removeFromParent();
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_MAGIC_TWO_SURE_MEDIATOR","UPDATE_DATA","UPDATE_ITEMVO"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "UPDATE_DATA":
               viewer.setData(param1.getBody());
               break;
            case "OPEN_MAGIC_TWO_SURE_MEDIATOR":
               container.addChild(viewer);
               viewer.updateByObject(param1.getBody());
               viewer.setReset(proxy.param);
               break;
            case "UPDATE_ITEMVO":
               viewer.updateItemVo(param1.getBody());
         }
      }
      
      override public function onRemove() : void
      {
         if(viewer.btnReset)
         {
            viewer.btnReset.removeEventListener("click",onClick);
         }
         viewer.dispose();
         viewer = null;
         container = null;
      }
   }
}

