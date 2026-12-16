package modules.magicWeapon.view
{
   import flash.display.Sprite;
   import models.configs.CommonConfig;
   import modules.EventMediator;
   import modules.magicWeapon.model.MagicWeaponProxy;
   import org.puremvc.as3.interfaces.INotification;
   
   public class MagicResetSelectMediator extends EventMediator
   {
      
      private var viewer:MagicResetSelectView = new MagicResetSelectView();
      
      private var bagType:int;
      
      public function MagicResetSelectMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         var _loc3_:MagicWeaponProxy = facade.retrieveProxy("MagicWeaponProxy") as MagicWeaponProxy;
         var _loc2_:Object = {"entityId":viewer.getItemVo().entityId};
         if(param1 == "btn1")
         {
            _loc2_.attr = 3;
            _loc2_.type = 0;
            if(!viewer.has1)
            {
               viewer.fastBuyItem({
                  "itemId":CommonConfig.amuletReset,
                  "backFun":_loc3_.reset,
                  "params":[_loc2_]
               });
               return;
            }
            _loc3_.reset(_loc2_);
         }
         else if(param1 == "btn2")
         {
            if(!viewer.has2)
            {
               viewer.alert(0,"道具不足");
               return;
            }
            _loc3_.newReset({"entityId":viewer.getItemVo().entityId});
         }
         viewer.removeFromParent();
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_MAGIC_RESET_SELECT_MEDIATOR","UPDATE_ITEMVO","UPDATE_DATA","CMD_UPDATE_ITEM","FAST_BUY_COMPLETE"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "UPDATE_DATA":
               viewer.setData(param1.getBody());
               break;
            case "OPEN_MAGIC_RESET_SELECT_MEDIATOR":
               container.addChild(viewer);
               viewer.updatePropNum();
               break;
            case "CMD_UPDATE_ITEM":
               if(viewer.parent)
               {
                  viewer.alert(188);
               }
               break;
            case "UPDATE_ITEMVO":
               viewer.updateItemVo(param1.getBody());
               break;
            case "FAST_BUY_COMPLETE":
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

