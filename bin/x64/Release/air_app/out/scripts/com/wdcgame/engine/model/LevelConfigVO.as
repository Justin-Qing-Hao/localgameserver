package com.wdcgame.engine.model
{
   import com.wdcgame.engine.error.NullError;
   import com.wdcgame.engine.managers.LevelModelManager;
   import com.wdcgame.utils.VoBasic;
   import models.configs.CommonConfig;
   
   public class LevelConfigVO extends VoBasic
   {
      
      public static const NEW_PLAYER:int = 1002;
      
      public var mapURL:String;
      
      public var mapsURL:Array;
      
      public var swfURL:String;
      
      private var _screenStart:Vector.<ScreenRangeConfigVO>;
      
      public var avgClearTime:int;
      
      private var _isNewPlayer:Boolean;
      
      public var isCatch:Boolean;
      
      public var copyId:int;
      
      public var maxMonster:int;
      
      public var clearType:int;
      
      public var bossId:int;
      
      public var resourceId:int;
      
      private var _resurrectionPoints:Vector.<ResurrectionPoint>;
      
      private var _itemIds:Vector.<int>;
      
      public var order:int;
      
      public var showItemId:String;
      
      public var closeType:int;
      
      private var _isTownCity:Boolean;
      
      public var enabledToolBottom:Boolean;
      
      private var _showItemIds:Vector.<Number>;
      
      public var preloadMonsterRes:Object;
      
      public var bagLimit:String;
      
      public var dropId:String;
      
      public var dropIdBagLimit:String;
      
      public var fixPos:String;
      
      private var _limitObj:Array;
      
      public var canNotCarryItemIds:Array;
      
      public var isEnd:int;
      
      public var countdownMode:int;
      
      public var otherData:uint;
      
      public var shareScreen:Boolean;
      
      private var cfg:Object;
      
      public var isShowWifi:int;
      
      public var _custom:Object;
      
      public var canRetry:Boolean = true;
      
      public function LevelConfigVO()
      {
         super();
      }
      
      public function get id() : int
      {
         return this.cfg.id;
      }
      
      public function get type() : int
      {
         return this.cfg.type;
      }
      
      public function get name() : String
      {
         return this.cfg.name;
      }
      
      public function get monsterID() : Array
      {
         if(!this.cfg.monsterID)
         {
            return [];
         }
         return String(this.cfg.monsterID).split(";");
      }
      
      public function get rewardId() : int
      {
         return this.cfg.rewardId;
      }
      
      public function get prevId() : String
      {
         return this.cfg.prevId;
      }
      
      public function get needLevel() : int
      {
         return this.cfg.needLevel;
      }
      
      public function get screenStart() : Vector.<ScreenRangeConfigVO>
      {
         return _screenStart;
      }
      
      public function add_screenStart(param1:ScreenRangeConfigVO) : void
      {
         if(!_screenStart)
         {
            _screenStart = new Vector.<ScreenRangeConfigVO>();
         }
         _screenStart.push(param1);
      }
      
      public function get dailyCountMax() : int
      {
         return this.cfg.dailyCountMax;
      }
      
      public function get width() : Number
      {
         return this.cfg.width;
      }
      
      public function get height() : Number
      {
         return this.cfg.height;
      }
      
      public function get nextId() : int
      {
         return this.cfg.nextId;
      }
      
      public function get finishBId() : int
      {
         return this.cfg.finishBId;
      }
      
      public function get replayBId() : int
      {
         return this.cfg.replayBId;
      }
      
      public function get fromId() : int
      {
         return this.cfg.fromId;
      }
      
      public function get resurrection() : int
      {
         return this.cfg.resurrection;
      }
      
      public function get resurrectionPoints() : Vector.<ResurrectionPoint>
      {
         return _resurrectionPoints;
      }
      
      public function add_resurrectionPoints(param1:ResurrectionPoint) : void
      {
         if(!_resurrectionPoints)
         {
            _resurrectionPoints = new Vector.<ResurrectionPoint>();
         }
         _resurrectionPoints.push(param1);
      }
      
      public function get freeResurrection() : int
      {
         return this.cfg.freeResurrection;
      }
      
      public function get canVipResurrection() : Boolean
      {
         return this.cfg.canVipResurrection == 1;
      }
      
      public function get itemIds() : Vector.<int>
      {
         var _loc1_:Array = null;
         var _loc2_:int = 0;
         if(!this.cfg.itemIds)
         {
            return null;
         }
         if(!_itemIds)
         {
            _itemIds = new Vector.<int>();
            _loc1_ = String(this.cfg.itemIds).split(";");
            _loc2_ = 0;
            while(_loc2_ < _loc1_.length)
            {
               _itemIds.push(_loc1_[_loc2_]);
               _loc2_++;
            }
         }
         return _itemIds;
      }
      
      public function get difficult() : int
      {
         return this.cfg.difficult;
      }
      
      public function get getStar() : int
      {
         return this.cfg.getStar;
      }
      
      public function get sceneId() : int
      {
         return this.cfg.sceneId;
      }
      
      public function get teamMinNum() : int
      {
         return this.cfg.teamMinNum;
      }
      
      public function get teamMaxNum() : int
      {
         return this.cfg.teamMaxNum;
      }
      
      public function get powerMin() : int
      {
         return this.cfg.powerMin;
      }
      
      public function get powerMin2() : int
      {
         return this.cfg.powerMin2;
      }
      
      public function get fixedAttribute() : Boolean
      {
         return this.cfg.fixedAttribute == 1;
      }
      
      public function get fixedUserAttribute() : Boolean
      {
         return this.cfg.fixedUserAttribute == 1;
      }
      
      public function get isTryPlay() : Boolean
      {
         return this.id == 2100101;
      }
      
      public function get bindUserKeyboard() : Boolean
      {
         return this.cfg.bindUserKeyboard == 1;
      }
      
      public function get isShowList() : Boolean
      {
         return this.cfg.isShowList == 1;
      }
      
      public function get icon() : String
      {
         return this.cfg.icon;
      }
      
      public function get consume_type() : String
      {
         return this.cfg.consume_type;
      }
      
      public function get consume_subType() : String
      {
         return this.cfg.consume_subType;
      }
      
      public function get consume_count() : String
      {
         return this.cfg.consume_count;
      }
      
      public function get showItemIds() : Vector.<Number>
      {
         var _loc1_:Array = null;
         var _loc2_:int = 0;
         if(!_showItemIds)
         {
            _showItemIds = new Vector.<Number>();
            _loc1_ = String(this.cfg.showItemIds).split(";");
            _loc2_ = 0;
            while(_loc2_ < _loc1_.length)
            {
               _showItemIds.push(_loc1_[_loc2_]);
               _loc2_++;
            }
         }
         return _showItemIds;
      }
      
      public function get inheritPrevPlayerProperty() : Boolean
      {
         return this.cfg.inheritPrevPlayerProperty;
      }
      
      public function get inheritPrevPlayerXP() : Boolean
      {
         return this.cfg.inheritPrevPlayerXP;
      }
      
      public function get videoRole() : String
      {
         return this.cfg.videoRole;
      }
      
      public function get completeTime() : int
      {
         return this.cfg.completeTime;
      }
      
      public function get closeSkills() : Array
      {
         if(!this.cfg.closeSkills)
         {
            return null;
         }
         return String(this.cfg.closeSkills).split(";");
      }
      
      public function get closePet() : Boolean
      {
         return this.cfg.closePet == 1;
      }
      
      public function get closeMagicWeapon() : Boolean
      {
         return this.cfg.closeMagicWeapon == 1;
      }
      
      public function get vipCountMax() : String
      {
         return this.cfg.vipCountMax;
      }
      
      public function get canCarryItemIds() : Array
      {
         if(!this.cfg.canCarryItemIds)
         {
            return [];
         }
         return this.cfg.canCarryItemIds.split(";");
      }
      
      public function get autoTakeItemIds() : Array
      {
         return String(this.cfg.autoTakeItemIds).split(";");
      }
      
      public function get canTakeItem() : Boolean
      {
         return this.cfg.canTakeItem == 1;
      }
      
      public function get canTakeMonsterCard() : Boolean
      {
         return this.cfg.canTakeMonsterCard == 1;
      }
      
      public function get enableSceneBuff() : Boolean
      {
         return this.cfg.enableSceneBuff;
      }
      
      public function get closeFairy() : Boolean
      {
         return this.cfg.closeFairy == 1;
      }
      
      public function get closeWeaponSpirit() : Boolean
      {
         return this.cfg.closeWeaponSpirit == 1;
      }
      
      public function get countdown() : int
      {
         return this.cfg.countdown;
      }
      
      public function get fightPowerRevised() : Boolean
      {
         return this.cfg.fightPowerRevised == 1;
      }
      
      public function set closeRoleAllSkill(param1:Boolean) : void
      {
         this.cfg.closeRoleAllSkill = param1;
      }
      
      public function get closeRoleAllSkill() : Boolean
      {
         return this.cfg.closeRoleAllSkill;
      }
      
      public function get closeRoleSkill() : Boolean
      {
         if(this.cfg.closeRoleAllSkill)
         {
            return true;
         }
         return this.cfg.closeRoleSkill == 1;
      }
      
      public function get canTakeMaster() : Boolean
      {
         return this.cfg.canTakeMaster == 1;
      }
      
      public function get canReviveAuto() : Boolean
      {
         return this.cfg.canReviveAuto == 1;
      }
      
      public function get personalView() : Boolean
      {
         return this.cfg.personalView == 1;
      }
      
      public function get cameraFollow() : Boolean
      {
         return this.cfg.cameraFollow == 1;
      }
      
      public function get showRoleArrow() : Boolean
      {
         return this.cfg.showRoleArrow == 1;
      }
      
      public function get battleBuffs() : Array
      {
         if(!this.cfg.battleBuffs)
         {
            return null;
         }
         return String(this.cfg.battleBuffs).split(";");
      }
      
      public function get canTakePetBadge() : Boolean
      {
         return this.cfg.canTakePetBadge == 1;
      }
      
      public function get treasureShareId() : int
      {
         return this.cfg.treasureShareId;
      }
      
      public function get canTakeWingSkill() : Boolean
      {
         return this.cfg.canTakeWingSkill == 1;
      }
      
      public function get isNewPlayer() : Boolean
      {
         _isNewPlayer = id == 1001;
         return _isNewPlayer;
      }
      
      public function set isNewPlayer(param1:Boolean) : void
      {
         _isNewPlayer = param1;
      }
      
      public function get isTownCity() : Boolean
      {
         _isTownCity = id == 2001;
         return _isTownCity;
      }
      
      public function set isTownCity(param1:Boolean) : void
      {
         _isTownCity = param1;
      }
      
      public function getResurrectionPoint(param1:int) : ResurrectionPoint
      {
         var _loc2_:int = 0;
         if(!resurrectionPoints)
         {
            throw new NullError("没有复活点！");
         }
         _loc2_ = 0;
         while(_loc2_ < resurrectionPoints.length)
         {
            if(ResurrectionPoint(resurrectionPoints[_loc2_]).screen == param1)
            {
               return resurrectionPoints[_loc2_] as ResurrectionPoint;
            }
            _loc2_++;
         }
         if(resurrectionPoints.length == 1)
         {
            return resurrectionPoints[0] as ResurrectionPoint;
         }
         return null;
      }
      
      public function removeResurrectionPoint(param1:String) : void
      {
         var _loc3_:int = 0;
         var _loc2_:ResurrectionPoint = null;
         if(!resurrectionPoints)
         {
            throw new NullError("没有复活点！");
         }
         _loc3_ = 0;
         while(_loc3_ < resurrectionPoints.length)
         {
            _loc2_ = ResurrectionPoint(resurrectionPoints[_loc3_]);
            if(_loc2_.name == param1)
            {
               resurrectionPoints.splice(_loc3_,1);
               trace("removeResurrectionPoint删除了=",param1);
               break;
            }
            _loc3_++;
         }
      }
      
      public function getCanEnter(param1:Boolean) : Boolean
      {
         return true;
      }
      
      override public function buildFromObject(param1:Object) : void
      {
         this.cfg = param1;
         super.buildFromObject(param1);
         if(param1.preloadMonsterRes != null && param1.preloadMonsterRes != "")
         {
            this.preloadMonsterRes = JSON.parse(param1.preloadMonsterRes);
         }
         if(param1.custom != null && param1.custom != "")
         {
            this._custom = JSON.parse(param1.custom).s;
         }
         if(!_custom)
         {
            this._custom = {};
         }
         if(param1.id == 1000)
         {
            param1;
         }
         this.mapsURL = null;
         if(param1.hasOwnProperty("mapsURL") && param1.mapsURL != null && param1.mapsURL != "")
         {
            this.mapsURL = String(param1.mapsURL).split(";");
         }
      }
      
      public function HasbagLimit() : Boolean
      {
         if(this.bagLimit == null)
         {
            return false;
         }
         if(this.bagLimit == "")
         {
            return false;
         }
         return true;
      }
      
      public function getbagLimit() : Object
      {
         var _loc2_:Array = null;
         var _loc1_:Array = null;
         if(!_limitObj)
         {
            _loc2_ = this.bagLimit.split(";");
            _loc1_ = [];
            if(_loc2_[0] > 0)
            {
               _loc1_.push({
                  "name":"装备",
                  "type":"equipment",
                  "needNum":_loc2_[0]
               });
            }
            if(_loc2_[1] > 0)
            {
               _loc1_.push({
                  "name":"材料",
                  "type":"item common",
                  "needNum":_loc2_[1]
               });
            }
            if(_loc2_[2] > 0)
            {
               _loc1_.push({
                  "name":"消耗品",
                  "type":"item use",
                  "needNum":_loc2_[2]
               });
            }
            if(_loc2_[3] > 0)
            {
               _loc1_.push({
                  "name":"时装",
                  "type":"fashion",
                  "needNum":_loc2_[3]
               });
            }
            _limitObj = _loc1_;
         }
         return _limitObj;
      }
      
      public function get isTown() : Boolean
      {
         var _loc1_:Boolean = false;
         var _loc2_:SceneConfigVO = LevelModelManager.getIns().getSceneConfigVo(this.sceneId);
         if(_loc2_ && (_loc2_.outside == 1 || isTownCity))
         {
            _loc1_ = true;
         }
         return _loc1_;
      }
      
      public function isFu() : Boolean
      {
         return id == 200101;
      }
      
      public function isLu() : Boolean
      {
         return id == 200201;
      }
      
      public function isShou() : Boolean
      {
         return id == 200301;
      }
      
      public function isQc() : Boolean
      {
         return id == 50010;
      }
      
      public function isXzQc() : Boolean
      {
         return id == 50080;
      }
      
      public function isPk() : Boolean
      {
         return id == 50020;
      }
      
      public function isPetPk() : Boolean
      {
         return id == 50030;
      }
      
      public function isPetLeiTai() : Boolean
      {
         return id == 50070;
      }
      
      public function isWorldBoss() : Boolean
      {
         return id >= 1300101 && id <= 1301299;
      }
      
      public function isUnionBoss() : Boolean
      {
         return id >= 800101 && id <= 800190;
      }
      
      public function isUnionBossWait() : Boolean
      {
         return id == 800100;
      }
      
      public function isPvP() : Boolean
      {
         var _loc2_:int = 0;
         if(!CommonConfig.pvpDungeonIdArr)
         {
            CommonConfig.pvpDungeonIdArr = CommonConfig.pvpDungeonId.split(";");
            _loc2_ = 0;
            while(_loc2_ < CommonConfig.pvpDungeonIdArr.length)
            {
               CommonConfig.pvpDungeonIdArr[_loc2_] = int(CommonConfig.pvpDungeonIdArr[_loc2_]);
               _loc2_++;
            }
         }
         var _loc1_:Array = CommonConfig.pvpDungeonIdArr;
         return CommonConfig.pvpDungeonIdArr.indexOf(this.id) > -1;
      }
      
      public function isPetTower() : Boolean
      {
         return id >= 900101 && id <= 900112;
      }
      
      public function isTongTian() : Boolean
      {
         return id == 1100101;
      }
      
      public function isPvP2() : Boolean
      {
         return id == 50060;
      }
      
      public function isQc2() : Boolean
      {
         return id == 50050;
      }
      
      public function isTeacher() : Boolean
      {
         return id >= 1200101 && id <= 1200200;
      }
      
      public function isTeamThree() : Boolean
      {
         return id >= 1400101 && id <= 1400121;
      }
      
      public function isSingleThree() : Boolean
      {
         return id >= 1410101 && id <= 1410121;
      }
      
      public function isHalo() : Boolean
      {
         return type == 11;
      }
      
      public function isNewSkyTree() : Boolean
      {
         return type == 12;
      }
      
      public function isChapter() : Boolean
      {
         return type == 13;
      }
      
      public function isMutilGm() : Boolean
      {
         return id == 500120;
      }
      
      public function isPetForest() : Boolean
      {
         return id == 300000;
      }
      
      public function isPetForest_Level() : Boolean
      {
         return mapURL.indexOf("beast_") == 0;
      }
      
      public function isRelic() : Boolean
      {
         return type == 14;
      }
      
      public function isRoleTower() : Boolean
      {
         return type == 15;
      }
      
      public function islh() : Boolean
      {
         return type == 16;
      }
      
      public function isUnionWar() : Boolean
      {
         return type == 17;
      }
      
      public function isPetBrawl() : Boolean
      {
         return id == 2000101 || id == 2000201;
      }
      
      public function isHetiBattle() : Boolean
      {
         return id == 500141 || id == 500142;
      }
   }
}

