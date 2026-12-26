package modules.refineEquip.model
{
   import com.ywxgame.face.IItemVo;
   import com.ywxgame.models.manager.BagModelManager;
   import com.ywxgame.models.manager.RefineEquipManager;
   import controllers.ClickRoleHead;
   import flash.utils.setTimeout;
   import models.configs.CommonConfig;
   import models.proxys.RequestProxy;
   import models.vo.players.ItemVo;
   import modules.refineEquip.view.REWashMediator;
   import modules.utils.CreateComponent;
   import modules.utils.Unify;
   import org.moon.TipsManager;
   import org.puremvc.as3.interfaces.IMediator;

   public class REProxy extends RequestProxy
   {

      public static const NAME:String = "RefineProxy";

      public function REProxy(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
      }

      protected function getParam(param1:Object) : Object
      {
         var _loc2_:ItemVo = param1 as ItemVo;
         ClickRoleHead.setIndexChangeUserVo(_loc2_.tempPos - 1);
         return {
            "entityId":param1.entityId,
            "index":_loc2_.tempPos
         };
      }

      public function strong(param1:Object) : void
      {
         if(param1)
         {
            sendMessage("scene.characterHandler.strengthPart",strongBack,param1);
         }
         else
         {
            CreateComponent.createAutoWarnBar("强化装备",3,163);
         }
      }

      protected function strongBack(param1:Object) : void
      {
         RefineEquipManager.getIns().updateStengthPart(param1);
         RefineEquipManager.getIns().updateBodyAttribute(param1);
         var _loc3_:Array = param1.consume;
         this.updateSaveData(param1);
         var _loc2_:String = "strong";
         if(param1.orvPart)
         {
            _loc2_ = "strong2";
         }
         playEffect("refineEquip",_loc2_);
         facade.sendNotification("UPDATE_ITEM");
         facade.sendNotification("UPDATE_VIEW");
      }

      public function strongAll(param1:Object) : void
      {
         if(param1)
         {
            sendMessage("scene.equipHandler.refine",strongAllBack,getParam(param1),strongAlwayBack);
         }
         else
         {
            CreateComponent.createAutoWarnBar("强化装备",3,163);
         }
      }

      protected function strongAlwayBack(param1:*) : void
      {
         if(param1.code == 500)
         {
            facade.sendNotification("INPUT_ERROR_CANCEL");
         }
      }

      protected function strongAllBack(param1:Object) : void
      {
         var data:Object = param1;
         var updateDataHandler:* = function():void
         {
            updateData(data);
            facade.sendNotification("STRONG_COMPLETE");
         };
         var consume:Array = data.consume;
         if(consume.length == 2)
         {
            playEffect("refineEquip","strong");
         }
         else
         {
            playEffect("refineEquip","strong2");
         }
         setTimeout(updateDataHandler,500);
      }

      public function wash(param1:Object, param2:int = 0, param3:String = null, param4:Boolean = false) : void
      {
         var param:Object;
         var itemWash:String;
         var washDa:Object;
         var tip:String;
         var send:*;
         var data:Object = param1;
         var type:int = param2;
         var pet:String = param3;
         var hasMaxValue:Boolean = param4;
         if(data)
         {
            param = getParam(data);
            param.type = type;
            if(type == 1)
            {
               send = function():void
               {
                  sendMessage("scene.equipHandler.reset",washBack,param);
               };
               if(pet != null)
               {
                  itemWash = CommonConfig.equPetReset;
               }
               else
               {
                  itemWash = CommonConfig.equReset;
               }
               washDa = Unify.getWashItem(itemWash);
               tip = Unify.tip(245,[washDa.num,washDa.name]);
               if(hasMaxValue)
               {
                  tip += "\n" + Unify.tip(1076);
                  tip = TipsManager.align(tip);
               }
               againSure(0,tip).backFunction = (function():*
               {
                  var back:Function;
                  return back = function():void
                  {
                     if(Unify.checkBagItemIsEnough(washDa.id,washDa.num))
                     {
                        send();
                     }
                     else
                     {
                        fastBuyItem({
                           "itemId":washDa.id,
                           "backFun":send,
                           "totalNum":washDa.num
                        });
                     }
                  };
               })();
            }
            else
            {
               sendMessage("scene.equipHandler.reset",washBack,param);
            }
         }
         else
         {
            CreateComponent.createAutoWarnBar("洗练装备",3,165);
         }
      }

      protected function washBack(param1:Object) : void
      {
         var _loc2_:REWashMediator = null;
         Unify.updateStrongLucky(param1);
         facade.sendNotification("CMD_CONSUME_ITEM",param1);
         _loc2_ = facade.retrieveMediator("WASH_MEDIATOR") as REWashMediator;
         if(_loc2_ && _loc2_.itemVo && param1.equip && _loc2_.itemVo.entityId == param1.equip.entityId)
            _loc2_.setNewAttr(param1.attr);
         playEffect("refineEquip","wash");
         facade.sendNotification("UPDATE_ITEM");
      }

      public function washOne(param1:Object, param2:String = null) : void
      {
         var itemWash:String;
         var washDa:Object;
         var tip:String;
         var data:Object = param1;
         var pet:String = param2;
         var send:* = function():void
         {
            sendMessage("scene.equipHandler.resetAttr",washBack,data);
         };
         Unify.updateStrongLucky(data);
         if(pet != null)
         {
            itemWash = CommonConfig.equPetResetSingleAttr;
         }
         else
         {
            itemWash = CommonConfig.equResetSingleAttr;
         }
         washDa = Unify.getWashItem(itemWash);
         tip = Unify.tip(269,[washDa.num,washDa.name]);
         againSure(0,tip).backFunction = (function():*
         {
            var back:Function;
            return back = function():void
            {
               if(Unify.checkBagItemIsEnough(washDa.id,washDa.num))
               {
                  send();
               }
               else
               {
                  fastBuyItem({
                     "itemId":washDa.id,
                     "backFun":send,
                     "totalNum":washDa.num
                  });
               }
            };
         })();
      }

      public function washConfirm(param1:Object, param2:int) : void
      {
         var _loc3_:Object = getParam(param1);
         _loc3_.sure = param2;
         sendMessage("scene.equipHandler.confirmReset",washBackConfirm,_loc3_);
      }

      protected function washBackConfirm(param1:Object) : void
      {
         if(!param1.equip) return;
         // 选中的装备临时离开背包或角色，切页后回包才需刷新原位置。
         var id:String = param1.equip.entityId;
         if(Unify.player.p1.equipments.hasItemByEntityId(id))
            Unify.player.p1.equipments.updateItemByObject(param1.equip);
         else if(Unify.hasP2 && Unify.player.p2.equipments.hasItemByEntityId(id))
            Unify.player.p2.equipments.updateItemByObject(param1.equip);
         else
            BagModelManager.getIns().equips.updateItemByObject(param1.equip);
         facade.sendNotification("UPDATE_WASH_EQUIP",param1.equip);
         facade.sendNotification("UPDATE_ITEM");
      }

      public function advance(param1:Object) : void
      {
         if(param1)
         {
            sendMessage("scene.equipHandler.advance",advanceBack,param1);
         }
         else
         {
            CreateComponent.createAutoWarnBar("进阶装备",3,164);
         }
      }

      protected function advanceBack(param1:Object) : void
      {
         this.alert(0,"进阶成功");
         this.starAdvanceBack(param1);
      }

      protected function updateData(param1:Object) : void
      {
         var _loc2_:ItemVo = null;
         facade.sendNotification("CMD_CONSUME_ITEM",param1);
         facade.sendNotification("CMD_GIVE_ITEM",param1);
         if(param1.equip)
         {
            _loc2_ = new ItemVo();
            _loc2_.buildFromObject(param1.equip);
            updateRefine("STRONG_MEDIATOR",_loc2_);
            updateRefine("MAKE_MEDIATOR",_loc2_);
            updateRefine("WASH_MEDIATOR",_loc2_);
            updateRefine("INLAY_MEDIATOR",_loc2_);
            updateRefine("GEM_STRONG_MEDIATOR",_loc2_);
            updateRefine("INHERIT_MEDIATOR",_loc2_);
            updateRefine("CORE_LEVEL_MEDIATOR",_loc2_);
         }
         facade.sendNotification("UPDATE_ITEM");
      }

      protected function updateRefine(param1:String, param2:ItemVo) : void
      {
         var _loc3_:IMediator = null;
         _loc3_ = facade.retrieveMediator(param1);
         if(_loc3_ && IItemVo(_loc3_).itemVo)
         {
            param2.tempPos = IItemVo(_loc3_).itemVo.tempPos;
            IItemVo(_loc3_).itemVo = param2;
         }
      }

      public function inlayOrUninlay(param1:Object) : void
      {
         sendMessage("scene.characterHandler.equOrvPart",inlayOrUninlayBack,param1);
      }

      protected function inlayOrUninlayBack(param1:Object) : void
      {
         RefineEquipManager.getIns().updateStengthPart(param1);
         RefineEquipManager.getIns().updateBodyAttribute(param1);
         updateData(param1);
      }

      public function enhanceStar(param1:Object) : void
      {
         sendMessage("scene.equipHandler.enhanceStar",enhanceStarBack,param1);
      }

      protected function enhanceStarBack(param1:Object) : void
      {
         this.alert(0,"升星成功");
         this.starAdvanceBack(param1);
      }

      protected function starAdvanceBack(param1:Object) : void
      {
         RefineEquipManager.getIns().updateStengthPart(param1);
         RefineEquipManager.getIns().updateCore(param1);
         this.updateSaveData(param1);
         facade.sendNotification("UPDATE_VIEW");
         facade.sendNotification("UPDATE_ITEM");
      }

      public function inherit(param1:Object) : void
      {
         sendMessage("scene.equipHandler.inheritExtract",inheritBack,param1);
      }

      protected function inheritBack(param1:Object) : void
      {
         alert(0,"继承成功");
         BagModelManager.getIns().equips.updateItemByObject(param1.src);
         updateData(param1);
      }

      public function make(param1:Object) : void
      {
         sendMessage("scene.itemHandler.compose",makeBack,param1);
      }

      private function makeBack(param1:Object) : void
      {
         var data:Object = param1;
         playEffect("refineEquip","make");
         setTimeout(function():void
         {
            updateSaveData(data);
            facade.sendNotification("UPDATE_VIEW");
         },1000);
      }
   }
}
