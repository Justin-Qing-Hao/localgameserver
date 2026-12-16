package com.ywxgame.models.manager
{
   import com.peachpit.aas3wdp.iterators.ArrayIterator;
   import com.peachpit.aas3wdp.iterators.IIterator;
   import com.wdcgame.utils.SimpleTextLog;
   import com.wdcgame.utils.Singleton;
   import com.ywxgame.face.IAddRemove;
   import models.managers.PetModelManamger;
   import models.managers.UserModelManager;
   import models.managers.VipModelManager;
   import models.vo.PetConfigVO;
   import models.vo.PetUserVO;
   import models.vo.module.ItemVoManager;
   import models.vo.pet.PetElfLotteryVo;
   import models.vo.pet.PetFacadeVo;
   import models.vo.pet.PetInfoVo;
   import models.vo.pet.PetItemVo;
   import models.vo.players.Equipment;
   import modules.utils.CreateComponent;
   import modules.utils.Unify;
   
   public class PetHorseManager extends Singleton implements IAddRemove
   {
      
      public static const AC_upgrade:String = "AC_upgrade";
      
      public static const AC_evolve:String = "AC_evolve";
      
      public static const AC_switch:String = "AC_switch";
      
      public static const AC_upgradeSKill:String = "AC_upgradeSKill";
      
      private var petInfoList:Array = [];
      
      private var _iterator:IIterator;
      
      private var petTeam:Array;
      
      private var petDungeonTeam:Array;
      
      private var petElfData:Object = {};
      
      public function PetHorseManager()
      {
         super();
      }
      
      public static function getIns() : PetHorseManager
      {
         return Singleton.getIns(PetHorseManager);
      }
      
      public function initData(param1:Object) : void
      {
         var _loc3_:PetInfoVo = null;
         petInfoList = [];
         _iterator = new ArrayIterator(petInfoList);
         if(param1.bag.hasOwnProperty("pet"))
         {
            for each(var _loc2_:Object in param1.bag.pet)
            {
               _loc3_ = this.getPetInfoVoByData(_loc2_);
               petInfoList.push(_loc3_);
            }
         }
         if(param1.hasOwnProperty("petElfLottery"))
         {
            petElfData = param1.petElfLottery;
         }
         this.initEquipmentPet();
         this.initPetTeam(param1);
      }
      
      public function getPetInfoVoByData(param1:Object) : PetInfoVo
      {
         var _loc2_:PetInfoVo = new PetInfoVo();
         param1.charId = param1.id;
         _loc2_.updateItem(param1);
         addUseVo(_loc2_,_loc2_.petItemVo.cloneToObject());
         return _loc2_;
      }
      
      public function getPetInfoVoClone(param1:String) : PetInfoVo
      {
         var _loc3_:PetInfoVo = new PetInfoVo();
         var _loc2_:PetInfoVo = getPetInfoVoByEntityId(param1);
         _loc3_.updateItem(_loc2_.petItemVo.cloneToObject());
         addUseVo(_loc3_,_loc3_.petItemVo.cloneToObject());
         return _loc3_;
      }
      
      public function updatePetTeam() : void
      {
         this.initPetTeam({"petTeam":petTeam});
         this.initPetTeam({"petDungeonTeam":petDungeonTeam});
      }
      
      public function initPetTeam(param1:Object) : void
      {
         if(param1.hasOwnProperty("petTeam"))
         {
            petTeam = param1.petTeam;
            for each(var _loc2_:String in petTeam)
            {
               setPetTeam(_loc2_,true);
            }
         }
         if(param1.hasOwnProperty("petDungeonTeam"))
         {
            petDungeonTeam = param1.petDungeonTeam;
            for each(_loc2_ in petDungeonTeam)
            {
               if(_loc2_ != "-1")
               {
                  setPetTowerTeam(_loc2_,true);
               }
            }
         }
      }
      
      private function setPetTeam(param1:String, param2:*) : void
      {
         var _loc3_:PetItemVo = getPetItemVoByEntityId(param1);
         if(_loc3_)
         {
            _loc3_.isTeam = param2;
         }
      }
      
      private function setPetTowerTeam(param1:String, param2:*) : void
      {
         var _loc3_:PetItemVo = getPetItemVoByEntityId(param1);
         if(_loc3_)
         {
            _loc3_.isPTTeam = param2;
         }
      }
      
      public function addUseVo(param1:PetInfoVo, param2:Object) : void
      {
         var _loc4_:PetUserVO = null;
         var _loc5_:PetUserVO = null;
         var _loc6_:PetConfigVO = null;
         if(!param2.hasOwnProperty("charId"))
         {
            param2.charId = param2.id;
         }
         var _loc3_:PetConfigVO = ItemVoManager.getIns().getConfigVoById(param2.id) as PetConfigVO;
         if(!_loc3_)
         {
            Unify.alert(0,"找不到宠物配置=" + param2.id);
            return;
         }
         if(_loc3_.type == 1)
         {
            _loc4_ = UserModelManager.getIns().BuildUserVoByObject(param2,1,0,"pet",1,"pet") as PetUserVO;
            param1.setPetUservo(_loc4_);
            PetModelManamger.getIns().addPet(_loc4_);
            _loc6_ = ItemVoManager.getIns().getConfigVoById(param2.id) as PetConfigVO;
            if(_loc6_.switchId > 0 || _loc6_.hetiId > -1)
            {
               param2.charId = _loc6_.switchId > 0 ? _loc6_.switchId : _loc6_.hetiId;
               _loc5_ = UserModelManager.getIns().BuildUserVoByObject(param2,1,0,"pet",1,"horse") as PetUserVO;
               param1.setHorseUservo(_loc5_);
               _loc5_.switchAble = param2.switchAble;
               _loc4_.horseUserVo = _loc5_;
               _loc5_.petUserVo = _loc4_;
               PetModelManamger.getIns().addPet(_loc5_);
            }
         }
         else if(_loc3_.type == 2)
         {
            _loc5_ = UserModelManager.getIns().BuildUserVoByObject(param2,1,0,"pet",1,"horse") as PetUserVO;
            param1.setHorseUservo(_loc5_);
            param2.charId = _loc3_.switchId;
            if(_loc3_.hetiId > 0)
            {
               param2.charId = _loc3_.hetiId;
            }
            _loc4_ = UserModelManager.getIns().BuildUserVoByObject(param2,1,0,"pet",1,"pet") as PetUserVO;
            param1.setPetUservo(_loc4_);
            _loc4_.horseUserVo = _loc5_;
            _loc5_.petUserVo = _loc4_;
            PetModelManamger.getIns().addPet(_loc5_);
            PetModelManamger.getIns().addPet(_loc4_);
         }
      }
      
      private function initEquipmentPet() : void
      {
         addItemByEquipment(UserModelManager.getIns().getCurretPlayerInfo().p1.equipments,0);
         if(UserModelManager.getIns().getCurretPlayerInfo().p2)
         {
            addItemByEquipment(UserModelManager.getIns().getCurretPlayerInfo().p2.equipments,1);
         }
      }
      
      private function getPetStatus(param1:String, param2:Object) : int
      {
         var _loc3_:int = -1;
         var _loc4_:Equipment = UserModelManager.getIns().getCurretPlayerInfo().p1.equipments;
         if(_loc4_.pet)
         {
            if(_loc4_.pet.entityId == param1)
            {
               _loc3_ = 0;
               _loc4_.pet.buildFromObject(param2);
            }
         }
         if(UserModelManager.getIns().getCurretPlayerInfo().p2)
         {
            _loc4_ = UserModelManager.getIns().getCurretPlayerInfo().p2.equipments;
            if(_loc4_.pet)
            {
               if(_loc4_.pet.entityId == param1)
               {
                  _loc3_ = 1;
                  _loc4_.pet.buildFromObject(param2);
               }
            }
         }
         return _loc3_;
      }
      
      private function addItemByEquipment(param1:Object, param2:int) : void
      {
         var _loc3_:Object = null;
         var _loc4_:PetInfoVo = null;
         if(param1.pet)
         {
            _loc3_ = param1.pet;
            _loc4_ = getPet(_loc3_.entityId);
            if(_loc4_ == null)
            {
               _loc4_ = new PetInfoVo();
               _loc4_.petItemVo = param1.pet;
               addUseVo(_loc4_,_loc4_.petItemVo.cloneToObject());
               _loc4_.setPetFightStatus(param2);
               petInfoList.unshift(_loc4_);
            }
         }
      }
      
      public function setPetFightStatus(param1:String, param2:int) : void
      {
         var _loc3_:PetInfoVo = getPet(param1);
         if(_loc3_)
         {
            _loc3_.setPetFightStatus(param2);
         }
      }
      
      public function addItem(param1:Object) : void
      {
         var _loc2_:PetInfoVo = null;
         if(param1)
         {
            _loc2_ = getPet(param1.entityId);
            if(_loc2_ == null)
            {
               _loc2_ = new PetInfoVo();
               _loc2_.updateItem(param1);
               addUseVo(_loc2_,param1);
               petInfoList.push(_loc2_);
            }
            else
            {
               _loc2_.updateItem(param1);
            }
         }
      }
      
      public function removeItem(param1:Object) : void
      {
         var _loc2_:String = String(param1);
         var _loc3_:PetInfoVo = getPet(_loc2_);
         if(_loc3_)
         {
            petInfoList.splice(petInfoList.indexOf(_loc3_),1);
         }
      }
      
      public function get iterator() : IIterator
      {
         return _iterator;
      }
      
      public function getPetNames() : Array
      {
         var _loc4_:int = 0;
         var _loc3_:PetInfoVo = null;
         var _loc2_:int = 0;
         var _loc1_:Array = [];
         Unify.arraySortByParam(petInfoList,"fightPower",true);
         _loc4_ = 0;
         while(_loc4_ < petInfoList.length)
         {
            _loc3_ = petInfoList[_loc4_];
            if(_loc3_.fightStatus >= 0)
            {
               _loc2_ = petInfoList.indexOf(_loc3_);
               petInfoList.splice(_loc2_,1);
               petInfoList.unshift(_loc3_);
               break;
            }
            _loc4_++;
         }
         iterator.reset();
         while(iterator.hasNext())
         {
            _loc1_.push(iterator.next().petItemVo.petName);
         }
         return _loc1_;
      }
      
      public function getPetInfoVoByIndex(param1:int) : PetInfoVo
      {
         return petInfoList[param1];
      }
      
      public function getPetItemVoByEntityId(param1:String) : PetItemVo
      {
         var _loc2_:PetInfoVo = getPet(param1);
         if(_loc2_)
         {
            return _loc2_.petItemVo;
         }
         return null;
      }
      
      public function getPetUserVoByEntityId(param1:String) : PetUserVO
      {
         var _loc2_:PetInfoVo = getPet(param1);
         return _loc2_.uservo;
      }
      
      public function getPetInfoVoByEntityId(param1:String) : PetInfoVo
      {
         var _loc2_:* = null;
         if(param1 != "-1")
         {
            return getPet(param1);
         }
         return null;
      }
      
      public function updateItem(param1:Object, param2:String = null) : void
      {
         var _loc3_:Object = null;
         var _loc4_:PetInfoVo = null;
         if(param1.hasOwnProperty("pet"))
         {
            _loc3_ = param1.pet;
            _loc4_ = getPet(_loc3_.entityId);
            if(_loc4_)
            {
               _loc4_.updateItem(_loc3_,param2);
               _loc4_.petItemVo.fightStatus = getPetStatus(_loc3_.entityId,_loc3_);
            }
         }
         this.updatePetTeam();
      }
      
      public function updateItemByServerPush(param1:Object, param2:String = null) : void
      {
         param1.pet = param1.data;
         updateItem(param1,param2);
      }
      
      public function checkPetLevelIsUpdate(param1:Object) : Boolean
      {
         var _loc2_:Object = null;
         var _loc3_:PetInfoVo = null;
         if(param1.hasOwnProperty("pet"))
         {
            _loc2_ = param1.pet;
            _loc3_ = getPet(_loc2_.entityId);
            if(_loc3_)
            {
               if(_loc3_.petItemVo.level != _loc2_.level)
               {
                  return true;
               }
            }
         }
         return false;
      }
      
      private function getPet(param1:String) : PetInfoVo
      {
         var _loc2_:PetInfoVo = null;
         iterator.reset();
         while(iterator.hasNext())
         {
            _loc2_ = iterator.next() as PetInfoVo;
            if(_loc2_.petItemVo.entityId == param1)
            {
               return _loc2_;
            }
         }
         SimpleTextLog.getIns().log("找不到的灵宠ID＝" + param1);
         return null;
      }
      
      public function getPetFight(param1:int) : PetInfoVo
      {
         var _loc2_:PetInfoVo = null;
         iterator.reset();
         while(iterator.hasNext())
         {
            _loc2_ = iterator.next() as PetInfoVo;
            if(_loc2_.petItemVo.fightStatus == param1)
            {
               return _loc2_;
            }
         }
         return null;
      }
      
      public function getPetAreas() : Array
      {
         var _loc1_:PetInfoVo = null;
         var _loc2_:Array = [];
         iterator.reset();
         while(iterator.hasNext())
         {
            _loc1_ = iterator.next() as PetInfoVo;
            if(_loc1_.petItemVo.isTeam)
            {
               _loc2_.push(_loc1_);
            }
         }
         return _loc2_;
      }
      
      public function getSkillVoById(param1:*) : Object
      {
         var _loc2_:Object = ItemVoManager.getIns().getSkillVo(int(param1));
         if(_loc2_ == null)
         {
            if(ItemVoManager.getIns().hasConfigVoById(param1,"PetPerks"))
            {
               _loc2_ = ItemVoManager.getIns().getConfigVoById(param1,"PetPerks");
            }
         }
         return _loc2_;
      }
      
      public function get petNumber() : int
      {
         return petInfoList.length;
      }
      
      public function get bagPets() : Array
      {
         var _loc1_:PetInfoVo = null;
         var _loc2_:Array = [];
         iterator.reset();
         while(iterator.hasNext())
         {
            _loc1_ = iterator.next() as PetInfoVo;
            _loc2_.push(_loc1_);
         }
         Unify.arraySortByParam(_loc2_,"fightPower",1);
         return _loc2_;
      }
      
      public function get petTeams() : Array
      {
         var _loc2_:Array = [];
         for each(var _loc1_:String in petTeam)
         {
            _loc2_.push(getPetInfoVoByEntityId(_loc1_));
         }
         return _loc2_;
      }
      
      public function get canFight() : Boolean
      {
         var _loc1_:int = int(petTeams.length);
         if(_loc1_ == 3)
         {
            return true;
         }
         CreateComponent.createAutoWarnBar(Unify.tip(1096));
         return false;
      }
      
      public function setPetDungeonTeam(param1:Object) : void
      {
         petDungeonTeam = param1 as Array;
      }
      
      public function getResourceId(param1:int, param2:int) : int
      {
         var _loc3_:int = 0;
         var _loc4_:PetFacadeVo = Unify.vo(param1,"PetFacade") as PetFacadeVo;
         if(_loc4_)
         {
            _loc3_ = param2 == 1 ? _loc4_.petResource_male : _loc4_.petResource_female;
         }
         else
         {
            CreateComponent.createAutoWarnBar("暂无皮肤" + param1 + "，启用小马皮肤替换，更新后恢复正常");
            _loc3_ = 229;
         }
         return _loc3_;
      }
      
      public function getPetElfLotteryTbs() : Array
      {
         var _loc4_:int = 0;
         var _loc3_:Object = null;
         var _loc1_:Array = Unify.vos("PetElfLottery");
         var _loc2_:Array = [];
         _loc4_ = 0;
         while(_loc4_ < _loc1_.length)
         {
            _loc3_ = _loc1_[_loc4_];
            if(_loc3_.isOpen)
            {
               _loc2_.push(_loc3_);
            }
            _loc4_++;
         }
         Unify.arraySortByParam(_loc2_,"level");
         return _loc2_;
      }
      
      public function getSelectPetElfLotteryIndex(param1:int) : int
      {
         if(petElfData.hasOwnProperty(param1))
         {
            if(petElfData[param1].hasOwnProperty("wishIndex"))
            {
               return petElfData[param1].wishIndex;
            }
            return -1;
         }
         return -1;
      }
      
      public function updatePetElfLotterIndex(param1:Object) : void
      {
         petElfData[param1.id] = param1.petElfLotteryInfo;
      }
      
      public function getPetElfLotterWishNum(param1:PetElfLotteryVo) : int
      {
         var _loc2_:int = param1.wishNum;
         if(petElfData.hasOwnProperty(param1.id))
         {
            _loc2_ = param1.wishNum - (petElfData[param1.id].wishNum || 0);
         }
         return _loc2_;
      }
      
      public function get canPetElfLotterWish() : Boolean
      {
         var _loc10_:int = 0;
         var _loc9_:PetElfLotteryVo = null;
         var _loc1_:int = 0;
         var _loc6_:int = 0;
         var _loc4_:int = 0;
         var _loc8_:int = 0;
         var _loc3_:int = 0;
         var _loc7_:Array = getPetElfLotteryTbs();
         var _loc5_:int = 0;
         var _loc2_:Boolean = false;
         _loc10_ = 0;
         while(_loc10_ < _loc7_.length)
         {
            _loc9_ = _loc7_[_loc10_];
            _loc1_ = 0;
            if(EveryDaySetting.getIns().petElfLottery.hasOwnProperty(_loc9_.id))
            {
               _loc1_ = int(EveryDaySetting.getIns().petElfLottery[_loc9_.id]);
            }
            _loc5_ += _loc9_.petElfLotteryDayNum - (EveryDaySetting.getIns().petElfLottery["limit_" + _loc9_.id] || 0);
            _loc6_ = int(_loc9_.vipFreeNum.split(";")[VipModelManager.getIns().vipLevel]);
            _loc4_ = _loc6_ - _loc1_;
            if(_loc4_ > 0)
            {
               return true;
            }
            _loc8_ = Number(_loc9_.consume_subType);
            _loc3_ = Number(_loc9_.consume_count);
            if(BagModelManager.getIns().commonItems.getItemNumById(_loc8_) >= _loc3_)
            {
               _loc2_ = true;
            }
            _loc10_++;
         }
         return false;
      }
   }
}

