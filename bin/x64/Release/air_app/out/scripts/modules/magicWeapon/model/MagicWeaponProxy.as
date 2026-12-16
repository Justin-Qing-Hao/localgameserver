package modules.magicWeapon.model
{
   import com.peachpit.aas3wdp.iterators.IIterator;
   import com.ywxgame.models.manager.BagModelManager;
   import com.ywxgame.models.manager.ConsumeManager;
   import com.ywxgame.models.manager.EveryDaySetting;
   import com.ywxgame.models.vo.OrderVo;
   import controllers.ClickRoleHead;
   import flash.utils.Dictionary;
   import models.GameData;
   import models.managers.UserModelManager;
   import models.managers.VipModelManager;
   import models.proxys.RequestProxy;
   import models.vo.UserVO;
   import models.vo.module.ItemVoManager;
   import models.vo.module.MagicweaponLevVo;
   import models.vo.module.MagicweaponVo;
   import models.vo.players.Equipment;
   import models.vo.players.ItemVo;
   import modules.backpack.model.BackpackProxy;
   import modules.utils.CreateComponent;
   import modules.utils.Unify;
   
   public class MagicWeaponProxy extends RequestProxy
   {
      
      public static const NAME:String = "MagicWeaponProxy";
      
      public var param:Object;
      
      private var backProxy:BackpackProxy;
      
      public function MagicWeaponProxy(param1:String = null, param2:Object = null)
      {
         super("MagicWeaponProxy",param2);
         backProxy = new BackpackProxy();
      }
      
      public function get data() : Array
      {
         var _loc7_:MagicweaponVo = null;
         var _loc9_:OrderVo = null;
         var _loc6_:ItemVo = null;
         var _loc4_:MagicweaponLevVo = null;
         var _loc1_:Boolean = false;
         var _loc14_:Array = ItemVoManager.getIns().getConfigVosByKey("Magicweapon");
         var _loc11_:Array = [];
         var _loc2_:int = 1;
         var _loc12_:int = 1;
         var _loc5_:Dictionary = new Dictionary();
         var _loc10_:int = 0;
         _loc10_ = 0;
         while(_loc10_ < _loc14_.length)
         {
            _loc7_ = _loc14_[_loc10_];
            if(_loc7_.dungeonId > 0)
            {
               if(ItemVoManager.getIns().isPassLevel(_loc7_.dungeonId) == false)
               {
                  _loc14_.splice(_loc10_--,1);
               }
            }
            if(_loc7_.showItemId != -1)
            {
               if(BagModelManager.getIns().getUseItemNumById(_loc7_.showItemId) == 0)
               {
                  _loc14_.splice(_loc10_--,1);
               }
            }
            _loc10_++;
         }
         BagModelManager.getIns().type = "amulet";
         var _loc3_:IIterator = BagModelManager.getIns().iterator;
         _loc3_.reset();
         while(_loc3_.hasNext())
         {
            _loc6_ = _loc3_.next() as ItemVo;
            if(_loc6_.index == ClickRoleHead.index)
            {
               _loc9_ = new OrderVo(_loc6_.id,1,_loc6_.entityId);
               _loc5_[_loc9_.id] = _loc9_;
               removeVo(_loc14_,_loc6_.id);
            }
         }
         var _loc8_:UserVO = ClickRoleHead.userVo;
         _loc6_ = _loc8_.equipments.amulet;
         if(_loc6_)
         {
            _loc5_[_loc6_.id] = new OrderVo(_loc6_.id,3,_loc6_.entityId);
            removeVo(_loc14_,_loc6_.id);
         }
         Unify.arraySortByParam(_loc14_,"series");
         _loc10_ = 0;
         while(_loc10_ < _loc14_.length)
         {
            _loc7_ = _loc14_[_loc10_];
            if(_loc7_.order == _loc12_)
            {
               if(_loc5_[_loc7_.id] == null)
               {
                  _loc10_ = 0;
                  _loc9_ = new OrderVo(_loc7_.id,0);
                  _loc5_[_loc9_.id] = _loc9_;
                  _loc4_ = ItemVoManager.getIns().getConfigVoById(_loc7_.id + "_0","MagicweaponLev") as MagicweaponLevVo;
                  _loc1_ = ConsumeManager.getIns().checkNodeEnough(_loc4_);
                  if(_loc1_)
                  {
                     _loc9_.order = 2;
                  }
               }
               else
               {
                  _loc9_ = _loc5_[_loc7_.id];
                  if(_loc9_.order == 1)
                  {
                     _loc10_ = 0;
                  }
               }
            }
            _loc10_++;
         }
         for(var _loc13_:String in _loc5_)
         {
            _loc7_ = ItemVoManager.getIns().getConfigVoById(int(_loc13_),"Magicweapon") as MagicweaponVo;
            _loc5_[_loc13_]["orderConfig"] = _loc7_.showOrder;
            _loc11_.push(_loc5_[_loc13_]);
         }
         Unify.arraySortByParams(_loc11_,["order","orderConfig"]);
         _loc11_.reverse();
         return _loc11_;
      }
      
      private function removeVo(param1:Array, param2:int) : void
      {
         var _loc5_:int = 0;
         var _loc3_:MagicweaponVo = null;
         var _loc4_:MagicweaponVo = ItemVoManager.getIns().getConfigVoById(param2,"Magicweapon") as MagicweaponVo;
         _loc5_ = 0;
         while(_loc5_ < param1.length)
         {
            _loc3_ = param1[_loc5_];
            if(_loc4_.series == _loc3_.series)
            {
               param1.splice(_loc5_--,1);
            }
            _loc5_++;
         }
      }
      
      public function compose(param1:Object) : void
      {
         sendMessage("scene.magicWeaponHandler.compose",composeBack,param1);
      }
      
      private function composeBack(param1:Object) : void
      {
         facade.sendNotification("CMD_CONSUME_ITEM",param1);
         facade.sendNotification("CMD_GIVE_ITEM",param1);
         var _loc2_:Object = param1.give[0].data;
         updateData(_loc2_);
         playEffect("magicWeapon","s1");
         CreateComponent.createAutoWarnBar("恭喜获得" + _loc2_.name);
      }
      
      public function upgrade(param1:Object) : void
      {
         sendMessage("scene.magicWeaponHandler.upgrade",upgradeBack,param1);
      }
      
      private function upgradeBack(param1:Object) : void
      {
         facade.sendNotification("CMD_CONSUME_ITEM",param1);
         this.updateMagicWeapon(param1);
         playEffect("magicWeapon","s1");
      }
      
      private function updateMagicWeapon(param1:Object) : void
      {
         var _loc3_:Boolean = false;
         if(ClickRoleHead.userVo.equipments.amulet)
         {
            if(ClickRoleHead.userVo.equipments.amulet.entityId == param1.magicWeapon.entityId)
            {
               ClickRoleHead.userVo.equipments.updateItemByObject(param1.magicWeapon);
               _loc3_ = true;
            }
         }
         if(_loc3_ == false)
         {
            BagModelManager.getIns().type = "amulet";
            BagModelManager.getIns().updateItemByObject(param1.magicWeapon);
         }
         var _loc2_:Object = param1.magicWeapon;
         updateData(_loc2_);
      }
      
      private function updateData(param1:Object) : void
      {
         facade.sendNotification("UPDATE_ITEMVO",param1);
      }
      
      public function advance(param1:Object) : void
      {
         sendMessage("scene.magicWeaponHandler.advance",advanceBack,param1);
      }
      
      private function advanceBack(param1:Object) : void
      {
         alert(0,"进阶成功");
         this.upgradeBack(param1);
      }
      
      public function equipPutOn(param1:Object) : void
      {
         if(checkNoCD(param1))
         {
            facade.sendNotification("CMD_PUT_ON_ITEM",param1,"backpack");
         }
      }
      
      public function equipPutDown(param1:Object) : void
      {
         if(checkNoCD(param1))
         {
            facade.sendNotification("CMD_PUT_DOWN_ITEM",param1,"backpack");
         }
      }
      
      public function checkNoCD(param1:Object) : Boolean
      {
         var _loc2_:Equipment = null;
         if(param1.index == 0)
         {
            _loc2_ = UserModelManager.getIns().playerUserVo1.equipments;
         }
         else
         {
            _loc2_ = UserModelManager.getIns().playerUserVo2.equipments;
         }
         if(_loc2_.amulet && _loc2_.amulet.cd > 0)
         {
            CreateComponent.createAutoWarnBar("法宝CD时间没到不能操控法宝");
            return false;
         }
         return true;
      }
      
      public function checkIsDo(param1:Object) : Boolean
      {
         var _loc2_:Equipment = null;
         if(param1.index == 0)
         {
            _loc2_ = UserModelManager.getIns().playerUserVo1.equipments;
         }
         else
         {
            _loc2_ = UserModelManager.getIns().playerUserVo2.equipments;
         }
         if(GameData.playerPos == "battle" && _loc2_.amulet)
         {
            if(param1.entityId == _loc2_.amulet.entityId)
            {
               this.alert(673);
               return false;
            }
         }
         if(GameData.playerPos == "scnen" && _loc2_.amulet)
         {
            if(ItemVoManager.getIns().getCurrentSceneVo().type == 2)
            {
               if(param1.entityId == _loc2_.amulet.entityId)
               {
                  this.alert(674);
                  return false;
               }
            }
         }
         return true;
      }
      
      public function newReset(param1:*) : void
      {
         sendMessageCheck("scene.magicWeaponHandler.tryResetAttrFree",resetBackNew,param1);
      }
      
      private function resetBackNew(param1:Object) : void
      {
         facade.sendNotification("CMD_CONSUME_ITEM",param1);
         var _loc2_:Object = param1.newMagicWeapon;
         if(_loc2_)
         {
            facade.sendNotification("CMD_UPDATE_ITEM",_loc2_,"amulet");
            updateData(_loc2_);
         }
      }
      
      public function reset(param1:Object) : void
      {
         sendMessageCheck("scene.magicWeaponHandler.tryResetAttr",resetBack,param1);
      }
      
      private function resetBack(param1:Object) : void
      {
         facade.sendNotification("CMD_CONSUME_ITEM",param1);
         facade.sendNotification("UPDATE_STRONG_VALUE",param1.newMagicWeapon);
         if(param1.type == 0)
         {
            resetTwo({"confirm":1});
         }
         else
         {
            facade.sendNotification("OPEN_MAGIC_TWO_SURE_MEDIATOR",param1);
         }
      }
      
      public function resetTwo(param1:Object) : void
      {
         sendMessage("scene.magicWeaponHandler.confirmResetAttr",resetTwoBack,param1);
      }
      
      private function resetTwoBack(param1:Object) : void
      {
         var _loc2_:Object = param1.magicWeapon;
         if(_loc2_)
         {
            facade.sendNotification("CMD_UPDATE_ITEM",_loc2_,"amulet");
            updateData(_loc2_);
         }
      }
      
      public function resetVip(param1:Object) : void
      {
         sendMessageCheck("scene.magicWeaponHandler.tryResetAttrFreeVIP",resetVipBack,param1);
      }
      
      private function resetVipBack(param1:Object) : void
      {
         var _loc2_:Object = param1.newMagicWeapon;
         VipModelManager.getIns().setVipCount(param1);
         if(_loc2_)
         {
            facade.sendNotification("CMD_UPDATE_ITEM",_loc2_,"amulet");
            updateData(_loc2_);
         }
      }
      
      private function sendMessageCheck(param1:String, param2:Function, param3:Object) : void
      {
         var type:String = param1;
         var callBack:Function = param2;
         var data:Object = param3;
         var send:* = function():void
         {
            sendMessage(type,callBack,data);
         };
         var isMax:* = checkAttrMax(data);
         if(data.attr == null)
         {
            data.attr = 3;
         }
         if(data.attr)
         {
            if(data.attr == 1 && isMax)
            {
               this.alert(1204);
               return;
            }
            if(data.attr == 2 && isMax)
            {
               send();
            }
            else if(isMax == 1)
            {
               this.againSure(1202).backFunction = send;
            }
            else if(isMax == 2)
            {
               this.againSure(1203).backFunction = send;
            }
            else
            {
               send();
            }
         }
      }
      
      private function checkAttrMax(param1:Object) : *
      {
         var _loc4_:Boolean = false;
         var _loc3_:Boolean = false;
         var _loc2_:ItemVo = BagModelManager.getIns().getMagicweaponByEntityId(param1.entityId);
         var _loc5_:MagicweaponVo = Unify.vo(_loc2_.id,"Magicweapon");
         _loc4_ = _loc2_.growthRate == Number(_loc5_.growthRate.split(";")[1]);
         _loc3_ = _loc2_.fiveElements.split(",").length == Number(Unify.vo(_loc5_.quality,"MagicweaponEments").num);
         if(param1.attr == 1)
         {
            return _loc4_;
         }
         if(param1.attr == 2)
         {
            return _loc3_;
         }
         if(_loc4_)
         {
            return 1;
         }
         if(_loc4_)
         {
            return 2;
         }
         return 0;
      }
      
      public function runeInlay(param1:Object) : void
      {
         sendMessage("scene.magicWeaponHandler.inlayRune",updateInlayBack,param1);
      }
      
      private function updateInlayBack(param1:Object) : void
      {
         var _loc2_:ItemVo = null;
         if(param1.runeEntityId)
         {
            BagModelManager.getIns().runes.removeItemByEntityId(param1.runeEntityId);
            this.updateMagicWeapon(param1);
         }
         if(param1.rune)
         {
            _loc2_ = new ItemVo();
            _loc2_.buildFromObject(param1.rune);
            BagModelManager.getIns().runes.addItem(_loc2_);
            this.updateMagicWeapon(param1);
         }
         var _loc3_:String = "s" + (int(param1.index + 2));
         playEffect("magicWeapon",_loc3_);
         facade.sendNotification("UPDATE_INLAY");
      }
      
      public function runeUninlay(param1:Object) : void
      {
         sendMessage("scene.magicWeaponHandler.uninlayRune",updateInlayBack,param1);
      }
      
      public function sellItem(param1:Object) : void
      {
         backProxy.sellItem(param1);
      }
      
      public function bagExtend(param1:*) : void
      {
         backProxy.bagExtend(param1);
      }
      
      public function washRune(param1:Object) : void
      {
         sendMessage("scene.magicWeaponHandler.tryResetRuneAttr",washRuneBack,param1);
      }
      
      private function washRuneBack(param1:Object) : void
      {
         this.updateSaveData(param1);
         EveryDaySetting.getIns().initData(param1);
         facade.sendNotification("OPEN_WASH_SURE",param1.newAttr);
         facade.sendNotification("UPDATE_MONEY");
      }
      
      public function washRuneSure(param1:Object) : void
      {
         sendMessage("scene.magicWeaponHandler.confirmResetRuneAttr",washRuneSureBack,param1);
      }
      
      private function washRuneSureBack(param1:Object) : void
      {
         facade.sendNotification("UPDATE_NEW_RUNE",param1.rune);
      }
      
      public function inheritRune(param1:Object) : void
      {
         sendMessage("scene.magicWeaponHandler.inheritRune",inheritRuneBack,param1);
      }
      
      private function inheritRuneBack(param1:Object) : void
      {
         this.updateSaveData(param1);
         if(param1.delId)
         {
            BagModelManager.getIns().runes.removeItemByEntityId(param1.delId);
         }
         facade.sendNotification("UPDATE_INHERIT_RUNE",param1.rune);
         facade.sendNotification("UPDATE_INLAY");
         this.alert(0,"继承成功");
      }
      
      public function strongTry(param1:Object) : void
      {
         sendMessage("scene.magicWeaponHandler.tryResetLuckyAttr",strongTryBack,param1);
      }
      
      private function strongTryBack(param1:Object) : void
      {
         trace(param1);
         facade.sendNotification("scene.magicWeaponHandler.tryResetLuckyAttr",param1.magicWeapon);
      }
      
      public function strongSure(param1:Object) : void
      {
         sendMessage("scene.magicWeaponHandler.confirmResetLuckyAttr",strongSureBack,param1);
      }
      
      private function strongSureBack(param1:Object) : void
      {
         trace(param1);
         resetTwoBack(param1);
      }
      
      override public function onRemove() : void
      {
         backProxy.onRemove();
         backProxy = null;
         super.onRemove();
      }
   }
}

