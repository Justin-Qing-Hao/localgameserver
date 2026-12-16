package models.vo
{
   import com.wdcgame.engine.model.LevelConfigVO;
   import com.wdcgame.engine.model.LevelParam;
   import com.wdcgame.engine.model.UserVOBase;
   import models.configs.CardConfigVO;
   import models.managers.PetModelManamger;
   import models.managers.UserModelManager;
   import models.proxys.CardProxy;
   
   public class BattleLevelParam extends LevelParam
   {
      
      public var Lev:int;
      
      public var CostGem:uint;
      
      private var _myRand:int;
      
      public var ServerRand:int;
      
      private var _response:Object;
      
      public var isQc:Boolean;
      
      public var isXzQc:Boolean;
      
      public var isPK:Boolean;
      
      public var isPetPk:Boolean;
      
      private var _save:Object = {};
      
      public var cardUserData:Object;
      
      public var preloadMonsterIds:Array;
      
      public var preloadElfIds:Array;
      
      public var isPreview:Boolean;
      
      public var isMyCbw:Object;
      
      public var isPvP:Boolean;
      
      public var isPvP2:Boolean;
      
      public var isPvPRobot:Boolean;
      
      public var isPetTower:Boolean;
      
      public var isPvPVideo:Boolean;
      
      public var isTongTian:Boolean;
      
      public var readyData:Object;
      
      public var livePetNum:Array;
      
      public var isPetLeiTai:Boolean;
      
      public var isPetLeiTaiSee:Boolean;
      
      public var isPetBrawl:Boolean;
      
      public var isPetBrawlSee:Boolean;
      
      public var isSettle:Boolean;
      
      public var isLh:Boolean;
      
      public var enterSendServer:Object;
      
      private var _userObjects:Array;
      
      private var _manObjects:Array;
      
      private var _petFuluObjects:Object;
      
      public function BattleLevelParam(param1:LevelConfigVO, param2:int, param3:Boolean, param4:Boolean, param5:Object)
      {
         super(param1,param3,param4);
         this._response = param5;
         this.Lev = param2;
         this._myRand = Math.ceil(Math.random() * 10000);
      }
      
      public function get petFuluObjects() : Object
      {
         return _petFuluObjects;
      }
      
      public function get userObjects() : Array
      {
         return _userObjects;
      }
      
      public function get manObjects() : Array
      {
         return _manObjects;
      }
      
      public function get save() : Object
      {
         return _save;
      }
      
      public function get Response() : Object
      {
         return _response;
      }
      
      public function isTeacher(param1:Number) : Boolean
      {
         return Number(_response.message.parameter.creatorUid) == param1;
      }
      
      public function get MyRand() : int
      {
         return _myRand;
      }
      
      public function set MyRand(param1:int) : void
      {
         _myRand = param1;
      }
      
      public function get Pmode() : int
      {
         return isP2 ? 2 : 1;
      }
      
      override public function get isPmode2_1Join() : Boolean
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc1_:Boolean = isP2;
         if(_loc1_)
         {
            _loc2_ = 0;
            _loc3_ = 0;
            while(_loc3_ < this.users.length)
            {
               if(this.users[_loc3_] && this.users[_loc3_].isNotJoinBattle == false)
               {
                  _loc2_++;
               }
               _loc3_++;
            }
            _loc1_ = _loc2_ == 1;
         }
         return _loc1_;
      }
      
      override public function get isPmode2_2Join() : Boolean
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc1_:Boolean = isP2;
         if(_loc1_)
         {
            _loc2_ = 0;
            _loc3_ = 0;
            while(_loc3_ < this.users.length)
            {
               if(this.users[_loc3_] && this.users[_loc3_].isNotJoinBattle == false)
               {
                  _loc2_++;
               }
               _loc3_++;
            }
            _loc1_ = _loc2_ == 2;
         }
         return _loc1_;
      }
      
      override public function getAllUserReady() : Boolean
      {
         return super.getAllUserReady();
      }
      
      override protected function addPet(param1:UserVOBase, param2:Boolean, param3:Boolean = false) : void
      {
         var _loc9_:int = 0;
         var _loc8_:int = 0;
         var _loc6_:int = 0;
         var _loc4_:PetUserVO = PetModelManamger.getIns().getMyFight(param1.ps);
         var _loc5_:Vector.<PetUserVO> = PetModelManamger.getIns().getMyPets();
         var _loc7_:Array = [];
         _loc9_ = 0;
         while(_loc9_ < _loc5_.length)
         {
            _loc8_ = 0;
            _loc6_ = 0;
            if(param3)
            {
               if(_loc4_)
               {
                  _loc8_ = _loc4_.xp;
                  if(_loc4_.horseUserVo)
                  {
                     _loc6_ = _loc4_.horseUserVo.xp;
                  }
               }
            }
            if(_loc7_.indexOf(_loc5_[_loc9_]) < 0)
            {
            }
            _loc5_[_loc9_].Init();
            _loc5_[_loc9_].clearMaigcTrigger();
            if(_loc4_ && _loc4_ == _loc5_[_loc9_])
            {
               if(_loc4_.isUsingWuShuan)
               {
                  _loc4_.xp = 0;
               }
               if(param3)
               {
                  _loc4_.xp = _loc8_;
                  if(_loc4_.horseUserVo)
                  {
                     _loc4_.horseUserVo.xp = _loc6_;
                     _loc7_.push(_loc4_.horseUserVo);
                  }
               }
            }
            _loc9_++;
         }
         _loc7_.length = 0;
         _loc7_ = null;
      }
      
      override public function addMaster(param1:Object) : void
      {
         super.addMaster(param1);
         var _loc2_:UserVO = UserModelManager.getIns().BuildUserVoByObject(param1,1,param1.uid,"role",1,param1.name);
         this._masters.push(_loc2_);
      }
      
      public function SaveData(param1:Object) : void
      {
         if(!_save[param1.ps])
         {
            _save[param1.ps] = {};
         }
         save[param1.ps].hpMax = param1.hpMax;
         save[param1.ps].isNotJoinBattle = param1.isNotJoinBattle;
      }
      
      public function getCardMonsterData() : Object
      {
         var _loc3_:Array = null;
         var _loc4_:int = 0;
         var _loc2_:Object = null;
         var _loc1_:CardConfigVO = null;
         if(this.cardUserData)
         {
            _loc3_ = [];
            _loc4_ = 0;
            while(_loc4_ < this.cardUserData.userLayout.length)
            {
               _loc2_ = this.cardUserData.userLayout[_loc4_];
               _loc1_ = CardProxy.getConfigById(_loc2_.card);
               _loc3_.push({
                  "id":_loc2_.id,
                  "mid":_loc1_.relateMonsteId
               });
               _loc4_++;
            }
         }
         return _loc3_;
      }
      
      public function getCloseFairy() : Boolean
      {
         return this.Config.isShou();
      }
      
      public function addUserObject(param1:Object) : void
      {
         if(!_userObjects)
         {
            _userObjects = [];
         }
         _userObjects.push(param1);
      }
      
      public function addManObject(param1:Object) : void
      {
         if(!_manObjects)
         {
            _manObjects = [];
         }
         _manObjects.push(param1);
      }
      
      public function clearPetFuLu() : void
      {
         _petFuluObjects = {};
      }
      
      public function takePetFuLu(param1:*, param2:Object) : void
      {
         if(!_petFuluObjects)
         {
            _petFuluObjects = {};
         }
         if(param2 is Array)
         {
            _petFuluObjects[param1] = param2;
         }
         else if(typeof param2 == "number")
         {
            _petFuluObjects[param1] = [param2];
         }
      }
      
      public function addPetTianFu(param1:*, param2:Object) : void
      {
         if(!_petFuluObjects)
         {
            _petFuluObjects = {};
         }
         if(!_petFuluObjects[param1])
         {
            _petFuluObjects[param1] = [];
         }
         if(param2 is Array)
         {
            _petFuluObjects[param1] = _petFuluObjects[param1].concat(param2);
         }
         else if(typeof param2 == "number")
         {
            _petFuluObjects[param1].push(param2);
         }
      }
      
      public function clearMaster() : void
      {
         if(_masters)
         {
            _masters.length = 0;
         }
      }
   }
}

