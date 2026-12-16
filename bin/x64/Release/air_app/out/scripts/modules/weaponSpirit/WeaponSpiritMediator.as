package modules.weaponSpirit
{
   import controllers.ClickRoleHead;
   import modules.BasicMediator;
   import modules.weaponSpirit.model.WSpiritProxy;
   import modules.weaponSpirit.view.WSpiritUpgradeMediator;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class WeaponSpiritMediator extends BasicMediator
   {
      
      private var viewer:WeaponSpiritModule;
      
      private var proxy:WSpiritProxy;
      
      public function WeaponSpiritMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         viewer = param2 as WeaponSpiritModule;
         viewer.newAddEventListener("event-click",onSendMessage);
         viewer.newAddEventListener("change role",onSendMessage);
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         if(param1.type == "event-click")
         {
            if(param1.data.type == "CMD_PUT_ON_ITEM")
            {
               proxy.equipPutOn({
                  "itemVo":param1.data.itemVo,
                  "index":ClickRoleHead.index
               });
            }
            else if(param1.data.type == "CMD_PUT_DOWN_ITEM")
            {
               proxy.equipPutDown({
                  "itemVo":param1.data.itemVo,
                  "index":ClickRoleHead.index
               });
            }
         }
         else if(param1.type == "change role")
         {
            proxy.setShow({
               "show":param1.data,
               "index":ClickRoleHead.index
            });
         }
      }
      
      override protected function initStartupCommand() : void
      {
         proxy = new WSpiritProxy();
         facade.registerProxy(proxy);
         facade.registerMediator(new WSpiritUpgradeMediator("WS_UPGRADE_MEDIATOR",viewComponent,moduleName));
      }
      
      override public function setInitData(param1:Object) : void
      {
         super.setInitData(param1);
         setTwoHead();
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         super.buttonHandler(param1);
         var _loc2_:int = ClickRoleHead.index;
         switch(param1)
         {
            case "btnActive":
               proxy.advance(viewer.param);
               break;
            case "btnUpgrade":
               facade.sendNotification("OPEN_WS_UPGRADE",viewer.currentItemVo);
         }
      }
      
      override protected function createNameList() : void
      {
         super.createNameList();
         nameList.push("UPDATE_WS");
         nameList.push("UPDATE_ITEM");
         nameList.push("UPDATE_ROLE_HEAD");
         nameList.push("UPDATE_ITEMVO");
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:String = null;
         super.handleNotification(param1);
         switch(param1.getName())
         {
            case "UPDATE_WS":
               viewer.updateCurrItem();
               break;
            case "UPDATE_ITEM":
               _loc2_ = param1.getType();
               if(_loc2_ == "CMD_PUT_DOWN_ITEM" || _loc2_ == "CMD_PUT_ON_ITEM")
               {
                  viewer.putOnDown();
               }
               break;
            case "UPDATE_ROLE_HEAD":
               viewer.initData();
               break;
            case "UPDATE_ITEMVO":
               viewer.updateItemVo(param1.getBody());
         }
      }
      
      override public function onRemove() : void
      {
         facade.removeProxy("WSpiritProxy");
         facade.removeMediator("WS_UPGRADE_MEDIATOR");
      }
   }
}

