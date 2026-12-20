package models.managers
{
   import com.wdcgame.engine.model.drops.DropParamBase;
   import com.wdcgame.frame.ApplicationFacade;
   import com.wdcgame.utils.ArrayUtils;
   import com.wdcgame.utils.SimpleTextLog;
   import com.wdcgame.utils.Singleton;
   import com.wdcgame.utils.Vector2D;
   import flash.geom.Point;
   import localfix.LocalDemonTowerUI;
   import models.proxys.DungeonTowerProxy;
   import models.vo.DropVO;
   import models.vo.DungeonTowerConfigVO;
   import models.vo.UserVO;
   import models.vo.module.DemonTowerChallengeVo;
   import models.vo.module.ItemVoManager;
   
   public class TowerModelManager extends Singleton
   {
      
      public static const MaxStage:int = 5;
      
      private var _bids:Array;
      
      private var response:Object;
      
      private var _tid:int;
      
      public var currDemonTowerConfig:DemonTowerChallengeVo;
      
      public var currDungeonTowerConfig:DungeonTowerConfigVO;
      
      private var _corrections:Array;
      
      private var _correction:Number;
      
      private var _monsterLevels:Array;
      
      private var _monsterLevel:int;
      
      private var _currDrops:Array;
      
      private var _boxData:Object;
      
      private var _tLevel:int = 1;
      
      private var _currInd:int = 0;
      
      public var type:int = 0;
      
      public function TowerModelManager()
      {
         super();
      }
      
      public static function getIns() : TowerModelManager
      {
         return Singleton.getIns(TowerModelManager);
      }
      
      public static function curr(param1:UserVO, param2:Number, param3:Number, param4:int) : void
      {
         var _loc6_:Number = param2 * param3;
         var _loc5_:Boolean = true;
         param1.fightPowerOld = param1.configVo.fightPower;
         if(_loc5_)
         {
            SimpleTextLog.getIns().log2("curr uvo.hpMax=" + param1.hpMax,_loc6_,param2,param3);
            param1.hpMax *= _loc6_;
            param1.mpMax *= _loc6_;
            param1.hit *= _loc6_;
            param1.phyDef *= _loc6_;
            param1.atk *= _loc6_;
            param1.reHP *= _loc6_;
            param1.reMP *= _loc6_;
            param1.dodge *= _loc6_;
            param1.critical *= _loc6_;
            param1.toughness *= _loc6_;
            param1.lucky *= _loc6_;
            param1.guardian *= _loc6_;
            param1.fightPower *= _loc6_;
            param1.fightPowerCorrection = param1.fightPower;
            SimpleTextLog.getIns().log2("curr uvo.atk=" + param1.atk);
         }
         param1.level = param4;
      }
      
      public function get currDrops() : Array
      {
         return _currDrops;
      }
      
      public function get currInd() : int
      {
         return _currInd;
      }
      
      public function get tLevel() : int
      {
         return _tLevel;
      }
      
      public function getTowerMode() : Object
      {
         if(!this.currDungeonTowerConfig)
         {
            return "";
         }
         return this.currDungeonTowerConfig.mode;
      }
      
      public function init(param1:int, param2:Array, param3:Object) : void
      {
         var _loc5_:DemonTowerChallengeVo = null;
         var _loc4_:Array = null;
         if(param1 == 0)
         {
            param1 = 1;
            _loc5_ = ItemVoManager.getIns().getConfigVoByProperty("id",1,"DemonTowerChallenge") as DemonTowerChallengeVo;
            _loc4_ = ArrayUtils.randArray(_loc5_.towerId_0);
            _loc4_.length = 4;
            _loc4_.push(_loc5_.towerId_4[0]);
            param2 = _loc4_;
         }
         this._tLevel = param1;
         this.currDemonTowerConfig = ItemVoManager.getIns().getConfigVoByProperty("id",param1,"DemonTowerChallenge") as DemonTowerChallengeVo;
         this._bids = param2;
         this._corrections = this.currDemonTowerConfig.correction.concat();
         this._monsterLevels = this.currDemonTowerConfig.towerMonsterLevel.concat();
         this.response = param3;
         this._currInd = 0;
         if(LocalDemonTowerUI.isLocal() && this._bids.length == 5)
         {
            this._tid = int(param2[4]);
            this.currDungeonTowerConfig = DungeonTowerProxy.getConfigById(this._tid);
            this._correction = Number(this._corrections[4]);
            this._monsterLevel = int(this._monsterLevels[4]);
            this._currInd = MaxStage;
            this._boxData = null;
            this._currDrops = null;
            LocalDemonTowerUI.clearSelection();
            CommandModelManager.goToBattle(this.currDungeonTowerConfig.dungeonID,1,false,1,null);
            return;
         }
         this.gotoNextBattle();
      }
      
      private function gotoNextBattle() : void
      {
         LocalDemonTowerUI.clearSelection();
         this._boxData = null;
         this._currDrops = null;
         this._tid = _bids.shift();
         this._correction = this._corrections.shift();
         this._currInd++;
         this._monsterLevel = this._monsterLevels.shift();
         this.currDungeonTowerConfig = DungeonTowerProxy.getConfigById(this._tid);
         var _loc1_:int = this.currDungeonTowerConfig.dungeonID;
         CommandModelManager.goToBattle(_loc1_,1,false,1,response);
      }
      
      public function toNext() : void
      {
         this.gotoNextBattle();
      }
      
      public function getCurrCorrection() : Number
      {
         if(isNaN(this._correction))
         {
            this._correction = 2;
         }
         return this._correction;
      }
      
      public function getCurrMonsterLevel() : int
      {
         if(this._monsterLevel == 0)
         {
            this._monsterLevel = 50;
         }
         return this._monsterLevel;
      }
      
      public function getCurrDrops() : Array
      {
         return this._currDrops;
      }
      
      public function addDrops(param1:Array) : void
      {
         this._currDrops = param1;
         if(this._boxData)
         {
            this.drop();
         }
      }
      
      public function onBoxDead(param1:Number, param2:Vector2D, param3:Point) : void
      {
         this._boxData = {
            "charId":param1,
            "pos":param2,
            "gloPoint":param3
         };
         if(_currDrops)
         {
            this.drop();
         }
      }
      
      private function drop() : void
      {
         var _loc3_:int = 0;
         _loc3_ = 0;
         var _loc2_:DropParamBase = null;
         _loc3_ = 0;
         while(_loc3_ < this._currDrops.length)
         {
            this._currDrops[_loc3_].monsterId = this._boxData.charId;
            _loc3_++;
         }
         BattleModelManager.getIns().buildDrops(this._currDrops);
         var _loc1_:Vector.<DropVO> = BattleModelManager.getIns().getDrop(this._boxData.charId);
         _loc1_;
         if(_loc1_ && _loc1_.length > 0)
         {
            _loc3_ = 0;
            while(_loc3_ < _loc1_.length)
            {
               _loc2_ = new DropParamBase(_loc1_[_loc3_],this._boxData.pos,this._boxData.gloPoint,UserModelManager.getIns().playerUserVo1.userId);
               ApplicationFacade.getInstance().sendNotification("cmdDropItem",_loc2_);
               _loc3_++;
            }
            _loc1_ = null;
         }
         this._currDrops = null;
         this._boxData = null;
      }
      
      public function testDrop() : void
      {
         var _loc3_:int = 0;
         _loc3_ = 0;
         var _loc2_:DropParamBase = null;
         this._currDrops = [{
            "subType":"210010002",
            "type":"rune",
            "count":1,
            "monsterId":8998
         },{
            "subType":"210020001",
            "type":"rune",
            "countk":1,
            "monsterId":8998
         }];
         BattleModelManager.getIns().buildDrops(this._currDrops);
         _loc3_ = 0;
         while(_loc3_ < this._currDrops.length)
         {
            this._currDrops[_loc3_].monsterId = 8998;
            _loc3_++;
         }
         BattleModelManager.getIns().buildDrops(this._currDrops);
         var _loc1_:Vector.<DropVO> = BattleModelManager.getIns().getDrop(8998);
         _loc1_;
         if(_loc1_ && _loc1_.length > 0)
         {
            _loc3_ = 0;
            while(_loc3_ < _loc1_.length)
            {
               _loc2_ = new DropParamBase(_loc1_[_loc3_],new Vector2D(400,400),new Point(400,400),UserModelManager.getIns().playerUserVo1.userId);
               ApplicationFacade.getInstance().sendNotification("cmdDropItem",_loc2_);
               _loc3_++;
            }
            _loc1_ = null;
         }
      }
   }
}

