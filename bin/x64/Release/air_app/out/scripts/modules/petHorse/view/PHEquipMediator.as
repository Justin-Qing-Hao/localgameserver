package modules.petHorse.view
{
   import com.ywxgame.models.manager.BagModelManager;
   import flash.display.Sprite;
   import flash.utils.setTimeout;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class PHEquipMediator extends PHAbagMediator
   {
      
      public function PHEquipMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         viewer = new PHEquipView();
         super(param1,viewer,param3);
         container = param2 as Sprite;
      }
      
      override protected function onSendMessage(param1:MoonEvent) : void
      {
         if(param1.dataType == "up")
         {
            proxy.equipPuton(param1.data);
         }
         else if(param1.dataType == "down")
         {
            proxy.equipPutdown(param1.data);
            viewer.addCover(1);
         }
         else if(param1.dataType == "upgrade")
         {
            proxy.openRefine(param1.data);
         }
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         if(param1 == "btnUnEquip")
         {
            this.allUnEquip();
         }
      }
      
      public function allUnEquip() : void
      {
         var _loc1_:Object = null;
         if(BagModelManager.getIns().equips.hasEmptyNum == 0)
         {
            viewer.alert(0,"装备背包已满");
            return;
         }
         var _loc2_:Array = PHEquipView(viewer).equipments;
         if(_loc2_.length > 0)
         {
            _loc1_ = {"petEntityId":viewer.getParam().entityId};
            _loc1_["itemVo"] = _loc2_[0];
            proxy.equipPutdown(_loc1_);
            setTimeout(this.allUnEquip,500);
            viewer.addCover(1);
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         super.listNotificationInterests();
         list.push("OPEN_PH_EQUIP_MEDIATOR");
         list.push("FROM_PET_REFINE_UPDATE");
         return list;
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:Array = null;
         super.handleNotification(param1);
         switch(param1.getName())
         {
            case "UPDATE_ITEM":
               if(viewer.parent)
               {
                  facade.sendNotification("CMD_SELECT_BAG",null,"OPEN_PH_EQUIP_MEDIATOR");
                  PHEquipView(viewer).update();
                  playEffect(param1.getBody());
               }
               break;
            case "FROM_PET_REFINE_UPDATE":
               _loc2_ = param1.getBody() as Array;
               if(_loc2_)
               {
                  PHEquipView(viewer).updateRefineEquips(_loc2_);
                  facade.sendNotification("UPDATE_ITEM");
               }
         }
      }
      
      private function playEffect(param1:Object) : void
      {
         if(param1 && param1.hasOwnProperty("part"))
         {
            proxy.playEffect("petHorse",param1.part);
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

