package xingdou
{
   import com.wdcgame.engine.actions.man.ActionState;
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.error.NullError;
   import com.wdcgame.engine.model.LevelConfigVO;
   import com.wdcgame.engine.model.TakeSkillParam;
   import com.wdcgame.engine.model.buff.BuffConfigVO;
   import com.wdcgame.engine.model.buff.BuffManager;
   import com.wdcgame.frame.ApplicationFacade;
   import com.wdcgame.utils.SimpleTextLog;
   import com.wdcgame.utils.Singleton;
   import com.ywxgame.models.manager.EveryWeekSetting;
   import controllers.LoadBattleMazeAssetCmd;
   import controllers.battle.ReviveMzePlayerCmd;
   import localfix.LocalStarMazeUI;
   import models.configs.CommonConfig;
   import models.managers.UserModelManager;
   import models.proxys.MazeDungeonProxy;
   import models.vo.MazeUserVO;
   import models.vo.RequestVO;
   import models.vo.UserVO;
   import models.vo.module.MazeDeployConfigVO;
   import models.vo.module.MazeGoodsConfigVO;
   import models.vo.module.MazePropConfigVO;
   import modules.utils.CreateComponent;
   import modules.utils.Unify;
   import prefabs.scripts.ManEntity;
   import xingdou.controls.MazeGotoBattleCmd;
   import xingdou.controls.MazeOpenBoxCmd;
   import xingdou.controls.MazeOpenShopCmd;
   import xingdou.controls.MazeOpenTextEventCmd;
   
   public class MazeDungeonManager extends Singleton
   {
      
      public static const NF_MazeDungeon_GO_TO:String = "NF_MazeDungeon_GO_TO";
      
      public static const mazenames:Array = ["MazeDeploy","MazeDungeon","MazeEvent","MazeEventType","MazeGenerate","MazeGoods","MazeProp","MazeReward","MazeShop","MazeRole"];
      
      private var _configs:Object = {};
      
      private var _mapData:Array;
      
      private var _eventData:Array;
      
      private var _pos:Object;
      
      private var _bag:Vector.<MazePropVO> = new Vector.<MazePropVO>();
      
      private var _coinCount:Number;
      
      private var _strength:Number;
      
      private var _currentNode:MazeNode;
      
      private var _createTime:Number;
      
      private var _serverTime:Number;
      
      public var career:int = 1;
      
      public var posHistory:Array = [];
      
      private var _users:Vector.<UserVO> = new Vector.<UserVO>();
      
      private var _chapterPassed:Boolean;
      
      private var _chapter:int;
      
      public function MazeDungeonManager()
      {
         var _loc4_:int = 0;
         var _loc3_:Array = null;
         super();
         var _loc2_:Array = mazenames;
         _loc4_ = 0;
         while(_loc4_ < _loc2_.length)
         {
            _loc3_ = MazeDungeonProxy.parseConfigsByName(_loc2_[_loc4_]);
            this._configs[_loc2_[_loc4_]] = _loc3_;
            _loc4_++;
         }
         var _loc1_:ApplicationFacade = ApplicationFacade.getInstance();
         _loc1_.registerCommand("cmdGotoNode",MazeDungeonGoToNodeCmd);
         _loc1_.registerCommand("CMD_MAZE_GOTO_BATTLE",MazeGotoBattleCmd);
         _loc1_.registerCommand("CMD_MAZE_OPEN_SHOP",MazeOpenShopCmd);
         _loc1_.registerCommand("CMD_MAZE_OPEN_BOX",MazeOpenBoxCmd);
         _loc1_.registerCommand("CMD_MAZE_OPEN_TEXT_EVET",MazeOpenTextEventCmd);
         _loc1_.registerCommand("CMD_LOAD_MAZE_BATTLE_ASSET",LoadBattleMazeAssetCmd);
         _loc1_.registerCommand("CMD_REVIVE_MAZE_PLAYER",ReviveMzePlayerCmd);
         "NF_UPDATE_COIN_STRENGTH";
         MazeGoodsConfigVO;
      }
      
      public static function getIns() : MazeDungeonManager
      {
         return Singleton.getIns(MazeDungeonManager);
      }
      
      public function get chapter() : int
      {
         return _chapter;
      }
      
      public function get chapterPassed() : Boolean
      {
         return _chapterPassed;
      }
      
      public function get currentNode() : MazeNode
      {
         return _currentNode;
      }
      
      public function set pos(param1:Object) : void
      {
         _pos = param1;
      }
      
      public function get users() : Vector.<UserVO>
      {
         return this._users;
      }
      
      public function get pos() : Object
      {
         return _pos;
      }
      
      public function get coinCount() : Number
      {
         return _coinCount;
      }
      
      public function get strength() : Number
      {
         return _strength;
      }
      
      public function get mapData() : Array
      {
         return _mapData;
      }
      
      public function GetDeployConfigById(param1:int) : MazeDeployConfigVO
      {
         var _loc3_:int = 0;
         var _loc2_:Array = this._configs[mazenames[0]];
         _loc3_ = 0;
         while(_loc3_ < _loc2_.length)
         {
            if(_loc2_[_loc3_].id == param1)
            {
               return _loc2_[_loc3_];
            }
            _loc3_++;
         }
         return null;
      }
      
      public function GetDeployConfig() : MazeDeployConfigVO
      {
         if(LocalStarMazeUI.isLocal())
         {
            return this.GetDeployConfigById(LocalStarMazeUI.chapter(this._chapter));
         }
         var _loc1_:Array = this._configs[mazenames[0]];
         return _loc1_[this._chapter - 1];
      }
      
      public function GetDeployConfigs() : Array
      {
         return this._configs[mazenames[0]];
      }
      
      public function GetDungeonConfigs() : Array
      {
         return this._configs[mazenames[1]];
      }
      
      public function GetEventConfigs() : Array
      {
         return this._configs[mazenames[2]];
      }
      
      public function GetEventTypeConfigs() : Array
      {
         return this._configs[mazenames[3]];
      }
      
      public function GetGenerateConfigs() : Array
      {
         return this._configs[mazenames[4]];
      }
      
      public function GetGoodsConfigs() : Array
      {
         return this._configs[mazenames[5]];
      }
      
      public function GetPropConfigs() : Array
      {
         return this._configs[mazenames[6]];
      }
      
      public function GetPropConfigById(param1:Number) : MazePropConfigVO
      {
         var _loc3_:int = 0;
         var _loc2_:Array = GetPropConfigs();
         _loc3_ = 0;
         while(_loc3_ < _loc2_.length)
         {
            if(MazePropConfigVO(_loc2_[_loc3_]).id == param1)
            {
               return _loc2_[_loc3_];
            }
            _loc3_++;
         }
         return null;
      }
      
      public function GetRewardConfigs() : Array
      {
         return this._configs[mazenames[7]];
      }
      
      public function GetShopConfigs() : Array
      {
         return this._configs[mazenames[8]];
      }
      
      public function Start() : void
      {
         LocalStarMazeUI.begin();
         _users.length = 0;
         this.GetMapData();
      }
      
      public function GetUserInfo() : void
      {
         var _loc4_:Number = NaN;
         var _loc5_:int = 0;
         if(_users && _users.length > 0)
         {
            return;
         }
         var _loc2_:UserVO = getP1(UserModelManager.getIns().playerUserVo1);
         if(_loc2_)
         {
            if(UserModelManager.CharIds[this.career].indexOf(_loc2_.charId) > -1)
            {
               _users.push(_loc2_);
            }
         }
         var _loc1_:UserVO = getP1(UserModelManager.getIns().playerUserVo2);
         if(_loc1_)
         {
            if(UserModelManager.CharIds[this.career].indexOf(_loc1_.charId) > -1)
            {
               _users.push(_loc1_);
            }
         }
         var _loc3_:Number = 1;
         _loc5_ = 0;
         while(_loc5_ < _users.length)
         {
            _loc2_ = _users[_loc5_];
            _loc4_ = Number(UserModelManager.getIns()["playerUserVo" + (_loc5_ + 1)].fightPower);
            SimpleTextLog.getIns().log("原始战力" + _loc4_,this.GetDeployConfig().MazeStandard);
            if(_loc4_ > this.GetDeployConfig().MazeStandard)
            {
               _loc4_ = (_loc4_ - this.GetDeployConfig().MazeStandard) / this.GetDeployConfig().MazePercentage;
               _loc3_ = 1 + Math.min(this.GetDeployConfig().MazeLimitPercentage,_loc4_);
               SimpleTextLog.getIns().log("修正=" + _loc3_,"p1.hpMax=" + _loc2_.hpMax);
               _loc2_.hpMax *= _loc3_;
               _loc2_.hpMax = int(_loc2_.hpMax);
               _loc2_.mpMax *= _loc3_;
               _loc2_.mpMax = int(_loc2_.mpMax);
               _loc2_.hit *= _loc3_;
               _loc2_.phyDef *= _loc3_;
               _loc2_.phyDef = int(_loc2_.phyDef);
               _loc2_.atk *= _loc3_;
               _loc2_.atk = int(_loc2_.atk);
               _loc2_.reHP *= _loc3_;
               _loc2_.reHP = _loc2_.reHP;
               _loc2_.reMP *= _loc3_;
               _loc2_.reMP = _loc2_.reMP;
               _loc2_.dodge *= _loc3_;
               _loc2_.critical *= _loc3_;
               _loc2_.toughness *= _loc3_;
               _loc2_.lucky *= _loc3_;
               _loc2_.guardian *= _loc3_;
               _loc2_.level = this.GetDeployConfig().roleLevel;
            }
            _loc2_.UpdateFightPower();
            _loc5_++;
         }
         this.onGetUserInfoComplete();
         MazeDungeonGoToNodeCmd.HasSend = false;
      }
      
      private function onGetUserInfoComplete() : void
      {
      }
      
      public function GetMapData() : void
      {
         this.Request("scene.mazeHandler.getMapData",null,onGetMapData);
      }
      
      private function onGetMapData(param1:Object) : void
      {
         var _loc3_:Object = null;
         var _loc2_:Object = null;
         var _loc6_:Object = null;
         SimpleTextLog.getIns().log2("onGetMapData=" + JSON.stringify(param1));
         _bag.length = 0;
         this._coinCount = 0;
         this._strength = 0;
         this.posHistory.length = 0;
         if(param1.hasOwnProperty("code") && param1.code == 200)
         {
            if(!param1.data)
            {
               CreateComponent.createAutoWarnBar("没有 .data");
               return;
            }
            ApplicationFacade.getInstance().removeMediator("MazeDungeonMapViewMediator");
            this.career = param1.data.career || Number(String(Unify.u1.charId).substr(3,1));
            this._mapData = param1.data.map;
            this._eventData = param1.data.event;
            this._createTime = param1.data.createTime;
            this._serverTime = param1.data.serverTime;
            this._chapter = param1.data.chapter;
            this._chapterPassed = param1.data.chapterPassed;
            this.GetUserInfo();
            if(param1.data.hasOwnProperty("pos"))
            {
               this._pos = param1.data.pos;
               if(this._pos)
               {
                  this._pos.status = param1.data.status;
               }
            }
            _loc3_ = {};
            if(param1.data.hasOwnProperty("mazeItem"))
            {
               _loc2_ = param1.data.mazeItem;
               _loc3_ = [];
               for each(var _loc4_:Object in _loc2_)
               {
                  _loc3_.push({
                     "subType":_loc4_.id,
                     "type":"mazeProp",
                     "count":_loc4_.count
                  });
               }
               this.Give({"give":_loc3_});
            }
            if(param1.data.hasOwnProperty("mazeBuff"))
            {
               _loc6_ = param1.data.mazeBuff;
               _loc3_ = [];
               for each(var _loc5_:Object in _loc6_)
               {
                  _loc3_.push({
                     "subType":_loc5_.id,
                     "type":"mazeProp",
                     "count":1,
                     "time":_loc5_.time
                  });
               }
               this.Give({"give":_loc3_});
            }
            if(param1.data.hasOwnProperty("posHistory"))
            {
               this.posHistory = param1.data.posHistory;
            }
            this.updateEqiupCD();
            ApplicationFacade.getInstance().sendNotification("NF_GET_MAP_DATA",{
               "map":this._mapData,
               "event":this._eventData,
               "pos":this._pos
            });
         }
         else
         {
            SimpleTextLog.getIns().log2("onGetMapData=null");
         }
      }
      
      public function updateEqiupCD() : void
      {
         var _loc6_:int = 0;
         var _loc1_:MazePropVO = null;
         var _loc2_:Array = null;
         var _loc4_:int = 0;
         var _loc5_:Object = null;
         var _loc3_:Vector.<MazePropVO> = this.GetEquipSkills();
         _loc6_ = 0;
         while(_loc6_ < _loc3_.length)
         {
            _loc1_ = _loc3_[_loc6_];
            if(_loc1_.config.param && _loc1_.config.param.hasOwnProperty("triggers"))
            {
               _loc2_ = _loc1_.config.param.triggers;
               _loc4_ = 0;
               while(_loc4_ < _loc2_.length)
               {
                  _loc5_ = _loc2_[_loc4_];
                  if(_loc5_.hasOwnProperty("cd"))
                  {
                     _loc5_.currCd = -100;
                  }
                  if(_loc5_.hasOwnProperty("triggerCount"))
                  {
                     _loc5_.triggerCount = 0;
                  }
                  _loc4_++;
               }
            }
            _loc6_++;
         }
      }
      
      public function Request(param1:String, param2:Object, param3:Function, param4:Function = null) : void
      {
         var _loc5_:RequestVO = new RequestVO(param1,param2,param4,param3);
         ApplicationFacade.getInstance().sendNotification("cmdRequestServer",_loc5_);
      }
      
      public function OnGoTo(param1:Object, param2:Object) : void
      {
      }
      
      public function SetCurrentNode(param1:MazeNode) : void
      {
         var _loc3_:int = 0;
         _currentNode = param1;
         var _loc2_:Boolean = false;
         _loc3_ = 0;
         while(_loc3_ < this.posHistory.length)
         {
            if(this.posHistory[_loc3_][0] == param1.rowNum && this.posHistory[_loc3_][1] == param1.index)
            {
               _loc2_ = true;
            }
            _loc3_++;
         }
         if(!_loc2_)
         {
            this.posHistory.push([param1.rowNum,param1.index]);
         }
      }
      
      public function Give(param1:Object) : void
      {
         if(LocalStarMazeUI.localReply(param1))
         {
            this._coinCount = Number(param1.localStarMaze.coin);
            this._strength = Number(param1.localStarMaze.strength);
            this._chapterPassed = Boolean(param1.localStarMaze.chapterPassed);
            this._pos = param1.localStarMaze.pos;
            LocalStarMazeUI.sync(param1,this._bag,this.updateProperty,this);
            return;
         }
         var _loc6_:Object = null;
         var _loc4_:int = 0;
         var _loc2_:MazePropConfigVO = null;
         var _loc5_:MazePropVO = null;
         var _loc3_:MazePropVO = null;
         _loc3_ = null;
         var _loc7_:int = 0;
         if(param1.give)
         {
            _loc7_ = 0;
            while(_loc7_ < param1.give.length)
            {
               _loc6_ = param1.give[_loc7_];
               if(_loc6_)
               {
                  _loc4_ = int(_loc6_.count);
                  while(_loc4_ > 0)
                  {
                     _loc5_ = new MazePropVO();
                     _loc5_.type = "mazeProp";
                     _loc5_.useCount = 0;
                     _loc5_.totalCount = 0;
                     _loc5_.amount = 1;
                     var _loc8_:* = _loc6_.type;
                     if("mazeProp" === _loc8_)
                     {
                        _loc2_ = this.GetPropConfigById(_loc6_.subType);
                        _loc5_.config = _loc2_;
                        _loc5_.totalCount = MazePropConfigVO(_loc2_).time;
                        if(_loc6_.hasOwnProperty("time"))
                        {
                           _loc5_.totalCount = _loc6_.time;
                        }
                        _loc3_ = null;
                        if(_loc2_.lvMax > 0)
                        {
                           _loc3_ = this.getMazePropVoByConfigById(_loc2_.id);
                        }
                        if(_loc3_ == null)
                        {
                           this._bag.push(_loc5_);
                        }
                        else
                        {
                           _loc3_.amount += 1;
                        }
                        if(_loc6_.subType == 100)
                        {
                           this._coinCount += _loc6_.count;
                           if(this._coinCount < 0)
                           {
                              this._coinCount = 0;
                           }
                           _loc5_.amount = _loc5_.totalCount = this._coinCount;
                           _loc4_ = 0;
                        }
                        else if(_loc6_.subType == 101)
                        {
                           this._strength += _loc6_.count;
                           _loc5_.amount = _loc5_.totalCount = this._strength;
                           _loc4_ = 0;
                        }
                     }
                     _loc4_--;
                  }
               }
               _loc7_++;
            }
         }
         _loc7_ = 0;
         if(param1.consume)
         {
            _loc7_ = 0;
            while(_loc7_ < param1.consume.length)
            {
               _loc6_ = param1.consume[_loc7_];
               _loc8_ = _loc6_.type;
               if("mazeProp" === _loc8_)
               {
                  if(_loc6_.subType == 100)
                  {
                     this._coinCount -= _loc6_.count;
                     if(this._coinCount < 0)
                     {
                        this._coinCount = 0;
                     }
                  }
                  else if(_loc6_.subType == 101)
                  {
                     this._strength -= _loc6_.count;
                  }
                  else if(_loc6_.subType == 20006 || _loc6_.subType == 20083)
                  {
                     _loc3_ = this.getMazePropVoByConfigById(_loc6_.subType);
                     if(_loc3_)
                     {
                        _loc3_.amount -= _loc6_.count;
                        if(_loc3_.amount <= 0)
                        {
                           this.removeBagMazeProp(_loc6_.subType);
                        }
                     }
                  }
               }
               _loc7_++;
            }
         }
         this.updateProperty();
         if(param1.hasOwnProperty("pos"))
         {
            this._pos = param1.pos;
            ApplicationFacade.getInstance().sendNotification("NF_MazeDungeon_GO_TO",this.pos);
         }
      }
      
      private function updateProperty() : void
      {
         var _loc14_:int = 0;
         var _loc9_:MazePropConfigVO = null;
         var _loc4_:MazePropVO = null;
         var _loc1_:MazeUserVO = null;
         var _loc5_:int = 0;
         var _loc8_:int = 0;
         var _loc2_:Object = null;
         var _loc10_:Number = NaN;
         var _loc12_:Object = null;
         var _loc3_:Array = [];
         var _loc7_:Array = [];
         _loc14_ = 0;
         while(_loc14_ < _bag.length)
         {
            _loc9_ = MazePropConfigVO(this._bag[_loc14_].config);
            if(_loc9_ && _loc9_.effect == "MazeProp")
            {
               if(_loc9_.type == 5)
               {
                  if(int(_loc9_.number) > 0)
                  {
                     _loc3_.push({
                        "subType":int(_loc9_.dataType),
                        "type":"mazeProp",
                        "count":int(_loc9_.number)
                     });
                  }
                  else
                  {
                     _loc7_.push({
                        "subType":int(_loc9_.dataType),
                        "type":"mazeProp",
                        "count":Math.abs(int(_loc9_.number))
                     });
                  }
               }
            }
            _loc14_++;
         }
         _loc14_ = _bag.length - 1;
         while(_loc14_ >= 0)
         {
            _loc9_ = MazePropConfigVO(this._bag[_loc14_].config);
            if(_loc9_ && _loc9_.effect == "MazeProp")
            {
               if(_loc9_.type == 5)
               {
                  this._bag.splice(_loc14_,1);
               }
            }
            _loc14_--;
         }
         if(_loc3_.length > 0 || _loc7_.length > 0)
         {
            this.Give({
               "give":_loc3_,
               "consume":_loc7_
            });
         }
         var _loc11_:Vector.<MazePropVO> = this.GetShenQis();
         _loc5_ = 0;
         while(_loc5_ < this._users.length)
         {
            _loc1_ = MazeUserVO(this._users[_loc5_]);
            _loc1_.ClearPropertyByFixed();
            _loc2_ = {};
            _loc8_ = 0;
            for(; _loc8_ < _loc11_.length; _loc8_++)
            {
               _loc4_ = _loc11_[_loc8_];
               if(MazePropConfigVO(_loc4_.config).career > 0)
               {
                  if(MazePropConfigVO(_loc4_.config).career != this.GetCareer(_loc1_.charId))
                  {
                     continue;
                  }
               }
               _loc4_.UpdateProperty();
               for(var _loc6_:String in _loc4_.property)
               {
                  _loc12_ = _loc4_.property[_loc6_];
                  _loc10_ = Number(_loc12_.value);
                  if(_loc12_.percent != false)
                  {
                     if(_loc2_.hasOwnProperty(_loc6_) == false)
                     {
                        _loc2_[_loc6_] = 0;
                     }
                     var _loc15_:String = _loc6_;
                     var _loc16_:Number = _loc2_[_loc15_] + _loc10_;
                     _loc2_[_loc15_] = _loc16_;
                     _loc10_ = 0;
                  }
                  _loc1_.UpdatePropertyByFixed(_loc10_,_loc6_);
               }
            }
            for(var _loc13_:String in _loc2_)
            {
               _loc10_ = Number(_loc2_[_loc13_]);
               _loc10_ = _loc10_ * _loc1_["all" + _loc13_];
               if(isNaN(_loc10_))
               {
                  throw new NullError("all" + _loc13_);
               }
               _loc1_.UpdatePropertyByFixed(_loc10_,_loc13_);
            }
            _loc1_.UpdateFightPower();
            _loc5_++;
         }
         ApplicationFacade.getInstance().sendNotification("NF_UPDATE_COIN_STRENGTH",{
            "coinCount":this.coinCount,
            "strength":this.strength
         });
      }
      
      public function GetCareer(param1:int) : int
      {
         var _loc2_:int = 0;
         switch(param1)
         {
            case 2001:
            case 2011:
            case 2021:
            case 2081:
            case 2091:
               _loc2_ = 1;
               break;
            case 2002:
            case 2012:
            case 2022:
            case 2082:
            case 2092:
               _loc2_ = 3;
               break;
            case 2003:
            case 2013:
            case 2023:
            case 2083:
            case 2093:
               _loc2_ = 2;
               break;
            case 2004:
            case 2014:
            case 2024:
            case 2084:
            case 2094:
               _loc2_ = 4;
               break;
            case 2005:
            case 2015:
            case 2025:
            case 2085:
            case 2095:
               _loc2_ = 5;
               break;
            case 2006:
            case 2016:
            case 2026:
            case 2086:
            case 2096:
               _loc2_ = 6;
               break;
            case 2007:
            case 2017:
            case 2027:
            case 2087:
            case 2097:
               _loc2_ = 7;
               break;
            case 2008:
            case 2018:
            case 2028:
            case 2088:
            case 2098:
               _loc2_ = 8;
         }
         return _loc2_;
      }
      
      public function getMazePropVoByConfigById(param1:Number) : MazePropVO
      {
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < _bag.length)
         {
            if(_bag[_loc2_].config.id == param1)
            {
               return _bag[_loc2_];
            }
            _loc2_++;
         }
         return null;
      }
      
      public function EnterDungeon(param1:Number) : void
      {
      }
      
      public function GetStateProp() : Vector.<MazePropVO>
      {
         var _loc3_:int = 0;
         var _loc2_:MazePropVO = null;
         var _loc1_:Vector.<MazePropVO> = new Vector.<MazePropVO>();
         _loc3_ = 0;
         while(_loc3_ < this._bag.length)
         {
            _loc2_ = this._bag[_loc3_];
            if(_loc2_.type == "mazeProp")
            {
               if(_loc2_.config.type == 4)
               {
                  _loc1_.push(_loc2_);
               }
            }
            _loc3_++;
         }
         return _loc1_;
      }
      
      public function removeBagMazeProp(param1:Number) : void
      {
         var _loc4_:int = 0;
         var _loc3_:MazePropVO = null;
         var _loc2_:Vector.<MazePropVO> = new Vector.<MazePropVO>();
         _loc4_ = 0;
         while(_loc4_ < this._bag.length)
         {
            _loc3_ = this._bag[_loc4_];
            if(_loc3_.type == "mazeProp")
            {
               if(MazePropConfigVO(_loc3_.config).id == param1)
               {
                  this._bag.splice(_loc4_,1);
                  break;
               }
            }
            _loc4_++;
         }
      }
      
      public function GetShenQis() : Vector.<MazePropVO>
      {
         var _loc3_:int = 0;
         var _loc2_:MazePropVO = null;
         var _loc1_:Vector.<MazePropVO> = new Vector.<MazePropVO>();
         _loc3_ = 0;
         while(_loc3_ < this._bag.length)
         {
            _loc2_ = this._bag[_loc3_];
            if(_loc2_.type == "mazeProp")
            {
               if(_loc2_.config.type == 3)
               {
                  _loc1_.push(_loc2_);
               }
            }
            _loc3_++;
         }
         return _loc1_;
      }
      
      public function GetEquipSkills() : Vector.<MazePropVO>
      {
         var _loc5_:int = 0;
         var _loc2_:MazePropVO = null;
         var _loc4_:Boolean = false;
         var _loc1_:Vector.<MazePropVO> = new Vector.<MazePropVO>();
         _loc5_ = 0;
         while(_loc5_ < this._bag.length)
         {
            _loc2_ = this._bag[_loc5_];
            if(_loc2_.type == "mazeProp")
            {
               if(_loc2_.config.type == 3)
               {
                  _loc4_ = false;
                  for each(var _loc3_:int in _loc2_.monster)
                  {
                     _loc4_ = true;
                     _loc1_.push(_loc2_);
                  }
               }
            }
            _loc5_++;
         }
         return _loc1_;
      }
      
      public function GetBattleBuffs(param1:int, param2:String, param3:Number) : Vector.<BuffConfigVO>
      {
         var _loc11_:int = 0;
         var _loc8_:Array = null;
         var _loc9_:int = 0;
         var _loc7_:Array = null;
         var _loc10_:int = 0;
         var _loc5_:Vector.<BuffConfigVO> = new Vector.<BuffConfigVO>();
         var _loc4_:Vector.<MazePropVO> = this.GetShenQis();
         _loc11_ = 0;
         for(; _loc11_ < _loc4_.length; _loc11_++)
         {
            if(MazePropConfigVO(_loc4_[_loc11_].config).career > 0)
            {
               if(MazePropConfigVO(_loc4_[_loc11_].config).career != this.GetCareer(param1) && param1 > -1)
               {
                  continue;
               }
            }
            if(param2 == "appear")
            {
               if(MazePropConfigVO(_loc4_[_loc11_].config).param == null)
               {
                  _loc5_ = _loc5_.concat(_loc4_[_loc11_].buffs);
               }
               else
               {
                  _loc8_ = MazePropConfigVO(_loc4_[_loc11_].config).param.triggers;
                  _loc9_ = 0;
                  while(_loc9_ < _loc8_.length)
                  {
                     if(_loc8_[_loc9_].type == param2)
                     {
                        if(param3 == -1 || _loc8_[_loc9_].mids && _loc8_[_loc9_].mids.indexOf(param3) > -1)
                        {
                           if(_loc4_[_loc11_].buffs)
                           {
                              _loc5_ = _loc5_.concat(_loc4_[_loc11_].buffs);
                           }
                        }
                     }
                     _loc9_++;
                  }
               }
            }
            else if(MazePropConfigVO(_loc4_[_loc11_].config).param)
            {
               _loc8_ = MazePropConfigVO(_loc4_[_loc11_].config).param.triggers;
               _loc9_ = 0;
               while(_loc9_ < _loc8_.length)
               {
                  if(_loc8_[_loc9_].type == param2)
                  {
                     if(param3 == -1 || _loc8_[_loc9_].mids && _loc8_[_loc9_].mids.indexOf(param3) > -1)
                     {
                        if(_loc4_[_loc11_].buffs)
                        {
                           _loc5_ = _loc5_.concat(_loc4_[_loc11_].buffs);
                        }
                        if(_loc8_[_loc9_].hasOwnProperty("buffs"))
                        {
                           _loc7_ = _loc8_[_loc9_].buffs;
                           _loc10_ = 0;
                           while(_loc10_ < _loc7_.length)
                           {
                              _loc5_.push(BuffManager.getIns().getBuffConfigById(_loc7_[_loc10_]));
                              _loc10_++;
                           }
                        }
                     }
                  }
                  _loc9_++;
               }
            }
         }
         var _loc6_:Vector.<MazePropVO> = this.GetStateProp();
         _loc11_ = 0;
         for(; _loc11_ < _loc6_.length; _loc11_++)
         {
            if(MazePropConfigVO(_loc6_[_loc11_].config).career > 0)
            {
               if(MazePropConfigVO(_loc6_[_loc11_].config).career != this.GetCareer(param1))
               {
                  continue;
               }
            }
            if(param2 == "appear")
            {
               if(MazePropConfigVO(_loc6_[_loc11_].config).param == null)
               {
                  _loc5_ = _loc5_.concat(_loc6_[_loc11_].buffs);
               }
            }
            else if(MazePropConfigVO(_loc6_[_loc11_].config).param)
            {
               _loc8_ = MazePropConfigVO(_loc6_[_loc11_].config).param.triggers;
               _loc9_ = 0;
               while(_loc9_ < _loc8_.length)
               {
                  if(_loc8_[_loc9_].type == param2)
                  {
                     _loc5_ = _loc5_.concat(_loc6_[_loc11_].buffs);
                  }
                  _loc9_++;
               }
            }
         }
         return _loc5_;
      }
      
      public function SelectTextOption(param1:*, param2:Function = null) : void
      {
         Request("scene.mazeHandler.selectOption",param1,onSelectOption,param2);
      }
      
      private function onSelectOption(param1:Object) : void
      {
         SimpleTextLog.getIns().log2("onSelectOption=" + param1);
         if(param1.hasOwnProperty("code") && param1.code == 200)
         {
            MazeDungeonManager.getIns().Give(param1);
            Tip(param1);
            _pos = {
               "x":currentNode.rowNum,
               "y":currentNode.index,
               "status":1
            };
            ApplicationFacade.getInstance().sendNotification("NF_MazeDungeon_GO_TO",MazeDungeonManager.getIns().pos);
         }
      }
      
      public function Tip(param1:Object) : void
      {
         ApplicationFacade.getInstance().sendNotification("CMD_SHOW_ITEM",param1);
      }
      
      public function Reset(param1:Function = null, param2:Object = null) : void
      {
         this.Request("scene.mazeHandler.reset",param2,param1,this.onRestBack);
      }
      
      private function onRestBack(param1:Object) : void
      {
         if(param1 && param1.code == 200)
         {
            this._users.length = 0;
         }
         this.onGetMapData(param1);
      }
      
      public function FinishBattle(param1:Boolean, param2:int, param3:Function = null) : void
      {
         this.Request("scene.mazeHandler.finishDungeon",{
            "win":param1,
            "time":param2
         },param3,this.onFinishBattleBack);
      }
      
      public function GotoNextChapter(param1:Function = null) : void
      {
         this.Request("scene.mazeHandler.nextChapter",null,param1,this.onNextChapterBack);
      }
      
      private function onNextChapterBack(param1:Object) : void
      {
         param1;
         if(param1 && param1.code == 200)
         {
            this._users.length = 0;
         }
         this.onGetMapData(param1);
      }
      
      private function onFinishBattleBack(param1:Object) : void
      {
         param1;
         this.Give(param1);
         param1.chapterPassed;
      }
      
      public function getCanEnterLevel(param1:LevelConfigVO) : Boolean
      {
         return true;
      }
      
      public function getLevelByID(param1:int) : LevelConfigVO
      {
         var _loc3_:int = 0;
         var _loc2_:Array = this.GetDungeonConfigs();
         _loc3_ = 0;
         while(_loc3_ < _loc2_.length)
         {
            if(_loc2_[_loc3_].id == param1)
            {
               return _loc2_[_loc3_];
            }
            _loc3_++;
         }
         return null;
      }
      
      public function get mazeDeploy() : MazeDeployConfigVO
      {
         return this.GetDeployConfig();
      }
      
      public function get rewardNum() : int
      {
         var _loc1_:int = mazeDeploy.RewardMax;
         var _loc3_:int = EveryWeekSetting.getIns().rewardMazeCnt;
         return int(_loc1_ - _loc3_);
      }
      
      public function get hasRewardBox() : Boolean
      {
         var _loc1_:int = mazeDeploy.RewardMax;
         var _loc4_:int = EveryWeekSetting.getIns().mazeCnt;
         var _loc3_:int = EveryWeekSetting.getIns().rewardMazeCnt;
         return (_loc1_ > _loc4_ ? _loc4_ : _loc1_) - _loc3_ > 0;
      }
      
      private function getP1(param1:UserVO) : UserVO
      {
         var _loc4_:UserVO = null;
         var _loc8_:Object = null;
         var _loc9_:int = 0;
         var _loc5_:* = null;
         var _loc3_:int = 0;
         var _loc2_:* = null;
         var _loc7_:int = 0;
         if(param1)
         {
            _loc8_ = MazeDungeonProxy.getJsonDataByRoleId(param1.charId);
            if(!_loc8_)
            {
               throw new NullError("MazeRole 找不到=" + param1.charId);
            }
            _loc8_.charId = param1.charId;
            _loc8_.skill = {};
            _loc8_.keyboard = {};
            _loc9_ = 0;
            for each(var _loc6_:TakeSkillParam in param1.takeSkills)
            {
               if(_loc6_.isSkill())
               {
                  _loc8_.skill[_loc6_.skid] = _loc8_["skill1Lev"];
                  _loc8_.keyboard[_loc6_.acname] = _loc6_.skid;
               }
            }
            _loc7_ = this.GetDeployConfig().roleLevel;
            _loc4_ = UserModelManager.getIns().BuildUserVoByObject(_loc8_,param1.campId,param1.userId,param1.type,param1.ps,param1.name,false,false,true);
            _loc4_.level = _loc7_;
            _loc4_.isInXingDou = true;
         }
         return _loc4_;
      }
      
      public function ChooseReward(param1:Object, param2:Function) : void
      {
         this.Request("scene.mazeHandler.chooseReward",param1,param2,onMazechooseRewardBack2);
      }
      
      private function onMazechooseRewardBack2(param1:Object) : void
      {
         if(param1.hasOwnProperty("pos"))
         {
            param1.pos.status = 1;
         }
         this.Give(param1);
      }
      
      public function HasReviveItem(param1:int) : Boolean
      {
         var _loc4_:int = 0;
         var _loc3_:Boolean = false;
         var _loc2_:Vector.<MazePropVO> = this.GetShenQis();
         _loc4_ = 0;
         while(_loc4_ < _loc2_.length)
         {
            _loc3_ = false;
            if(MazePropConfigVO(_loc2_[_loc4_].config).career == 0)
            {
               _loc3_ = true;
            }
            else
            {
               _loc3_ = MazePropConfigVO(_loc2_[_loc4_].config).career == this.GetCareer(param1);
            }
            if(_loc2_[_loc4_].isRevive && _loc3_)
            {
               return true;
            }
            _loc4_++;
         }
         return false;
      }
      
      public function getReviveItemId(param1:int) : int
      {
         var _loc4_:int = 0;
         var _loc3_:Boolean = false;
         var _loc2_:Vector.<MazePropVO> = this.GetShenQis();
         _loc4_ = 0;
         while(_loc4_ < _loc2_.length)
         {
            _loc3_ = false;
            if(MazePropConfigVO(_loc2_[_loc4_].config).career == 0)
            {
               _loc3_ = true;
            }
            else
            {
               _loc3_ = MazePropConfigVO(_loc2_[_loc4_].config).career == this.GetCareer(param1);
            }
            if(_loc2_[_loc4_].isRevive && _loc3_)
            {
               return _loc2_[_loc4_].config.id;
            }
            _loc4_++;
         }
         return 0;
      }
      
      public function Resurrect(param1:Function, param2:Number) : void
      {
         this.Request("scene.mazeHandler.resurrect",{"itemId":param2},param1,onResurrectBack);
      }
      
      private function onResurrectBack(param1:Object) : void
      {
         if(param1.hasOwnProperty("code") && param1.code == 200)
         {
            this.Give(param1);
         }
      }
      
      public function get resetTime() : Number
      {
         var _loc2_:int = 0;
         var _loc1_:Number = mazeDeploy.resetTime * 1000 + _createTime;
         if(_loc1_ > _serverTime)
         {
            _loc2_ = _loc1_ - _serverTime;
         }
         return int(_loc2_ / 1000);
      }
      
      public function hasMaxLev(param1:Object) : Boolean
      {
         var _loc3_:MazePropVO = null;
         var _loc2_:MazePropConfigVO = this.GetPropConfigById(param1.subType);
         if(_loc2_.lvMax > 0)
         {
            _loc3_ = this.getMazePropVoByConfigById(_loc2_.id);
            if(_loc3_ && _loc2_.id == 20083 && _loc3_.amount > 0)
            {
               return true;
            }
            if(_loc3_ && _loc3_.amount >= _loc2_.lvMax)
            {
               return true;
            }
         }
         return false;
      }
      
      public function get iconTip() : Object
      {
         var _loc5_:int = 0;
         var _loc1_:String = null;
         var _loc3_:Array = null;
         var _loc4_:Object = {};
         var _loc2_:Array = mazeDeploy.iconTip.split(";");
         _loc5_ = 0;
         while(_loc5_ < _loc2_.length)
         {
            _loc1_ = _loc2_[_loc5_];
            _loc3_ = _loc1_.split(",");
            _loc4_[_loc3_[0]] = _loc3_[1];
            _loc5_++;
         }
         return _loc4_;
      }
      
      public function CanGotoNextChapter() : Boolean
      {
         var _loc1_:Boolean = this.chapterPassed;
         return _loc1_ && this.chapter < CommonConfig.mazeChapterMax;
      }
      
      public function GetAddBaoJiRatio(param1:UserVO) : Number
      {
         var _loc11_:int = 0;
         var _loc3_:MazePropVO = null;
         var _loc4_:Array = null;
         var _loc6_:int = 0;
         var _loc10_:Object = null;
         var _loc2_:int = 0;
         var _loc7_:int = 0;
         var _loc9_:GameObject = null;
         var _loc8_:ManEntity = null;
         var _loc5_:Vector.<MazePropVO> = this.GetEquipSkills();
         _loc11_ = 0;
         for(; _loc11_ < _loc5_.length; _loc11_++)
         {
            _loc3_ = _loc5_[_loc11_];
            if(MazePropConfigVO(_loc3_.config).career > 0)
            {
               if(MazePropConfigVO(_loc3_.config).career != this.GetCareer(param1.charId) && param1.charId > -1)
               {
                  continue;
               }
            }
            if(_loc3_.config.param && _loc3_.config.param.hasOwnProperty("triggers"))
            {
               _loc4_ = _loc3_.config.param.triggers;
               _loc6_ = 0;
               while(_loc6_ < _loc4_.length)
               {
                  _loc10_ = _loc4_[_loc6_];
                  if(_loc10_.type == "calBaoJi")
                  {
                     _loc2_ = 1;
                     if(_loc10_.hasOwnProperty("conditions"))
                     {
                        _loc7_ = 0;
                        while(_loc7_ < _loc10_.conditions.length)
                        {
                           if(_loc10_.conditions[_loc7_] == "hideToAttack")
                           {
                              _loc9_ = GameFrame.battleModelManager.getEntityByUserVo(param1);
                              if(_loc9_)
                              {
                                 _loc8_ = _loc9_.getComponent(ManEntity) as ManEntity;
                                 if(_loc8_)
                                 {
                                    if(_loc8_.GetAddDamage() <= 0)
                                    {
                                       _loc2_ = 0;
                                    }
                                 }
                              }
                           }
                           _loc7_++;
                        }
                     }
                     return _loc2_;
                  }
                  _loc6_++;
               }
            }
         }
         return 0;
      }
      
      public function Revive(param1:UserVO) : UserVO
      {
         var _loc3_:int = 0;
         this._users.length = 0;
         this.GetUserInfo();
         this.updateEqiupCD();
         this.updateProperty();
         _loc3_ = 0;
         while(_loc3_ < this._users.length)
         {
            if(this._users[_loc3_].ps == param1.ps)
            {
               param1.ClearPropertyByFixed();
               for(var _loc2_:String in this._users[_loc3_].fixedProperty)
               {
                  param1.UpdatePropertyByFixed(this._users[_loc3_].GetPropertyByFixed(_loc2_),_loc2_);
               }
            }
            _loc3_++;
         }
         return param1;
      }
   }
}

