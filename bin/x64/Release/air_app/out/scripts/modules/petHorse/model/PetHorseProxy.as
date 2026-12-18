package modules.petHorse.model
{
   import com.wdcgame.engine.model.SkillConfigVO;
   import com.ywxgame.models.manager.PetHorseManager;
   import controllers.ClickRoleHead;
   import models.EquipmentParam;
   import models.configs.CommonConfig;
   import models.constants.Const;
   import models.managers.VipModelManager;
   import models.proxys.RequestProxy;
   import models.vo.UserVO;
   import models.vo.module.ItemVoManager;
   import models.vo.pet.PetEvolveVo;
   import models.vo.pet.PetInfoVo;
   import models.vo.pet.PetItemVo;
   import models.vo.pet.PetSwitchVo;
   import modules.backpack.model.BackpackProxy;
   import modules.utils.CreateComponent;
   import modules.utils.Unify;
   import org.moon.TipsManager;
   
   public class PetHorseProxy extends RequestProxy
   {
      
      public static var currPetInfoVo:PetInfoVo;
      
      public static const NAME:String = "PetHorseProxy";
      
      private var backProxy:BackpackProxy;
      
      public function PetHorseProxy(param1:String = null, param2:Object = null)
      {
         super("PetHorseProxy",param2);
         backProxy = new BackpackProxy();
      }
      
      public function rename(param1:Object) : void
      {
         sendMessage("scene.petHandler.changeName",renameBack,param1);
      }
      
      private function renameBack(param1:Object) : void
      {
         PetHorseManager.getIns().updateItem(param1);
         facade.sendNotification("CMD_CONSUME_ITEM",param1);
         facade.sendNotification("PET_UPDATE");
         facade.sendNotification("NF_REFRESH_BAG");
         CreateComponent.createAutoWarnBar("重命名",3,152);
         facade.sendNotification("nfReName");
      }
      
      public function free(param1:Object) : void
      {
         var data:Object = param1;
         CreateComponent.createWarnBar("",62).backFunction = (function():*
         {
            var back:Function;
            return back = function():void
            {
               sendMessage("scene.petHandler.free",freeBack,data);
            };
         })();
      }
      
      private function freeBack(param1:Object) : void
      {
         CreateComponent.createAutoWarnBar("放生成功");
         PetHorseManager.getIns().removeItem(param1.entityId);
         facade.sendNotification("PET_FREE");
         if(PetHorseManager.getIns().petNumber == 0)
         {
            facade.sendNotification("CLOSE_MODULE");
         }
      }
      
      public function goFight(param1:Object) : void
      {
         facade.sendNotification("CMD_PUT_ON_ITEM",param1,"petHorse");
      }
      
      public function goRest(param1:Object) : void
      {
         facade.sendNotification("CMD_PUT_DOWN_ITEM",param1,"petHorse");
      }
      
      public function useItem(param1:Object, param2:* = null) : void
      {
         sendMessage("scene.itemHandler.useItem",useItemBack,param1,param2);
      }
      
      public function skillMainStudy(param1:Object) : void
      {
         var _loc2_:int = int(param1.totalNum);
         if(getBagItemNum(101704004) >= _loc2_)
         {
            sendMessage("scene.petHandler.studySkill",useItemBack,param1);
         }
         else
         {
            fastBuyItem({
               "itemId":101704004,
               "backFun":sendMessage,
               "params":["scene.petHandler.studySkill",useItemBack,param1],
               "totalNum":_loc2_
            });
         }
      }
      
      public function skillAoyiStudy(param1:Object) : void
      {
         var _loc2_:int = int(param1.totalNum);
         var _loc3_:Number = 101712001;
         if(param1.hasOwnProperty("consume_subType"))
         {
            if(param1.consume_subType > 0)
            {
               _loc3_ = Number(param1.consume_subType);
            }
         }
         if(getBagItemNum(_loc3_) >= _loc2_)
         {
            sendMessage("scene.petHandler.studyAoyi",useItemBack,param1);
         }
         else
         {
            fastBuyItem({
               "itemId":_loc3_,
               "backFun":sendMessage,
               "params":["scene.petHandler.studyAoyi",useItemBack,param1],
               "totalNum":_loc2_
            });
         }
      }
      
      public function skillPassStudy(param1:Object) : void
      {
         if(getBagItemNum(CommonConfig.petPerksNew) >= 1)
         {
            sendMessage("scene.petHandler.studyPassivitySkill",useItemBack,param1);
         }
         else
         {
            fastBuyItem({
               "itemId":CommonConfig.petPerksNew,
               "backFun":sendMessage,
               "params":["scene.petHandler.studyPassivitySkill",useItemBack,param1]
            });
         }
      }
      
      public function skillPassRemove(param1:Object) : void
      {
         var len:int;
         var skLev:int;
         var num:int;
         var str:String;
         var data:Object = param1;
         if(getBagItemNum(CommonConfig.petPerksDelete) >= 1)
         {
            len = int(VipModelManager.getIns().vipVo.petPerksReturnCount.length);
            skLev = int(data.skLev);
            num = int(VipModelManager.getIns().vipVo.petPerksReturnCount[skLev >= len ? len - 1 : skLev]);
            str = Unify.tip(162);
            if(num > 0)
            {
               str += "\n" + Unify.tip(1069,num);
               str = TipsManager.align(str);
            }
            pendingForget = {
               "petEntityId":String(param1.entityId),
               "skillId":String(param1.skillId),
               "skLev":int(param1.skLev)
            };
            CreateComponent.createWarnBar(str).backFunction = confirmForget;
         }
         else
         {
            fastBuyItem({
               "itemId":CommonConfig.petPerksDelete,
               "backFun":sendMessage,
               "params":["scene.petHandler.removePassivitySkill",useItemBack,data]
            });
         }
      }
      
      private var pendingForget:Object;

      private function confirmForget() : void
      {
         if(!pendingForget) return;
         var chosen:Object = pendingForget;
         pendingForget = null;
         sendMessage("scene.petHandler.removePassivitySkill",useItemBack,chosen);
      }

      public function skillPassUpgrade(param1:Object) : void
      {
         var _loc2_:int = int(param1.totalNum);
         if(getBagItemNum(CommonConfig.petPerksUp) >= _loc2_)
         {
            sendMessage("scene.petHandler.upgradePassivitySkill",useItemBack,param1);
         }
         else
         {
            fastBuyItem({
               "itemId":CommonConfig.petPerksUp,
               "backFun":sendMessage,
               "params":["scene.petHandler.upgradePassivitySkill",useItemBack,param1],
               "totalNum":_loc2_
            });
         }
      }
      
      private function getItemId(param1:int) : int
      {
         var _loc2_:PetSwitchVo = Unify.vo(param1,"PetSwitch");
         return Number(_loc2_.consume_subType);
      }
      
      private var rideChoice:Object;

      public function requestForm(selection:Object) : void
      {
         var current:PetInfoVo = PetHorseManager.getIns().getPetInfoVoByEntityId(selection.entityId);
         if(!current) return;
         var target:int = int(current.configVo.switchId);
         if(target <= 0 && int(current.configVo.hetiId) > 0 && int(current.configVo.type) == 1)
         {
            this.alert(0,"请在副本中蓄满无双后按Z合体");
            return;
         }
         if(target <= 0) target = int(current.configVo.hetiId);
         if(target <= 0) return;
         if(current.isSwitch)
         {
            switchover({"entityId":selection.entityId,"petId":target});
            return;
         }
         rideChoice = selection;
         CreateComponent.createWarnBar("是否使用1个驯灵鞭，激活并切换到坐骑形态？").backFunction = confirmRide;
      }

      private function confirmRide() : void
      {
         if(!rideChoice) return;
         var selected:Object = rideChoice;
         rideChoice = null;
         selected.rideAfterUnlock = true;
         startSwitch(selected);
      }

      public function startSwitch(param1:Object) : void
      {
         var _loc2_:int = getItemId(param1.petId);
         if(getBagItemNum(_loc2_) >= 1)
         {
            sendMessage("scene.petHandler.enableSwitch",startSwitchBack,param1);
         }
         else
         {
            fastBuyItem({
               "itemId":_loc2_,
               "backFun":sendMessage,
               "params":["scene.petHandler.enableSwitch",startSwitchBack,param1]
            });
         }
      }
      
      public function startHeti(param1:Object) : void
      {
         var _loc2_:int = getItemId(param1.petId);
         if(getBagItemNum(_loc2_) >= 1)
         {
            sendMessage("scene.petHandler.enableSwitch",startSwitchBack,param1);
         }
         else
         {
            fastBuyItem({
               "itemId":_loc2_,
               "backFun":sendMessage,
               "params":["scene.petHandler.enableSwitch",startSwitchBack,param1]
            });
         }
      }
      
      private function startSwitchBack(param1:Object) : void
      {
         useItemBack(param1);
         if(param1.pet && param1.pet.switchAble && param1.consume && param1.consume.length && int(param1.consume[0].subType) == 101702001)
         {
            requestForm({"entityId":param1.pet.entityId});
         }
      }
      
      private function findEvolveVo(param1:Object) : PetEvolveVo
      {
         var _loc2_:Array = ItemVoManager.getIns().getConfigVosByKey("PetEvolve");
         var _loc3_:String = param1.name != null ? String(param1.name) : "";
         if(_loc3_.length == 0)
         {
            return null;
         }
         var _loc4_:int = int(param1.quality);
         var _loc5_:int = int(param1.petLevel);
         var _loc6_:PetEvolveVo = null;
         var _loc7_:int = -1;
         var _loc8_:int = 0;
         while(_loc8_ < _loc2_.length)
         {
            var _loc9_:PetEvolveVo = _loc2_[_loc8_] as PetEvolveVo;
            if(_loc9_ != null)
            {
               var _loc10_:String = _loc9_.name;
               if(_loc10_ != null && _loc10_.indexOf("->") >= 0)
               {
                  var _loc11_:int = _loc10_.indexOf("->");
                  var _loc12_:String = _loc10_.substring(0,_loc11_);
                  var _loc13_:String = _loc10_.substring(_loc11_ + 2);
                  var _loc14_:int = _loc12_.indexOf("星");
                  var _loc15_:String = _loc14_ > 0 ? _loc12_.substring(_loc14_ + 1) : _loc12_;
                  var _loc16_:int = _loc14_ > 0 ? int(_loc12_.substring(0,_loc14_)) : 0;
                  var _loc17_:Boolean = _loc13_ == "超进化";
                  var _loc18_:Boolean = false;
                  if(_loc17_)
                  {
                     _loc18_ = _loc15_ == _loc3_ && _loc16_ <= _loc4_;
                  }
                  else
                  {
                     _loc18_ = _loc15_.indexOf(_loc3_) >= 0 || _loc3_.indexOf(_loc15_) >= 0;
                  }
                  if(_loc18_)
                  {
                     var _loc19_:int = int(_loc9_.evolveLevel);
                     if(_loc5_ >= _loc19_ && _loc19_ > _loc7_)
                     {
                        _loc7_ = _loc19_;
                        _loc6_ = _loc9_;
                     }
                  }
               }
            }
            _loc8_++;
         }
         return _loc6_;
      }
      
      public function evolve(param1:Object) : void
      {
         var _loc5_:int = 0;
         var _loc3_:int = 0;
         var _loc6_:String = null;
         var _loc2_:Array = null;
         var _loc4_:PetEvolveVo = ItemVoManager.getIns().getConfigVoByProperty("petId",param1.petId,"PetEvolve") as PetEvolveVo;
         if(_loc4_ == null)
         {
            _loc4_ = findEvolveVo(param1);
         }
         if(_loc4_)
         {
            if(_loc4_)
            {
               _loc5_ = int(param1.petLevel);
               _loc3_ = _loc4_.evolveLevel;
               if(_loc5_ >= _loc3_)
               {
                  param1.id = _loc4_.id;
                  sendMessage("scene.petHandler.evolve",evolveBack,param1);
               }
               else
               {
                  _loc6_ = ItemVoManager.getIns().getTipsContentById(209);
                  _loc2_ = _loc6_.split("num");
                  _loc6_ = _loc2_[0] + _loc3_ + _loc2_[1];
                  CreateComponent.createAutoWarnBar(_loc6_);
               }
            }
            else
            {
               CreateComponent.createAutoWarnBar("",3,179);
            }
         }
      }
      
      private function evolveBack(param1:Object) : void
      {
         playEffect("petHorse","s1");
         checkPetFight(param1,false);
         useItemBack(param1,"AC_evolve");
         checkPetFight(param1,true);
      }
      
      private function useItemBack(param1:Object, param2:String = null) : void
      {
         var _loc6_:Object = null;
         var _loc5_:String = null;
         var _loc4_:int = 0;
         var _loc3_:Object = null;
         if(PetHorseManager.getIns().checkPetLevelIsUpdate(param1))
         {
            playEffect("petHorse","s1");
         }
         if(param1.give)
         {
            _loc6_ = param1.give[0];
            _loc5_ = _loc6_.subType;
            if(_loc5_ == "capacityProgress" || _loc5_ == "boneProgress" || _loc5_ == "physicalProgress")
            {
               _loc4_ = int(_loc6_.count);
               if(_loc4_ == 10)
               {
                  playEffect("petHorse",_loc5_);
               }
               else
               {
                  playEffect("petHorse",_loc5_ + 2);
               }
            }
         }
         PetHorseManager.getIns().updateItem(param1,param2);
         facade.sendNotification("CMD_CONSUME_ITEM",param1);
         facade.sendNotification("CMD_GIVE_ITEM",param1);
         facade.sendNotification("PET_UPDATE");
         if(param1.give)
         {
            if(param1.give[0].id == 101704003)
            {
               facade.sendNotification("CMD_SELECT_BAG",null,"OPEN_PH_SKILL_MEDIATOR");
            }
         }
         facade.sendNotification("NF_REFRESH_BAG");
         if(param1.hasOwnProperty("skillId"))
         {
            _loc3_ = PetHorseManager.getIns().getSkillVoById(param1.skillId);
            if(_loc3_ == null)
            {
               _loc3_ = PetHorseManager.getIns().getSkillVoById(param1.skillId + "_" + param1.level);
            }
            if(param1.level == 1)
            {
               CreateComponent.createAutoWarnBar("恭喜领悟到" + _loc3_.name);
            }
            else
            {
               CreateComponent.createAutoWarnBar("恭喜将" + _loc3_.name + "升级至Lv" + param1.level,3,-1,false,-50);
            }
         }
      }
      
      public function switchover(param1:Object) : void
      {
         sendMessage("scene.petHandler.petHorseSwitch",switchoverBack,param1);
      }
      
      private function switchoverBack(param1:Object) : void
      {
         PetHorseManager.getIns().updateItem(param1,"AC_switch");
         facade.sendNotification("PET_UPDATE");
      }
      
      private function checkPetFight(param1:Object, param2:Boolean) : void
      {
         var _loc4_:UserVO = null;
         var _loc3_:EquipmentParam = null;
         var _loc5_:PetInfoVo = PetHorseManager.getIns().getPetInfoVoByEntityId(param1.pet.entityId);
         if(_loc5_.isFight)
         {
            ClickRoleHead.setIndexChangeUserVo(_loc5_.petItemVo.fightStatus);
            _loc4_ = ClickRoleHead.userVo;
            _loc3_ = new EquipmentParam();
            _loc3_.ChangePet(_loc4_.userId,_loc4_.ps,_loc5_.petUserVo,param2);
            facade.sendNotification("CMD_CHANGE_EQUIP",_loc3_);
         }
      }
      
      public function equipPuton(param1:Object) : void
      {
         facade.sendNotification("CMD_PUT_ON_ITEM",param1,"petHorse" + "backpack");
      }
      
      public function equipPutdown(param1:Object) : void
      {
         facade.sendNotification("CMD_PUT_DOWN_ITEM",param1,"petHorse" + "backpack");
      }
      
      public function openRefine(param1:Object) : void
      {
         facade.sendNotification("CMD_CREATE_MODULE",param1,"petEquip");
      }
      
      public function upgradeMainSkill(param1:Object, param2:Function) : void
      {
         var _loc3_:SkillConfigVO = ItemVoManager.getIns().getSkillVo(param1.skillId);
         if(_loc3_.isAoyiSkill == 0)
         {
            sendMessage("scene.petHandler.upgradeSkill",upgradeMainSkillBack,param1,param2);
         }
         else
         {
            sendMessage("scene.petHandler.upgradeAoyi",upgradeMainSkillBack,param1,param2);
         }
      }
      
      private function upgradeMainSkillBack(param1:Object) : void
      {
         playEffect("petHorse","s6");
         useItemBack(param1,"AC_upgradeSKill");
         facade.sendNotification("UPDATE_MAIN_SKILL",param1.level);
      }
      
      public function batchUseItem(param1:Object) : void
      {
         sendMessage("scene.itemHandler.useItem",batchUseItemBack,param1);
      }
      
      private function batchUseItemBack(param1:*) : void
      {
         PetHorseManager.getIns().updateItem(param1);
         facade.sendNotification("CMD_CONSUME_ITEM",param1);
         facade.sendNotification("PET_UPDATE");
         facade.sendNotification("NF_REFRESH_BAG");
      }
      
      public function zzEat1(param1:Object) : void
      {
         sendMessage("scene.petHandler.tryResetPetAttr",zzEat1Back,param1);
      }
      
      protected function zzEat1Back(param1:Object) : void
      {
         facade.sendNotification("CMD_CONSUME_ITEM",param1);
         facade.sendNotification("UPDATE_EAT_DATA",param1);
         facade.sendNotification("NF_REFRESH_BAG");
      }
      
      public function zzEat2(param1:Object) : void
      {
         sendMessage("scene.petHandler.confirmResetPetAttr",zzEat2Back,param1);
      }
      
      protected function zzEat2Back(param1:Object) : void
      {
         useItemBack(param1);
      }
      
      public function facadeActive(param1:Object) : void
      {
         sendMessage("scene.petHandler.activePetFacade",facadeActiveBack,param1);
      }
      
      protected function facadeActiveBack(param1:Object) : void
      {
         this.updateSaveData(param1);
         PetHorseManager.getIns().updateItem(param1);
         facade.sendNotification("NF_REFRESH_BAG");
         facade.sendNotification("UPDATE_FACADE");
      }
      
      public function facadeUse(param1:Object) : void
      {
         sendMessage("scene.petHandler.changePetFacade",facadeUseBack,param1);
      }
      
      protected function facadeUseBack(param1:Object) : void
      {
         var _loc2_:PetInfoVo = null;
         PetHorseManager.getIns().updateItem(param1);
         var _loc3_:int = -1;
         if(param1.pet)
         {
            _loc2_ = PetHorseManager.getIns().getPetInfoVoByEntityId(param1.pet.entityId);
            if(_loc2_ && _loc2_.petUserVo)
            {
               _loc2_.petUserVo.showFace = param1.pet.showFace;
               _loc2_.petUserVo.facadeId = param1.pet.facadeId;
               _loc3_ = _loc2_.petUserVo.ps;
               param1.pet.ps = _loc3_;
            }
            if(_loc2_ && _loc2_.horseUserVo)
            {
               _loc2_.horseUserVo.showFace = param1.pet.showFace;
               _loc2_.horseUserVo.facadeId = param1.pet.facadeId;
            }
         }
         facade.sendNotification("UPDATE_FACADE");
         this.updateBattlePet(param1);
      }
      
      public function facadeShow(param1:Object) : void
      {
         sendMessage("scene.petHandler.setShowFace",facadeShowBack,param1);
      }
      
      protected function facadeShowBack(param1:Object) : void
      {
         var _loc2_:PetItemVo = PetHorseManager.getIns().getPetItemVoByEntityId(param1.entityId);
         _loc2_.showFace = param1.show;
         var _loc3_:PetInfoVo = PetHorseManager.getIns().getPetInfoVoByEntityId(param1.entityId);
         var _loc4_:int = -1;
         if(_loc3_ && _loc3_.petUserVo)
         {
            _loc3_.petUserVo.showFace = param1.show;
            _loc4_ = _loc3_.petUserVo.ps;
         }
         if(_loc3_ && _loc3_.horseUserVo)
         {
            _loc3_.horseUserVo.showFace = param1.show;
         }
         facade.sendNotification("UPDATE_FACADE");
         this.updateBattlePet({"pet":{
            "entityId":param1.entityId,
            "ps":_loc4_
         }});
      }
      
      private function updateBattlePet(param1:Object) : void
      {
         var _loc2_:Object = null;
         var _loc4_:PetItemVo = PetHorseManager.getIns().getPetItemVoByEntityId(param1.pet.entityId);
         var _loc3_:int = _loc4_.fightStatus;
         if(_loc3_ >= 0)
         {
            _loc2_ = {"itemVo":_loc4_};
            if(param1.pet.ps > 0)
            {
               _loc2_.ps = param1.pet.ps;
            }
            _loc4_.fightStatus = -1;
            facade.sendNotification(Const.CMD_CHANGE_EQUIPMENT,_loc2_,"CMD_PUT_DOWN_ITEM");
            _loc4_.fightStatus = _loc3_;
            facade.sendNotification(Const.CMD_CHANGE_EQUIPMENT,_loc2_,"CMD_PUT_DOWN_ITEM");
         }
      }
      
      public function changeSex(param1:Object) : void
      {
         sendMessage("scene.petHandler.changeSex",changeSexBack,param1);
      }
      
      protected function changeSexBack(param1:Object) : void
      {
         this.updateSaveData(param1);
         PetHorseManager.getIns().updateItem(param1);
         facade.sendNotification("NF_REFRESH_BAG");
         facade.sendNotification("PET_UPDATE");
         alert(0,"性别转换成功");
         this.updateBattlePet(param1);
      }
      
      override public function sendMessage(param1:String, param2:Function, param3:Object = null, param4:Function = null, param5:Function = null) : void
      {
         super.sendMessage(param1,param2,param3,param4,param5);
      }
      
      public function bagExtend(param1:*) : void
      {
         backProxy.bagExtend(param1);
      }
      
      override public function onRemove() : void
      {
         backProxy.onRemove();
         backProxy = null;
         super.onRemove();
      }
   }
}

