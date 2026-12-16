package modules.backpack.view
{
   import com.ywxgame.models.manager.BagModelManager;
   import controllers.ClickRoleHead;
   import flash.display.Sprite;
   import models.GameData;
   import models.vo.players.ItemVo;
   import modules.EventMediator;
   import modules.backpack.model.BackpackProxy;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class BodyMediator extends EventMediator
   {
      
      private var viewer:BodyView = new BodyView();
      
      private var bagType:int;
      
      private var proxy:BackpackProxy;
      
      public function BodyMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         container.addChild(viewer);
         viewer.newAddEventListener("event-click",onSendMessage);
         viewer.newAddEventListener("change",onSendMessage);
         viewer.newAddEventListener("change role",onSendMessage);
         viewer.newAddEventListener("event-up",onSendMessage);
         viewer.newAddEventListener("weaponSpirit",onSendMessage);
         proxy = facade.retrieveProxy("BackpackProxy") as BackpackProxy;
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         var _loc4_:ItemVo = null;
         var _loc3_:Object = null;
         var _loc2_:int = 0;
         if(param1.type == "event-click")
         {
            _loc4_ = param1.data.itemVo;
            _loc3_ = {};
            _loc3_["delayTime"] = 500;
            if(_loc4_.part == "amulet")
            {
               facade.sendNotification("CLOSE_MODULE");
               facade.sendNotification("CMD_CREATE_MODULE",_loc3_,"magicWeapon");
            }
            else if(_loc4_.part == "wing")
            {
               facade.sendNotification("CLOSE_MODULE");
               facade.sendNotification("CMD_CREATE_MODULE",_loc3_,"wing");
            }
            else if(_loc4_.part == "fairy")
            {
               facade.sendNotification("CLOSE_MODULE");
               facade.sendNotification("CMD_CREATE_MODULE",_loc3_,"fairy");
            }
            else
            {
               if(_loc4_.type == "equipment")
               {
                  if(!BagModelManager.getIns().currIsEquipBag)
                  {
                     viewer.alert(578,"请切换到装备背包在脱装备");
                     return;
                  }
               }
               if(_loc4_.type == "fashion")
               {
                  if(!BagModelManager.getIns().currIsFashionBag)
                  {
                     viewer.alert(579,"请切换到时装背包在脱时装");
                     return;
                  }
               }
               facade.sendNotification("CMD_PUT_DOWN_ITEM",{
                  "itemVo":_loc4_,
                  "index":ClickRoleHead.index
               },"backpack");
            }
         }
         else if(param1.type == "change")
         {
            proxy.setFashionShow({
               "show":param1.data,
               "index":ClickRoleHead.index
            });
         }
         else if(param1.type == "change role")
         {
            if(GameData.isDevelopLocal)
            {
               facade.sendNotification("CMD_SAVE_BITMAP",null,"mySelf");
            }
         }
         else if(param1.type == "event-up")
         {
            proxy.openModule("fashion",param1.data,true);
         }
         else if(param1.type == "weaponSpirit")
         {
            if(GameData.playerIsInTown)
            {
               _loc2_ = ClickRoleHead.index;
               facade.sendNotification("CLOSE_MODULE");
               facade.sendNotification("CMD_CREATE_MODULE",_loc2_,"weaponSpirit");
            }
            else
            {
               proxy.alert(1225);
            }
         }
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         if(param1 == "btn_title")
         {
            facade.sendNotification("CLOSE_MODULE");
            facade.sendNotification("CMD_CREATE_MODULE",null,"title");
         }
         else if(param1 == "btn_yg")
         {
            facade.sendNotification("CLOSE_MODULE");
            facade.sendNotification("CMD_CREATE_MODULE",null,"wardRobe");
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["UPDATE_ITEM","UPDATE_ROLE_HEAD","CMD_CHANGE_EQUIP","BAG_CHANGE_TAB"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "UPDATE_ITEM":
               if(viewer.parent)
               {
                  viewer.updateItem();
                  playEffect(param1.getBody());
               }
               break;
            case "UPDATE_ROLE_HEAD":
               viewer.updateRole();
               facade.sendNotification("BAG_UPDATE_EQU");
               break;
            case "CMD_CHANGE_EQUIP":
               viewer.updateEquipment(param1.getBody());
               break;
            case "BAG_CHANGE_TAB":
               viewer.checkFashion(int(param1.getBody()));
         }
      }
      
      private function playEffect(param1:Object) : void
      {
         if(param1 && param1.hasOwnProperty("part"))
         {
            proxy.playEffect("backpack",param1.part);
         }
      }
      
      override public function onRemove() : void
      {
         viewer.newRemoveEventListener("event-click",onSendMessage);
         viewer.newRemoveEventListener("change",onSendMessage);
         viewer.newRemoveEventListener("change role",onSendMessage);
         viewer.removeFromParent(true);
         viewer = null;
         container = null;
      }
   }
}

