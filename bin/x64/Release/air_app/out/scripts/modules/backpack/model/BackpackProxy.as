package modules.backpack.model
{
   import com.ywxgame.models.manager.BagModelManager;
   import com.ywxgame.models.manager.HaloManager;
   import com.ywxgame.models.manager.PetHorseManager;
   import models.EquipmentParam;
   import models.managers.UserModelManager;
   import models.proxys.RequestProxy;
   import models.vo.PlayerInfoVO;
   import models.vo.module.EquipmentVo;
   import models.vo.module.HaloFacadeVo;
   import models.vo.module.ItemVoManager;
   import models.vo.module.PropVo;
   import models.vo.module.RewardVo;
   import models.vo.players.ItemVo;
   import models.vo.wing.WingFacadeVo;
   import modules.utils.CreateComponent;
   import modules.utils.Unify;
   
   public class BackpackProxy extends RequestProxy
   {
      
      public static const NAME:String = "BackpackProxy";
      
      public function BackpackProxy(param1:String = null, param2:Object = null)
      {
         super("BackpackProxy",param2);
      }
      
      public function useItem(param1:Object) : void
      {
         facade.sendNotification("CMD_USE_ITEM",param1);
      }
      
      public function sellItemMore(param1:Object) : void
      {
         var data:Object = param1;
         againSure(202,"").backFunction = (function():*
         {
            var delay:Function;
            return delay = function():void
            {
               sendMessage("scene.itemHandler.batchSellEquip",sellItemMoreBack,data);
            };
         })();
      }
      
      private function sellItemMoreBack(param1:Object) : void
      {
         var _loc2_:int = 0;
         if(param1.hasOwnProperty("ids"))
         {
            BagModelManager.getIns().type = "equipment";
            _loc2_ = 0;
            while(_loc2_ < param1.ids.length)
            {
               BagModelManager.getIns().removeItemByEntityId(param1.ids[_loc2_]);
               _loc2_++;
            }
         }
         facade.sendNotification("CMD_GIVE_ITEM",param1);
         facade.sendNotification("CMD_SHOW_ITEM",param1);
         facade.sendNotification("UPDATE_ITEM");
      }
      
      public function sellItem(param1:Object) : void
      {
         var _loc3_:ItemVo = param1.itemVo;
         var _loc2_:String = ItemVoManager.getIns().getPropName(_loc3_.id);
         facade.sendNotification("CMD_SELL_ITEM",param1);
      }
      
      public function bagExtend(param1:*) : void
      {
         sendMessage("scene.recordHandler.openPack",bagExtendBack,param1);
      }
      
      public function bagExtendBack(param1:*) : void
      {
         trace(param1);
         facade.sendNotification("CMD_CONSUME_ITEM",param1);
         BagModelManager.getIns().updateBagItemMax(param1);
         facade.sendNotification("UPDATE_ITEM",null,"bagExtend");
      }
      
      public function setFashionShow(param1:Object) : void
      {
         sendMessage("scene.characterHandler.setShowFashion",setFashionShowBack,param1);
      }
      
      private function setFashionShowBack(param1:*) : void
      {
         var _loc3_:Number = NaN;
         trace(param1);
         var _loc2_:int = param1.index + 1;
         var _loc5_:Boolean = param1.show == 1;
         if(param1.index == 0)
         {
            UserModelManager.getIns().playerUserVo1.showFashion = param1.show;
            _loc3_ = UserModelManager.getIns().playerUserVo1.userId;
         }
         else
         {
            UserModelManager.getIns().playerUserVo2.showFashion = param1.show;
            _loc3_ = UserModelManager.getIns().playerUserVo1.userId;
         }
         var _loc4_:EquipmentParam = new EquipmentParam();
         _loc4_.ChangeFashionSuit(_loc3_,_loc2_,_loc5_);
         facade.sendNotification("CMD_CHANGE_EQUIP",_loc4_);
      }
      
      public function renew(param1:Object) : void
      {
         sendMessage("scene.fashionHandler.renew",renewBack,param1);
      }
      
      private function renewBack(param1:*) : void
      {
         trace(param1);
         alert(0,"续费成功");
         BagModelManager.getIns().type = "fashion";
         BagModelManager.getIns().updateItemByObject(param1.fashion);
         facade.sendNotification("CMD_CONSUME_ITEM",param1);
         facade.sendNotification("UPDATE_ITEM");
      }
      
      public function checkOpenPet(param1:ItemVo) : Boolean
      {
         var _loc2_:EquipmentVo = ItemVoManager.getIns().getConfigVoById(param1.id) as EquipmentVo;
         if(_loc2_.equType == 1)
         {
            if(PetHorseManager.getIns().getPetNames().length == 0)
            {
               CreateComponent.createAutoWarnBar("你还没有灵宠");
            }
            else
            {
               facade.sendNotification("CLOSE_MODULE");
               facade.sendNotification("CMD_CREATE_MODULE",2,"petHorse");
            }
            return false;
         }
         return true;
      }
      
      public function batchUseItem(param1:Object) : void
      {
         sendMessage("scene.itemHandler.useItem",batchUseItemBack,param1);
      }
      
      private function batchUseItemBack(param1:*) : void
      {
         trace(param1);
         facade.sendNotification("CMD_GIVE_ITEM",param1);
         facade.sendNotification("CMD_CONSUME_ITEM",param1);
         facade.sendNotification("UPDATE_ITEM");
      }
      
      public function isCanUse(param1:Object) : String
      {
         var id:Number;
         var itemId:int;
         var rvo:RewardVo;
         var facadeVos:Array;
         var i:int;
         var wfvo:WingFacadeVo;
         var facadeId:int;
         var hostId:int;
         var checkWing:*;
         var hfvo:HaloFacadeVo;
         var checkHalo:*;
         var data:Object = param1;
         var tip:String = "";
         var name:String = "";
         var playerInfo:PlayerInfoVO = UserModelManager.getIns().getCurretPlayerInfo();
         var hasNum:int = 0;
         var playerNum:int = 1;
         var propVo:PropVo = Unify.vo(data.id,"Prop");
         if(data.hasOwnProperty("userChoose"))
         {
            itemId = int(propVo.attributeV1.split(";")[data.userChoose]);
            rvo = Unify.vo(itemId,"Reward") as RewardVo;
            itemId = int(rvo.itemIds[0]);
            if(propVo.attributeT3 == "wing")
            {
               if(tip === "")
               {
                  facadeVos = Unify.vos("WingFacade");
                  i = 0;
                  while(i < facadeVos.length)
                  {
                     wfvo = facadeVos[i];
                     if(wfvo.consume_subType === itemId)
                     {
                        checkWing = function(param1:*):void
                        {
                           if(param1 && param1.facades[facadeId])
                           {
                              hasNum = hasNum + 1;
                           }
                        };
                        facadeId = wfvo.id;
                        hostId = wfvo.wingId;
                        checkWing(BagModelManager.getIns().wings.getItemById(hostId,false));
                        checkWing(playerInfo.p1.equipments.wing);
                        if(playerInfo.p2)
                        {
                           checkWing(playerInfo.p2.equipments.wing);
                        }
                        break;
                     }
                     i = i + 1;
                  }
                  if(hasNum >= playerNum)
                  {
                     alert(0,"你已经拥有该翅膀皮肤，请勿再次选择！");
                     tip = "noUse";
                  }
               }
            }
            else if(propVo.attributeT3 == "halo")
            {
               if(tip === "")
               {
                  facadeVos = Unify.vos("HaloFacade");
                  i = 0;
                  while(i < facadeVos.length)
                  {
                     hfvo = facadeVos[i];
                     if(Number(hfvo.consume_subType) === itemId)
                     {
                        checkHalo = function(param1:*):void
                        {
                           if(param1 && param1.facades[facadeId])
                           {
                              hasNum = hasNum + 1;
                           }
                        };
                        facadeId = hfvo.id;
                        hostId = hfvo.haloId;
                        checkHalo(HaloManager.getIns().getActiveHalo(hostId));
                        break;
                     }
                     i = i + 1;
                  }
                  if(hasNum >= playerNum)
                  {
                     alert(0,"你已经拥有该光环皮肤，请勿再次选择！");
                     tip = "noUse";
                  }
               }
            }
         }
         return tip;
      }
      
      public function selectPropBox(param1:Object) : void
      {
         sendMessage("scene.itemHandler.useItem",selectPropBoxBack,param1);
      }
      
      private function selectPropBoxBack(param1:Object) : void
      {
         this.updateSaveData(param1);
         BagModelManager.getIns().type = "item use";
         facade.sendNotification("UPDATE_ITEM");
      }
   }
}

