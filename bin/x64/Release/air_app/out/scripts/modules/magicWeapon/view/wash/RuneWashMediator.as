package modules.magicWeapon.view.wash
{
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.magicWeapon.model.MagicWeaponProxy;
   import modules.utils.Unify;
   import org.puremvc.as3.interfaces.INotification;
   
   public class RuneWashMediator extends EventMediator
   {
      
      protected var viewer:RuneWashView = new RuneWashView();
      
      private var proxy:MagicWeaponProxy;
      
      public function RuneWashMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = facade.retrieveProxy("MagicWeaponProxy") as MagicWeaponProxy;
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         sendMessage();
      }
      
      protected function get tabbarIndex() : int
      {
         return RuneWashView(viewer).tabbarIndex;
      }
      
      private function sendMessage() : void
      {
         var _loc2_:Object = null;
         var _loc1_:int = viewer.itemValue.money;
         if(tabbarIndex == 0)
         {
            if(!Unify.checkBagItemIsEnough(101026006,_loc1_))
            {
               proxy.alert(0,"道具不足");
               return;
            }
            send();
         }
         else if(tabbarIndex == 1)
         {
            _loc2_ = viewer.itemValue.itemWashData;
            _loc1_ = int(_loc2_.num);
            if(Unify.checkBagItemIsEnough(_loc2_.id,_loc2_.num))
            {
               send();
            }
            else
            {
               viewer.fastBuyItem({
                  "itemId":_loc2_.id,
                  "backFun":send,
                  "totalNum":_loc1_
               });
            }
         }
         else if(tabbarIndex == 2)
         {
            send();
         }
      }
      
      private function send() : void
      {
         facade.sendNotification("UPDATE_SURE_OLD_DATA",viewer.itemVo);
         proxy.washRune(viewer.param);
      }
      
      override public function listNotificationInterests() : Array
      {
         var _loc1_:Array = [];
         _loc1_.push("OPEN_WASH");
         _loc1_.push("UPDATE_NEW_RUNE");
         _loc1_.push("CALL_WASH_ITEMVO");
         _loc1_.push("UPDATE_MONEY");
         return _loc1_;
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
         var _loc2_:Object = param1.getBody();
         switch(param1.getName())
         {
            case "OPEN_WASH":
               if(_loc2_.type == 0)
               {
                  viewer.removeFromParent();
               }
               else
               {
                  container.addChild(viewer);
                  viewer.updateLight();
               }
               break;
            case "UPDATE_NEW_RUNE":
               viewer.updateNewItem(param1.getBody());
               facade.sendNotification("UPDATE_INLAY");
               break;
            case "CALL_WASH_ITEMVO":
               viewer.updateItemVo(param1.getBody());
               break;
            case "UPDATE_MONEY":
               if(viewer.parent)
               {
                  viewer.updateMoney();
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

