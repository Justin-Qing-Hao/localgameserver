package com.ywxgame.models.manager
{
   import com.wdcgame.frame.ApplicationFacade;
   import com.wdcgame.utils.Singleton;
   import localfix.LocalPetTrialUI;
   import models.managers.CommandModelManager;
   import models.managers.UserModelManager;
   import models.vo.RequestVO;
   import models.vo.module.ItemVoManager;
   import models.vo.pet.PetChallengDungeonVo;
   import models.vo.pet.PetChallengeLayerVo;
   import models.vo.pet.PetInfoVo;
   import models.vo.pet.PetItemVo;
   import modules.utils.Unify;
   
   public class PetTowerManager extends Singleton
   {
      
      public static const TOTAL_LEVEL:int = 6;
      
      private var petDungeonTeam:Object;
      
      private var petDungeonSetting:Object;
      
      private var dungeonHistory:Object = {};
      
      private var allLevelVos:Array = [];
      
      private var allLayerVos:Array = [];
      
      private var currLevelVos:Array = [];
      
      private var _currLayer:int = 1;
      
      private var _currentFightLevelVo:PetChallengDungeonVo;
      
      public function PetTowerManager()
      {
         super();
      }
      
      public static function getIns() : PetTowerManager
      {
         return Singleton.getIns(PetTowerManager);
      }
      
      public function get currentFightLevelVo() : PetChallengDungeonVo
      {
         return _currentFightLevelVo;
      }
      
      public function setCurrentFightLevelVo(param1:PetChallengDungeonVo) : void
      {
         this._currentFightLevelVo = param1;
      }
      
      public function initData(param1:Object) : void
      {
         petDungeonTeam = param1.petDungeonTeam;
         this.updatePetDungeonSetting(param1);
         allLevelVos = ItemVoManager.getIns().getConfigVosByKey("PetChallengDungeon");
         allLayerVos = ItemVoManager.getIns().getConfigVosByKey("PetChallengeLayer");
         this.setPetTeam(true);
      }
      
      public function updatePetDungeonSetting(param1:Object) : void
      {
         param1 = LocalPetTrialUI.settingInput(param1);
         if(param1.petDungeonSetting)
         {
            if(param1.give)
            {
               Unify.sendNotification("CMD_GIVE_ITEM",param1);
            }
            dungeonHistory = {};
            currLayer = 1;
            petDungeonSetting = param1.petDungeonSetting;
            if(petDungeonSetting.hasOwnProperty("dungeonHistory"))
            {
               dungeonHistory = petDungeonSetting.dungeonHistory;
            }
            if(petDungeonSetting.hasOwnProperty("layerId"))
            {
               currLayer = petDungeonSetting.layerId;
            }
            UserModelManager.getIns().getCurretPlayerInfo().trialStone = petDungeonSetting.trialStone || 0;
         }
      }
      
      public function updateTeam(param1:Object) : void
      {
         this.setPetTeam(false);
         petDungeonTeam = param1.pets;
         PetHorseManager.getIns().setPetDungeonTeam(petDungeonTeam);
         this.setPetTeam(true);
      }
      
      private function setPetTeam(param1:Boolean) : void
      {
         var _loc3_:PetItemVo = null;
         for each(var _loc2_:String in petDungeonTeam)
         {
            if(_loc2_ != "-1")
            {
               _loc3_ = PetHorseManager.getIns().getPetItemVoByEntityId(_loc2_);
               if(_loc3_)
               {
                  _loc3_.isPTTeam = param1;
               }
            }
         }
      }
      
      public function get petTeams() : Array
      {
         var _loc2_:Array = [];
         for each(var _loc1_:String in petDungeonTeam)
         {
            _loc2_.push(PetHorseManager.getIns().getPetInfoVoByEntityId(_loc1_));
         }
         return _loc2_;
      }
      
      public function get hasPetFight() : Boolean
      {
         var _loc3_:int = 0;
         var _loc2_:Array = petTeams;
         var _loc1_:int = 0;
         _loc3_ = 0;
         while(_loc3_ < _loc2_.length)
         {
            if(_loc2_[_loc3_] != null)
            {
               _loc1_++;
            }
            _loc3_++;
         }
         return _loc1_ > 0;
      }
      
      public function get currLayer() : int
      {
         return _currLayer;
      }
      
      public function set currLayer(param1:int) : void
      {
         currLevelVos.length = 0;
         _currLayer = param1;
      }
      
      public function get currLevelConfigs() : Array
      {
         var _loc6_:int = 0;
         var _loc5_:PetChallengDungeonVo = null;
         var _loc4_:Array = null;
         var _loc1_:int = 0;
         var _loc3_:String = null;
         var _loc2_:Array = null;
         if(currLevelVos.length == 0)
         {
            _loc6_ = 0;
            while(_loc6_ < allLevelVos.length)
            {
               _loc5_ = allLevelVos[_loc6_];
               if(_loc5_.layerId == currLayer)
               {
                  _loc4_ = _loc5_.monsterId.split(";");
                  _loc1_ = Math.floor(Math.random() * _loc4_.length);
                  _loc3_ = _loc4_[_loc1_];
                  _loc5_.monsterIds = _loc3_.split(",");
                  if(_loc5_.elfid)
                  {
                     _loc2_ = _loc5_.elfid.split(";");
                     _loc3_ = _loc2_[_loc1_];
                     _loc5_.elfIds = _loc3_.split(",");
                  }
                  currLevelVos.push(_loc5_);
               }
               _loc6_++;
            }
            Unify.arraySortByParam(currLevelVos,"id");
         }
         return LocalPetTrialUI.choices(currLevelVos);
      }
      
      public function getCurrLayerVo(param1:int = -1) : PetChallengeLayerVo
      {
         var _loc3_:int = 0;
         var _loc2_:PetChallengeLayerVo = null;
         if(param1 == -1)
         {
            param1 = currLayer;
         }
         _loc3_ = 0;
         while(_loc3_ < allLayerVos.length)
         {
            _loc2_ = allLayerVos[_loc3_];
            if(param1 == _loc2_.id)
            {
               return _loc2_;
            }
            _loc3_++;
         }
         return null;
      }
      
      public function get currLevelVo() : PetChallengDungeonVo
      {
         var _loc4_:int = 0;
         var _loc3_:PetChallengDungeonVo = null;
         var _loc1_:int = 0;
         var _loc2_:Array = this.currLevelConfigs;
         if(Unify.objLength(dungeonHistory) > 0)
         {
            _loc4_ = 0;
            while(_loc4_ < _loc2_.length)
            {
               _loc3_ = _loc2_[_loc4_];
               if(this.isPassByLevel(_loc3_.prevId) && !this.isPassByLevel(_loc3_.nextId))
               {
                  _loc1_ = _loc4_;
                  _loc3_.isLastStage = _loc1_ + 1 == _loc2_.length;
               }
               _loc4_++;
            }
         }
         return _loc2_[_loc1_];
      }
      
      public function isPassByLevel(param1:int) : Boolean
      {
         var _loc3_:int = 0;
         for(var _loc2_:int in dungeonHistory)
         {
            if(param1 == _loc2_)
            {
               _loc3_ = int(dungeonHistory[_loc2_].dailyCnt);
               return _loc3_ > 0;
            }
         }
         return false;
      }
      
      public function get canGoNextLayer() : Boolean
      {
         var _loc4_:int = 0;
         var _loc3_:PetChallengDungeonVo = null;
         var _loc1_:int = 0;
         var _loc2_:Array = this.currLevelConfigs;
         _loc4_ = 0;
         while(_loc4_ < _loc2_.length)
         {
            _loc3_ = _loc2_[_loc4_];
            if(this.isPassByLevel(_loc3_.id))
            {
               _loc1_++;
            }
            _loc4_++;
         }
         return _loc1_ == 6;
      }
      
      public function get seed() : Number
      {
         var _loc2_:String = RecordUserManager.getIns().currentRecordVo._id;
         var _loc1_:Array = _loc2_.split("_r");
         return int(_loc1_[0]) + int(_loc1_[1]) + currLayer;
      }
      
      public function get random() : int
      {
         Unify.setRandomSeed(seed);
         var _loc1_:Number = Unify.getRandomBySeed() * 100;
         return int(_loc1_);
      }
      
      public function startFight(param1:Object, param2:Function) : void
      {
         var param:Object;
         var cb:Function;
         var self:PetTowerManager;
         var route:String;
         var r:RequestVO;
         if(LocalPetTrialUI.isLocal())
         {
            LocalPetTrialUI.start(param1,param2,this.startFightBack);
            return;
         }
         param = param1;
         cb = param2;
         self = this;
         route = "scene.petHandler.beginChallengeDungeon";
         r = new RequestVO(route,param,null,function(param1:Object):void
         {
            if(param1.code == 200)
            {
               cb && cb();
               self.startFightBack(param1);
            }
         });
         r.loading = true;
         ApplicationFacade.getInstance().sendNotification("cmdRequestServer",r);
      }
      
      protected function startFightBack(param1:Object) : void
      {
         var _loc10_:int = 0;
         var _loc6_:Object = null;
         var _loc4_:* = undefined;
         var _loc9_:PetChallengDungeonVo = PetTowerManager.getIns().currLevelVo;
         PetTowerManager.getIns().setCurrentFightLevelVo(_loc9_);
         var _loc2_:int = _loc9_.dungeonId;
         var _loc8_:Array = _loc9_.monsterIds;
         var _loc11_:Array = [];
         var _loc5_:Array = _loc9_.elfIds;
         var _loc3_:Array = [];
         var _loc7_:Array = PetTowerManager.getIns().petTeams.concat();
         _loc10_ = 0;
         while(_loc10_ < _loc7_.length)
         {
            if(_loc7_[_loc10_])
            {
               _loc6_ = PetInfoVo(_loc7_[_loc10_]).petUserVo.cloneToObject();
               _loc6_.petPerks = PetInfoVo(_loc7_[_loc10_]).petItemVo.petPerks;
               _loc4_ = PetInfoVo(_loc7_[_loc10_]).petUserVo.equipments;
               _loc6_.equipments = _loc4_;
               _loc11_.push(_loc6_);
            }
            else
            {
               _loc11_.push(null);
            }
            _loc10_++;
         }
         _loc10_ = 0;
         while(_loc10_ < 3)
         {
            if(_loc10_ < _loc8_.length)
            {
               _loc11_.push(_loc8_[_loc10_]);
               _loc3_.push(_loc5_[_loc10_]);
            }
            else
            {
               _loc11_.push(null);
               _loc3_.push(null);
            }
            _loc10_++;
         }
         CommandModelManager.goToBattle(_loc2_,1,false,1,{"message":{
            "playerInfos":_loc11_,
            "elfInfos":_loc3_
         }});
      }
      
      public function startFightNext() : void
      {
         var _loc2_:PetChallengDungeonVo = PetTowerManager.getIns().currLevelVo;
         var _loc1_:int = _loc2_.id;
         startFight({"petDungeonId":_loc1_},null);
      }
   }
}

