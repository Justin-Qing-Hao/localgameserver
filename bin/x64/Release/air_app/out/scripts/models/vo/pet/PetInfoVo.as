package models.vo.pet
{
   import com.wdcgame.engine.managers.ManModelManager;
   import com.wdcgame.utils.VoBasic;
   import models.managers.PetModelManamger;
   import models.managers.UserModelManager;
   import models.vo.PetConfigVO;
   import models.vo.PetUserVO;
   import models.vo.module.ItemVoManager;
   import models.vo.players.Equipment;
   import modules.utils.Unify;
   
   public class PetInfoVo extends VoBasic
   {
      
      public var petItemVo:PetItemVo;
      
      public var petSkillVos:Vector.<PetSkillVo> = new Vector.<PetSkillVo>();
      
      private var _petUserVo:PetUserVO;
      
      private var _horseUserVo:PetUserVO;
      
      public var fightStatus:int = -1;
      
      public function PetInfoVo()
      {
         super();
      }
      
      public function get horseUserVo() : PetUserVO
      {
         return _horseUserVo;
      }
      
      public function getSkillVo(param1:int) : PetSkillVo
      {
         for each(var _loc2_:PetSkillVo in petSkillVos)
         {
            if(_loc2_.skillId == param1)
            {
               return _loc2_;
            }
         }
         return null;
      }
      
      public function addExp(param1:int) : void
      {
         if(petItemVo)
         {
            petItemVo.petEXP += param1;
         }
      }
      
      public function updateItem(param1:Object, param2:String = null) : void
      {
         petItemVo = new PetItemVo();
         petItemVo.buildFromObject(param1);
         param1 = petItemVo.cloneToObject();
         updateUserVo(param1,param2);
      }
      
      private function updateUserVo(param1:Object, param2:String = null) : void
      {
         if(_horseUserVo && _horseUserVo.isInHeti)
         {
            return;
         }
         var _loc3_:PetConfigVO = ItemVoManager.getIns().getConfigVoById(param1.id) as PetConfigVO;
         var _loc4_:Boolean = _loc3_.switchId > 0 || _loc3_.hetiId > 0;
         var _loc5_:int = _loc3_.switchId > 0 ? _loc3_.switchId : _loc3_.hetiId;
         if(petItemVo.facadeId <= 0)
         {
            petItemVo.facades[_loc3_.originalFacadeId] = 1;
            petItemVo.facadeId = _loc3_.originalFacadeId;
         }
         if(_loc3_.type == 1)
         {
            if(_petUserVo)
            {
               param1.charId = param1.id;
               if(param1.id != _petUserVo.charId)
               {
                  _petUserVo.configVo = ManModelManager.getIns().getManById(param1.charId,true);
                  _petUserVo.onChangeCharId();
                  _petUserVo.setZero();
                  UserModelManager.getIns().updateUserVoByObject(param1,_petUserVo,"pet");
                  if(param2 == "AC_upgrade")
                  {
                     if(_petUserVo.isDie == false)
                     {
                        _petUserVo.hp = _petUserVo.hpMax;
                     }
                  }
               }
               else
               {
                  _petUserVo.setZero();
                  UserModelManager.getIns().updateUserVoByObject(param1,_petUserVo,"pet",null,true);
                  if(param2 == "AC_upgrade")
                  {
                     if(_petUserVo.isDie == false)
                     {
                        _petUserVo.hp = _petUserVo.hpMax;
                     }
                  }
               }
            }
            if(_loc4_ && param2 == "AC_evolve")
            {
               if(!_horseUserVo)
               {
                  param1.charId = _loc5_;
                  _horseUserVo = UserModelManager.getIns().BuildUserVoByObject(param1,1,0,"pet",1,"horse") as PetUserVO;
                  this.setHorseUservo(_horseUserVo);
                  PetModelManamger.getIns().addPet(_horseUserVo);
                  _horseUserVo.petUserVo = petUserVo;
                  petUserVo.horseUserVo = _horseUserVo;
               }
            }
            if(_loc4_ && _horseUserVo)
            {
               param1.charId = _loc5_;
               _horseUserVo.setZero();
               UserModelManager.getIns().updateUserVoByObject(param1,_horseUserVo,"horse",param2);
               if(param2 == "AC_upgrade")
               {
                  if(_horseUserVo.isDie == false)
                  {
                     _horseUserVo.hp = _horseUserVo.hpMax;
                  }
               }
            }
         }
         else
         {
            if(_horseUserVo)
            {
               param1.charId = param1.id;
               _horseUserVo.setZero();
               UserModelManager.getIns().updateUserVoByObject(param1,_horseUserVo,"horse",param2);
               if(param2 == "AC_upgrade")
               {
                  if(_horseUserVo.isDie == false)
                  {
                     _horseUserVo.hp = _horseUserVo.hpMax;
                  }
               }
            }
            else
            {
               param1.charId = param1.id;
               _horseUserVo = UserModelManager.getIns().BuildUserVoByObject(param1,1,0,"pet",1,"horse") as PetUserVO;
            }
            if(_loc4_ && _petUserVo)
            {
               param1.charId = _loc5_;
               UserModelManager.getIns().updateUserVoByObject(param1,_petUserVo,"pet",param2);
               if(param2 == "AC_upgrade")
               {
                  if(_petUserVo.isDie == false)
                  {
                     _petUserVo.hp = _petUserVo.hpMax;
                  }
               }
            }
         }
      }
      
      public function setPetUservo(param1:PetUserVO) : void
      {
         _petUserVo = param1;
      }
      
      public function setHorseUservo(param1:PetUserVO) : void
      {
         _horseUserVo = param1;
      }
      
      public function get uservo() : PetUserVO
      {
         if(isPet)
         {
            return _petUserVo;
         }
         return _horseUserVo;
      }
      
      public function get petUserVo() : PetUserVO
      {
         return _petUserVo;
      }
      
      public function get equipment() : Equipment
      {
         return uservo.equipments;
      }
      
      public function get configVo() : PetConfigVO
      {
         return ItemVoManager.getIns().getConfigVoById(petItemVo.id) as PetConfigVO;
      }
      
      public function get isPet() : Boolean
      {
         return configVo.type == 1;
      }
      
      public function get isSwitch() : Boolean
      {
         return petItemVo.switchAble != 0;
      }
      
      public function get fightPower() : Number
      {
         return petItemVo.fightPower;
      }
      
      public function get isFight() : Boolean
      {
         return petItemVo.isFight;
      }
      
      public function get isArearPk() : int
      {
         return isFight ? 2 : (petItemVo.isTeam ? 0 : 1);
      }
      
      public function setPetFightStatus(param1:int) : void
      {
         petItemVo.fightStatus = param1;
         fightStatus = param1;
         if(_petUserVo)
         {
            _petUserVo.fightStatus = param1;
         }
         if(_horseUserVo)
         {
            _horseUserVo.fightStatus = param1;
         }
      }
      
      public function get resourceId() : int
      {
         var _loc2_:PetFacadeVo = null;
         var _loc1_:int = -1;
         if(petItemVo.facadeId > 0 && petItemVo.showFace == 1)
         {
            _loc2_ = Unify.vo(petItemVo.facadeId,"PetFacade") as PetFacadeVo;
            if(isPet)
            {
               _loc1_ = petItemVo.sex == 1 ? _loc2_.petResource_male : _loc2_.petResource_female;
            }
            else
            {
               _loc1_ = petItemVo.sex == 1 ? _loc2_.horseResource_male : _loc2_.horseResource_female;
            }
         }
         else
         {
            _loc1_ = petItemVo.sex == 1 ? configVo.resource_male : configVo.resource_female;
         }
         return _loc1_;
      }
      
      public function getResourceId(param1:Boolean) : int
      {
         var _loc4_:PetFacadeVo = null;
         var _loc3_:PetConfigVO = null;
         var _loc2_:int = -1;
         if(petItemVo.facadeId > 0 && petItemVo.showFace == 1)
         {
            _loc4_ = Unify.vo(petItemVo.facadeId,"PetFacade") as PetFacadeVo;
            if(param1 || isPet)
            {
               _loc2_ = petItemVo.sex == 1 ? _loc4_.petResource_male : _loc4_.petResource_female;
            }
            else
            {
               _loc2_ = petItemVo.sex == 1 ? _loc4_.horseResource_male : _loc4_.horseResource_female;
            }
         }
         else
         {
            _loc2_ = petItemVo.sex == 1 ? configVo.resource_male : configVo.resource_female;
            if(param1)
            {
               if(!isPet)
               {
                  _loc3_ = this.petUserVo.configVo as PetConfigVO;
                  _loc2_ = petItemVo.sex == 1 ? _loc3_.resource_male : _loc3_.resource_female;
               }
            }
         }
         return _loc2_;
      }
   }
}

