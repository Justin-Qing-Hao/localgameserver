package controllers
{
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.managers.ItemModelManager;
   import com.wdcgame.engine.managers.ManModelManager;
   import com.wdcgame.engine.managers.ManResourceManager;
   import com.wdcgame.engine.managers.ResourceManager;
   import com.wdcgame.engine.managers.SkillModelManager;
   import com.wdcgame.engine.model.DungeonItemVO;
   import com.wdcgame.engine.model.LevelConfigVO;
   import com.wdcgame.engine.model.ManResourceVO;
   import com.wdcgame.engine.model.ResourceVO;
   import com.wdcgame.engine.model.RoleConfigVO;
   import com.wdcgame.engine.model.SkillConfigVO;
   import com.wdcgame.engine.model.TakeSkillParam;
   import com.wdcgame.engine.model.proxy.MonsterRoleProxy;
   import com.wdcgame.engine.model.proxy.SkillProxy;
   import com.wdcgame.engine.res.ResBundle;
   import com.wdcgame.frame.ApplicationFacade;
   import com.wdcgame.net.AssetItem;
   import com.wdcgame.net.AssetManager;
   import com.wdcgame.net.AssetsURL;
   import com.wdcgame.utils.ArrayUtils;
   import com.wdcgame.utils.SimpleTextLog;
   import com.ywxgame.models.manager.ActivityManager;
   import com.ywxgame.models.manager.EventManager;
   import com.ywxgame.models.manager.PersonalShowManager;
   import com.ywxgame.models.manager.TSManager;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.EventDispatcher;
   import flash.text.TextField;
   import flash.utils.ByteArray;
   import flash.utils.Dictionary;
   import flash.utils.getTimer;
   import models.AssetName;
   import models.GameData;
   import models.configs.CommonConfig;
   import models.managers.BattleModelManager;
   import models.managers.CGModelManager;
   import models.managers.ModelManager;
   import models.managers.UserModelManager;
   import models.net.LoginSocketProxy;
   import models.proxys.DungeonActivityProxy;
   import models.proxys.NewBattleHander;
   import models.vo.BattleLevelParam;
   import models.vo.PetConfigVO;
   import models.vo.PetUserVO;
   import models.vo.UserVO;
   import models.vo.fairy.FairyVo;
   import models.vo.module.ActivityCommon;
   import models.vo.module.ItemVoManager;
   import models.vo.module.MagicweaponVo;
   import models.vo.module.PropVo;
   import models.vo.pet.PetBattleFuLuVo;
   import models.vo.players.ItemVo;
   import viewers.component.ProgressBarFlash;
   import viewers.container.uis.petbrawl.PetFuLuItem;
   
   public class WBattleLoading extends EventDispatcher
   {
      
      public static const EVENT_ASSET_LOAD_COMPLETE:String = "event_asset_load_complete";
      
      private var bp:BattleLevelParam;
      
      private var loadingMc:ProgressBarFlash;
      
      private var _bun:ResBundle;
      
      private var _mans:Array;
      
      private var _pets:Array;
      
      private var _needTakeMasterTk:Array;
      
      private var _lastTime:Number;
      
      private var _newarr:Array;
      
      private var _items:Array = [];
      
      private var _props:Array = [];
      
      private var _magicWeaponRes:Array = [];
      
      private var _hasRemoveTip:Boolean;
      
      private var _fairyRes:Array = [];
      
      private var _sounds:Array = [];
      
      private var aniPath:Array;
      
      private var _isAsseReady:Boolean;
      
      private var _needMaster:Boolean;
      
      public var vs:Boolean;
      
      public var isRobot:Boolean;
      
      public var playerId:Object;
      
      private var roomId:Object;
      
      private var vsLoadingBars:Array;
      
      private var _allok:Boolean;
      
      private var _build120:Array = [];
      
      private var _timeOutTxt:TextField;
      
      private var _lastTimeOut:int;
      
      public function WBattleLoading(param1:BattleLevelParam)
      {
         super();
         this.bp = param1;
         this.start();
         EventManager.on("battle_start",this.on_event_enter_battle);
         EventManager.on("event_enter_battle_error",this.on_event_enter_battle_error);
         EventManager.on("onLoadingProgress",this.on_event_onLoadingProgress);
         _lastTime = 0;
      }
      
      private function on_event_enter_battle_error() : void
      {
         this.destroy();
      }
      
      private function on_event_enter_battle() : void
      {
         this.destroy();
      }
      
      private function start() : void
      {
         this._mans = [];
         this._items = [];
         this._props = [];
         this._magicWeaponRes = [];
         this._fairyRes = [];
         this._sounds = [];
         this._bun = new ResBundle(onLoadC,onLoadProgress,onIoError);
         this.loadMap();
      }
      
      public function createMathLoadingView(param1:Object) : Sprite
      {
         if(!vsLoadingBars)
         {
            vsLoadingBars = [];
         }
         var _loc3_:Class = AssetManager.getIns().getClass(ResourceManager.getIns().getAssetURLByName("ui"),"mathLoadingBar");
         var _loc2_:Object = new _loc3_();
         _loc2_.playerId = param1.playerId;
         vsLoadingBars.push(_loc2_);
         _loc2_.mcMask.scaleX = 0;
         return vsLoadingBars[vsLoadingBars.length - 1];
      }
      
      public function createLoadingTimeOutView() : DisplayObject
      {
         var _loc2_:Class = AssetManager.getIns().getClass("ui","loadingteamCountdown");
         var _loc1_:MovieClip = new _loc2_();
         _loc1_.x = 837;
         _loc1_.y = 125;
         _timeOutTxt = _loc1_.txt_num;
         _timeOutTxt.text = "90";
         _lastTimeOut = getTimer();
         return _loc1_;
      }
      
      private function on_event_onLoadingProgress(param1:Object) : void
      {
         var _loc3_:int = 0;
         var _loc2_:int = 0;
         _loc3_ = 0;
         while(_loc3_ < vsLoadingBars.length)
         {
            if(vsLoadingBars[_loc3_].playerId == param1.playerId || param1.playerId == -1)
            {
               vsLoadingBars[_loc3_].percent = param1.percent;
               vsLoadingBars[_loc3_].mcMask.scaleX = param1.percent / 100;
               vsLoadingBars[_loc3_].txt_per.text = int(param1.percent) + "%";
            }
            if(vsLoadingBars[_loc3_].percent == 100)
            {
               _loc2_++;
            }
            _loc3_++;
         }
         if(_loc2_ == vsLoadingBars.length && !_allok)
         {
            _allok = true;
         }
      }
      
      public function createLoadingView() : ProgressBarFlash
      {
         if(loadingMc)
         {
            return loadingMc;
         }
         var _loc1_:Class = AssetManager.getIns().getClass(ResourceManager.getIns().getAssetURLByName("preload"),"asset_loading");
         loadingMc = new ProgressBarFlash(new _loc1_());
         return loadingMc;
      }
      
      private function loadMap() : void
      {
         var _loc3_:int = 0;
         var _loc2_:LevelConfigVO = bp.Config;
         var _loc1_:String = ".tmx";
         if(_loc2_.mapsURL && _loc2_.mapsURL.length > 0)
         {
            _loc3_ = _loc2_.mapsURL.length * BattleModelManager.getIns().getRandom("mapsurl");
            _loc2_.mapURL = _loc2_.mapsURL[_loc3_];
         }
         var _loc5_:String = AssetsURL.getMapURL(_loc2_.mapURL + _loc1_);
         var _loc4_:String = AssetsURL.getMapURL((_loc2_.swfURL || _loc2_.mapURL) + ".swf");
         _bun.Add(_loc5_,"bytes");
         _bun.Add(_loc4_,"swf");
         SimpleTextLog.getIns().log("mapUrltmx=" + _loc5_);
         AssetManager.getIns().loadAsset(_loc5_,"bytes",this.onmapComplete);
      }
      
      private function onmapComplete(... rest) : void
      {
         var _loc8_:Object = null;
         var _loc7_:String = null;
         var _loc9_:int = 0;
         var _loc4_:String = null;
         var _loc6_:int = 0;
         var _loc3_:AssetItem = rest[0];
         var _loc2_:String = _loc3_.data;
         var _loc10_:RegExp = /name=\"aniPath\" value=\"(.*)\"/g;
         var _loc5_:Array = [];
         if(_loc10_.test(_loc2_))
         {
            _loc10_.lastIndex = 0;
            _loc8_ = _loc10_.exec(_loc2_);
            SimpleTextLog.getIns().log("aniPath=" + _loc8_);
            while(_loc8_)
            {
               _loc7_ = AssetsURL.getMapURL(_loc8_[1]).split(",")[0];
               if(_loc5_.indexOf(_loc7_) == -1)
               {
                  _loc5_.push(_loc7_);
               }
               _loc8_ = _loc10_.exec(_loc2_);
            }
         }
         SimpleTextLog.getIns().log("aniPath=" + _loc5_);
         if(bp.isLh)
         {
            _loc10_ = /(property name=\"mIds\" value=)\"(.*)\"/;
            if(_loc10_.test(_loc2_))
            {
               _loc10_.lastIndex = 0;
               _loc8_ = CGModelManager.getIns().getConfigVoByIdLocal(bp.Config.id,"MonsterCyclicTrial","1");
               _loc9_ = int(_loc8_.monsterId);
               _loc4_ = "$1\"" + _loc9_ + "\"";
               _loc3_.data = _loc2_.replace(_loc10_,_loc4_);
               _mans.push(_loc9_);
            }
         }
         _loc6_ = 0;
         while(_loc6_ < _loc5_.length)
         {
            _bun.Add(_loc5_[_loc6_] + "_skeleton.json","bytes");
            _bun.Add(_loc5_[_loc6_] + "_texture.json","bytes");
            _bun.Add(_loc5_[_loc6_] + "_texture.png","pic");
            _loc6_++;
         }
         this.loadOther();
         this.loadMans();
         this.loadMans2();
         if(bp.Config.canTakeMaster && this._needMaster)
         {
            SimpleTextLog.getIns().log2("加载师傅");
            PersonalShowManager.getIns().requestData(TSManager.getIns().teacherUid,onGetMaster);
         }
         else
         {
            _bun.start();
         }
      }
      
      private function loadMans2() : void
      {
         var _loc8_:int = 0;
         var _loc6_:int = 0;
         var _loc2_:RoleConfigVO = null;
         var _loc4_:int = 0;
         var _loc5_:ResourceVO = null;
         var _loc7_:int = 0;
         var _loc3_:Array = this.bp.manObjects || [];
         var _loc1_:Array = [];
         _loc8_ = 0;
         while(_loc8_ < _loc3_.length)
         {
            _loc6_ = int(_loc3_[_loc8_].charId);
            _loc2_ = ManModelManager.getIns().getManById(_loc6_);
            _loc4_ = _loc2_.resourceId;
            _loc5_ = ResourceManager.getIns().getResourceByID(_loc4_);
            if(_loc5_.normal)
            {
               _loc1_ = _loc1_.concat(_loc5_.getManNormalURL());
            }
            if(_loc2_ is PetConfigVO)
            {
               _loc4_ = int(PetConfigVO(_loc2_).resource_female);
               _loc5_ = ResourceManager.getIns().getResourceByID(_loc4_);
               if(_loc5_)
               {
                  _loc1_ = _loc1_.concat(_loc5_.getManNormalURL());
               }
            }
            _loc8_++;
         }
         _loc7_ = 0;
         while(_loc7_ < _loc1_.length)
         {
            _bun.Add(_loc1_[_loc7_],"bytes");
            _loc7_++;
         }
      }
      
      private function loadOther() : void
      {
         var _loc5_:String = null;
         var _loc1_:Object = null;
         var _loc2_:Array = null;
         var _loc7_:int = 0;
         var _loc6_:Number = NaN;
         var _loc4_:PetFuLuItem = null;
         _loc5_ = ResourceManager.getIns().getAssetURLByName("mission");
         _bun.Add(_loc5_,"swf");
         _loc5_ = ResourceManager.getIns().getAssetURLByName("mission2");
         _bun.Add(_loc5_,"bytes");
         _loc5_ = ResourceManager.getIns().getAssetURLByName("gameOver");
         _bun.Add(_loc5_,"swf");
         _loc5_ = ResourceManager.getIns().getAssetURLByName("gameWin");
         _bun.Add(_loc5_,"swf");
         if(bp.Config.isPetPk() || bp.Config.isPetTower() || bp.Config.isPetLeiTai() || bp.Config.isPetBrawl())
         {
            _loc5_ = ResourceManager.getIns().getAssetURLByName("petpk");
            _bun.Add(_loc5_,"swf");
         }
         if(bp.Config.isPetBrawl())
         {
            _loc5_ = ResourceManager.getIns().getAssetURLByName(AssetName.PET_BRAWL);
            _bun.Add(_loc5_,"bytes");
            _loc1_ = this.bp.petFuluObjects || {};
            for(var _loc3_:Number in _loc1_)
            {
               _loc2_ = _loc1_[_loc3_];
               _loc7_ = 0;
               while(_loc7_ < _loc2_.length)
               {
                  _loc6_ = Number(_loc2_[_loc7_]);
                  _loc4_ = new PetFuLuItem(ItemVoManager.getIns().getConfigVoById(_loc6_,"PetBattleFuLu") as PetBattleFuLuVo,-1);
                  if(_loc4_.param && _loc4_.param.aniPath)
                  {
                     _bun.Add(AssetsURL.getAssetsUrl(_loc4_.param.aniPath),"bytes");
                     _build120.push(AssetsURL.getAssetsUrl(_loc4_.param.aniPath));
                  }
                  _loc7_++;
               }
            }
         }
      }
      
      private function loadMans() : void
      {
         var _loc12_:UserVO = null;
         var _loc22_:int = 0;
         var _loc4_:* = null;
         var _loc3_:int = 0;
         var _loc51_:Object = null;
         var _loc32_:Array = null;
         var _loc35_:Object = null;
         var _loc40_:ResourceVO = null;
         var _loc14_:String = null;
         var _loc54_:Array = null;
         var _loc7_:Array = null;
         var _loc1_:Boolean = false;
         var _loc18_:int = 0;
         var _loc47_:Object = null;
         var _loc25_:Array = null;
         var _loc38_:int = 0;
         var _loc5_:int = 0;
         var _loc17_:int = 0;
         var _loc49_:int = 0;
         var _loc28_:Array = null;
         var _loc11_:int = 0;
         var _loc16_:int = 0;
         var _loc45_:int = 0;
         var _loc6_:Array = null;
         var _loc2_:int = 0;
         var _loc20_:int = 0;
         var _loc37_:ItemVo = null;
         var _loc8_:FairyVo = null;
         _loc6_ = null;
         _loc2_ = 0;
         var _loc33_:ItemVo = null;
         var _loc29_:Array = null;
         _loc38_ = 0;
         _loc12_ = null;
         var _loc13_:int = 0;
         var _loc10_:SkillConfigVO = null;
         var _loc48_:ResourceVO = null;
         var _loc15_:int = 0;
         var _loc39_:int = 0;
         _loc14_ = null;
         var _loc30_:int = 0;
         var _loc34_:DungeonItemVO = null;
         _loc48_ = null;
         var _loc50_:PropVo = null;
         var _loc41_:int = 0;
         var _loc53_:int = 0;
         var _loc26_:RoleConfigVO = null;
         _loc20_ = 0;
         _loc37_ = null;
         var _loc9_:MagicweaponVo = null;
         var _loc42_:Array = null;
         _loc41_ = 0;
         var _loc19_:SkillConfigVO = null;
         _loc8_ = null;
         _loc6_ = null;
         _loc2_ = 0;
         var _loc27_:* = null;
         var _loc44_:* = null;
         var _loc46_:int = 0;
         _loc19_ = null;
         _loc41_ = 0;
         var _loc23_:String = null;
         var _loc21_:int = 0;
         _loc21_ = 0;
         this._pets = [];
         var _loc52_:Array = [];
         _needMaster = false;
         _loc22_ = 0;
         while(_loc22_ < bp.users.length)
         {
            _loc12_ = bp.users[_loc22_] as UserVO;
            if(!(!_loc12_ || _loc12_.isNotJoinBattle))
            {
               if(_loc12_ is PetUserVO)
               {
                  this._pets.push(_loc12_);
               }
               else
               {
                  _mans.push(bp.users[_loc22_].charId);
               }
               _loc3_ = int(bp.users[_loc22_].getYJDogOtherMid());
               if(_loc3_ > 0)
               {
                  _mans.push(_loc3_);
               }
               if(bp.Config.isTongTian())
               {
                  if(_loc12_.currentPet)
                  {
                     this._pets.push(_loc12_.currentPet);
                  }
               }
               if(_loc12_.takeSkills)
               {
                  for each(var _loc43_:TakeSkillParam in _loc12_.takeSkills)
                  {
                     if(_loc43_.isItem())
                     {
                        _loc51_ = ItemVoManager.getIns().getConfigVoById(_loc43_.itemId);
                        if(_loc51_ && (_loc51_.propType == 1010 || _loc51_.propType == 1017))
                        {
                           _loc32_ = _loc51_.attributeV1.split(";");
                           _mans = _mans.concat(_loc32_);
                        }
                        if(_loc51_ && _loc51_.propType == 2000)
                        {
                           _loc35_ = MonsterRoleProxy.getConfigObjectById(_loc43_.itemId);
                           _loc40_ = ResourceManager.getIns().getResourceByID(_loc35_.resourceId);
                           _loc14_ = _loc40_.getIcon2Url();
                           _loc52_.push(_loc14_);
                           _mans = _mans.concat(_loc43_.itemId);
                        }
                        if(_loc51_ && _loc51_.propType == 1043 && bp.Config.canTakeMaster)
                        {
                           if(TSManager.getIns().teacherUid > 0)
                           {
                              _needMaster = true;
                              _needTakeMasterTk.push(_loc43_);
                           }
                        }
                     }
                  }
               }
            }
            _loc22_++;
         }
         if(bp.Config.isUnionBoss() || bp.Config.isUnionBossWait() || bp.Config.isWorldBoss())
         {
            _loc54_ = UserModelManager.Union_World_BossIds.concat();
            _loc7_ = ArrayUtils.randArray(_loc54_);
            _loc7_.length = 4;
            SimpleTextLog.getIns().log2("randarr=" + _loc7_);
            _mans = _mans.concat(_loc7_);
            BattleModelManager.getIns().levelInfo.unionCharIds = _mans.concat();
            SimpleTextLog.getIns().log2("_mans=" + _mans);
         }
         if(_mans.indexOf(2011) > -1 || _mans.indexOf(2081) > -1)
         {
            _mans.push(2041);
         }
         if(_mans.indexOf(2081) > -1)
         {
            _mans.push(2051);
         }
         if(_mans.indexOf(1700101) > -1 || _mans.indexOf(1700104) > -1)
         {
            _mans.push(1700103,1700106,1700102,1700105);
         }
         if(_mans.indexOf(2002) > -1 || _mans.indexOf(2012) > -1 || _mans.indexOf(2022) > -1 || _mans.indexOf(2082) > -1 || _mans.indexOf(2092) > -1)
         {
            _mans.push(2032,2042);
         }
         if(_mans.indexOf(2022) > -1 || _mans.indexOf(2092) > -1)
         {
            _mans.push(2052);
         }
         if(_mans.indexOf(2024) > -1 || _mans.indexOf(2094) > -1)
         {
            _mans.push(2034);
            _mans.push(2054);
         }
         if(_mans.indexOf(1700411) > -1 || _mans.indexOf(1700412) > -1)
         {
            _mans.push(1700413);
            _mans.push(1700414);
            _mans.push(1700415);
         }
         if(_mans.indexOf(2006) > -1 || _mans.indexOf(2016) > -1 || _mans.indexOf(2026) > -1 || _mans.indexOf(2086) > -1 || _mans.indexOf(2096) > -1)
         {
            _mans.push(2061);
         }
         if(_mans.indexOf(2086) > -1)
         {
            _mans.push(2062);
         }
         if(_mans.indexOf(2082) > -1)
         {
            _mans.push(2033);
         }
         _mans = ManModelManager.getIns().checkTakeOtherMan(_mans);
         if(bp.Config.preloadMonsterRes && bp.Config.preloadMonsterRes.length > 0)
         {
            _loc1_ = true;
            if(bp.Config && bp && bp.Config.isHalo())
            {
               _loc1_ = false;
            }
            if(_loc1_)
            {
               _loc18_ = 0;
               while(_loc18_ < bp.Config.preloadMonsterRes.length)
               {
                  _loc47_ = bp.Config.preloadMonsterRes[_loc18_];
                  if(_loc47_.hasOwnProperty("mRandom"))
                  {
                     _loc25_ = ArrayUtils.randNum(0,_loc47_.mIds.length - 1);
                     _loc25_.length = _loc47_.mRandom;
                     _loc38_ = 0;
                     while(_loc38_ < _loc25_.length)
                     {
                        _loc5_ = int(_loc25_[_loc38_]);
                        _loc17_ = 0;
                        while(_loc17_ < _loc47_.mNums[_loc5_])
                        {
                           bp.addRandomMonsterBirth(_loc47_.birthId,_loc47_.mIds[_loc5_]);
                           _mans.push(_loc47_.mIds[_loc5_]);
                           _loc17_++;
                        }
                        _loc38_++;
                     }
                  }
                  _loc18_++;
               }
            }
            bp;
         }
         else if(bp.Config.monsterID)
         {
            _mans = _mans.concat(bp.Config.monsterID);
            _loc49_ = 0;
            while(_loc49_ < _mans.length)
            {
               _mans[_loc49_] = Number(_mans[_loc49_]);
               _loc49_++;
            }
            if(CommonConfig.dungeonActivityMonsterIDs)
            {
               if(DungeonActivityProxy.getConfigById(bp.Config.id) && ActivityManager.getIns().getDataOtherState(ActivityCommon.xiongShouId) != 1)
               {
                  _loc28_ = CommonConfig.dungeonActivityMonsterIDs.split(";");
                  _loc11_ = 0;
                  while(_loc11_ < _loc28_.length)
                  {
                     _mans.push(Number(_loc28_[_loc11_]));
                     _loc11_++;
                  }
               }
            }
         }
         if(bp.preloadMonsterIds)
         {
            _loc16_ = 0;
            while(_loc16_ < bp.preloadMonsterIds.length)
            {
               _mans.push(bp.preloadMonsterIds[_loc16_]);
               _loc16_++;
            }
         }
         if(_mans.indexOf(1800323) > -1)
         {
            _mans.push(100901);
            _mans.push(101001);
         }
         else if(_mans.indexOf(1800223) > -1)
         {
            _mans.push(100901);
            _mans.push(101001);
         }
         if(_mans.indexOf(1700101) > -1 || _mans.indexOf(1700104) > -1)
         {
            _mans.push(1700103,1700106,1700102,1700105);
         }
         var _loc36_:int = int(_mans.length);
         _loc45_ = 0;
         while(_loc45_ < _loc36_)
         {
            _loc6_ = ManModelManager.getIns().getManById(_mans[_loc45_]).addOtherMid;
            if(_loc6_ && _loc6_.length > 0)
            {
               _loc2_ = 0;
               while(_loc2_ < _loc6_.length)
               {
                  this._mans.push(Number(_loc6_[_loc2_]));
                  _loc2_++;
               }
            }
            _loc45_++;
         }
         _loc20_ = 0;
         while(_loc20_ < bp.users.length)
         {
            _loc12_ = bp.users[_loc20_] as UserVO;
            if(!(!_loc12_ || !_loc12_.equipments))
            {
               _loc37_ = _loc12_.equipments.fairy;
               if(_loc37_)
               {
                  _loc8_ = ModelManager.getFairyConfigVO(_loc37_.id,_loc37_.step);
                  _loc6_ = _loc8_.addOtherMid || [];
                  if(_loc6_ && _loc6_.length > 0)
                  {
                     _loc2_ = 0;
                     while(_loc2_ < _loc6_.length)
                     {
                        this._mans.push(Number(_loc6_[_loc2_]));
                        _loc2_++;
                     }
                  }
               }
               _loc33_ = _loc12_.equipments.amulet;
               if(_loc33_)
               {
                  if(_loc33_.id == 130160001)
                  {
                     this._mans.push(401402);
                  }
                  else if(_loc33_.id == 130160002)
                  {
                     this._mans.push(401405);
                  }
               }
            }
            _loc20_++;
         }
         _loc29_ = getMansURls(_mans);
         _loc29_ = _loc29_.concat(getPetsURls(this._pets));
         _loc38_ = 0;
         while(_loc38_ < bp.users.length)
         {
            _loc12_ = UserVO(bp.users[_loc38_]);
            if(!(!bp.users[_loc38_] || bp.users[_loc38_].isNotJoinBattle))
            {
               _loc29_ = _loc29_.concat(getRoleAllSkillAssUrl(bp.users[_loc38_].configVo.skills)[0]);
               bp.users[_loc38_].updateWingSkill();
               if(bp.users[_loc38_].equipments && bp.users[_loc38_].equipments.wing)
               {
                  _loc13_ = int(_loc12_.equipments.wing.wingSkillId || 0);
                  _loc13_ = int(_loc12_.wingSkill || _loc13_);
                  if(_loc13_)
                  {
                     _loc10_ = SkillModelManager.getIns().getSkillConfigVOByID(_loc13_);
                     _loc48_ = ResourceManager.getIns().getResourceByID(_loc10_.resourceId);
                     if(_loc48_.battle != null)
                     {
                        _loc29_.push(_loc48_.getManBattleURL());
                     }
                  }
               }
            }
            _loc38_++;
         }
         if(bp.Config.isUnionBoss() || bp.Config.isUnionBossWait() || bp.Config.isWorldBoss())
         {
            _loc15_ = 0;
            while(_loc15_ < _mans.length)
            {
               if(UserModelManager.getIns().isRole(_mans[_loc15_]))
               {
                  _loc29_ = _loc29_.concat(getRoleAllSkillAssUrl(ManModelManager.getIns().getManById(_mans[_loc15_]).skills)[0]);
               }
               _loc15_++;
            }
         }
         var _loc31_:Vector.<int> = bp.Config.itemIds;
         if(_loc31_)
         {
            _loc39_ = 0;
            while(_loc39_ < _loc31_.length)
            {
               _loc30_ = _loc31_[_loc39_];
               if(_loc30_ != 0)
               {
                  _loc34_ = ItemModelManager.getIns().getDunItemById(_loc30_);
                  if(_loc34_)
                  {
                     _loc48_ = ResourceManager.getIns().getResourceByID(_loc34_.resourceId);
                     _loc14_ = _loc48_.getItemURL();
                     if(_loc14_)
                     {
                        _loc29_.push(_loc14_);
                        _items.push(_loc48_);
                        if(_loc48_.battle)
                        {
                           _loc29_.push(_loc48_.getItemBattleURL());
                        }
                     }
                  }
                  else
                  {
                     _loc50_ = ItemVoManager.getIns().getPropVoById(_loc30_);
                     if(_loc50_)
                     {
                        _loc48_ = ResourceManager.getIns().getResourceByID(_loc50_.resourceId);
                        if(_loc48_ && _loc48_.icon1 != null)
                        {
                           _loc14_ = _loc48_.getIcon1Url();
                        }
                        if(_loc14_)
                        {
                           _loc52_.push(_loc14_);
                           _props.push(_loc48_);
                        }
                     }
                  }
               }
               _loc39_++;
            }
         }
         var _loc24_:Array = [];
         _mans = ArrayUtils.filterKeepOne(_mans);
         _loc41_ = 0;
         while(_loc41_ < _mans.length)
         {
            _loc53_ = int(_mans[_loc41_]);
            _loc26_ = ManModelManager.getIns().getManById(_loc53_);
            if(_loc26_.boss == 1)
            {
               for each(_loc19_ in _loc26_.skills)
               {
                  if(_loc19_.dialogIcon && _loc19_.dialogIcon != "")
                  {
                     _loc52_.push(AssetsURL.getDialogIcon(_loc19_.dialogIcon));
                  }
               }
            }
            _loc41_++;
         }
         _loc20_ = 0;
         while(_loc20_ < bp.users.length)
         {
            _loc12_ = bp.users[_loc20_] as UserVO;
            if(!(!_loc12_ || !_loc12_.equipments))
            {
               _loc37_ = _loc12_.equipments.amulet;
               if(_loc37_)
               {
                  _loc48_ = ModelManager.getMagicWeaponResVo(_loc37_.id);
                  if(_loc48_)
                  {
                     _loc29_.push(_loc48_.getManNormalURL());
                     _magicWeaponRes.push(_loc48_);
                  }
                  if(_loc37_.configVo && false)
                  {
                     _loc9_ = _loc37_.configVo as MagicweaponVo;
                     _loc42_ = [_loc9_.effect1,_loc9_.effect2,_loc9_.effect3,_loc9_.effect4,_loc9_.effect5];
                     _loc41_ = 1;
                     while(_loc41_ <= _loc42_.length)
                     {
                        _loc19_ = SkillModelManager.getIns().getSkillConfigVOByID(_loc42_[_loc41_ - 1]);
                        if(_loc19_)
                        {
                           if(!SkillProxy.hasSkillParamBySkid(_loc19_.id))
                           {
                              _loc29_.push(AssetsURL.getAssetsUrlBySkc(_loc19_));
                           }
                        }
                        _loc41_++;
                     }
                  }
               }
               _loc37_ = _loc12_.equipments.fairy;
               if(_loc37_)
               {
                  _loc48_ = ModelManager.getFairyResVo(_loc37_.id,_loc37_.step);
                  if(_loc48_)
                  {
                     _loc29_.push(_loc48_.getManNormalURL());
                     if(_loc48_.battle)
                     {
                        _loc29_.push(_loc48_.getManBattleURL());
                     }
                     _fairyRes.push(_loc48_);
                  }
                  _loc8_ = ModelManager.getFairyConfigVO(_loc37_.id,_loc37_.step);
                  _loc6_ = _loc8_.addOtherMid || [];
                  if(_loc6_ && _loc6_.length > 0)
                  {
                     _loc2_ = 0;
                     while(_loc2_ < _loc6_.length)
                     {
                        this._mans.push(Number(_loc6_[_loc2_]));
                        _loc2_++;
                     }
                  }
               }
            }
            _loc20_++;
         }
         _loc41_ = 0;
         while(_loc41_ < _loc29_.length)
         {
            _loc23_ = "bytes";
            if(_loc29_[_loc41_].indexOf(".png") > -1)
            {
               _loc23_ = "pic";
            }
            _bun.Add(_loc29_[_loc41_],_loc23_);
            _loc41_++;
         }
         _loc21_ = 0;
         while(_loc21_ < _loc52_.length)
         {
            _bun.Add(_loc52_[_loc21_],"pic");
            AssetManager.getIns().addBattleByUrl(_loc52_[_loc21_]);
            _loc21_++;
         }
         _loc21_ = 0;
         while(_loc21_ < this._sounds.length)
         {
            _bun.Add(this._sounds[_loc21_],"sound");
            AssetManager.getIns().addBattleByUrl(this._sounds[_loc21_]);
            _loc21_++;
         }
      }
      
      private function onGetMaster(param1:Object) : void
      {
         var _loc6_:int = 0;
         var _loc5_:Array = null;
         var _loc9_:int = 0;
         var _loc4_:int = 0;
         var _loc2_:RoleConfigVO = null;
         var _loc8_:* = null;
         _loc9_ = 0;
         var _loc7_:int = 0;
         bp.addMaster(param1.user);
         if(bp.users.length > 1)
         {
            bp.addMaster(param1.user);
         }
         _loc6_ = 0;
         while(_loc6_ < bp.masters.length)
         {
            if(!(!bp.masters[_loc6_] || bp.masters[_loc6_].isNotJoinBattle))
            {
               _mans.push(bp.masters[_loc6_].charId);
               this.checkTakeOtherMan();
               _loc5_ = getMansURls(_mans);
               _loc5_ = _loc5_.concat(getRoleAllSkillAssUrl(bp.masters[_loc6_].configVo.skills)[0]);
               if(_mans.indexOf(2011) > -1 || _mans.indexOf(2081) > -1)
               {
                  _mans.push(2041);
               }
               if(_mans.indexOf(2081) > -1)
               {
                  _mans.push(2051);
               }
               if(_mans.indexOf(2002) > -1 || _mans.indexOf(2012) > -1 || _mans.indexOf(2022) > -1)
               {
                  _mans.push(2032,2042);
               }
               if(_mans.indexOf(2022) > -1 || _mans.indexOf(2092) > -1)
               {
                  _mans.push(2052);
               }
               if(_mans.indexOf(2024) > -1 || _mans.indexOf(2094) > -1)
               {
                  _mans.push(2034);
                  _mans.push(2054);
               }
               if(_mans.indexOf(2006) > -1 || _mans.indexOf(2016) > -1 || _mans.indexOf(2026) > -1 || _mans.indexOf(2086) > -1 || _mans.indexOf(2096) > -1)
               {
                  _mans.push(2061);
               }
               if(_mans.indexOf(2086) > -1)
               {
                  _mans.push(2062);
               }
               _loc9_ = 0;
               while(_loc9_ < _mans.length)
               {
                  _loc4_ = int(_mans[_loc9_]);
                  _loc2_ = ManModelManager.getIns().getManById(_loc4_);
                  _loc9_++;
               }
               _loc9_ = 0;
               while(_loc9_ < _loc5_.length)
               {
                  _bun.Add(_loc5_[_loc9_],"bytes");
                  _loc9_++;
               }
            }
            _loc6_++;
         }
         _loc7_ = 0;
         while(_loc7_ < _needTakeMasterTk.length)
         {
            _needTakeMasterTk[_loc7_].setMaster(bp.masters[_loc7_]);
            _loc7_++;
         }
         SimpleTextLog.getIns().log2("师傅加载完成");
         _bun.start();
      }
      
      private function checkTakeOtherMan() : void
      {
         if(_mans.indexOf(2011) > -1 || _mans.indexOf(2081) > -1)
         {
            _mans.push(2041);
         }
         if(_mans.indexOf(2081) > -1)
         {
            _mans.push(2051);
         }
         if(_mans.indexOf(2002) > -1 || _mans.indexOf(2012) > -1 || _mans.indexOf(2022) > -1)
         {
            _mans.push(2032,2042);
         }
         if(_mans.indexOf(2022) > -1 || _mans.indexOf(2092) > -1)
         {
            _mans.push(2052);
         }
         if(_mans.indexOf(2024) > -1 || _mans.indexOf(2094) > -1)
         {
            _mans.push(2034);
            _mans.push(2054);
         }
         if(_mans.indexOf(2006) > -1 || _mans.indexOf(2016) > -1 || _mans.indexOf(2026) > -1 || _mans.indexOf(2086) > -1 || _mans.indexOf(2096) > -1)
         {
            _mans.push(2061);
         }
         if(_mans.indexOf(2086) > -1)
         {
            _mans.push(2062);
         }
      }
      
      private function getRoleAllSkillAssUrl(param1:Dictionary) : Array
      {
         var _loc5_:ResourceVO = null;
         var _loc6_:int = 0;
         var _loc2_:Array = [];
         var _loc4_:Array = [];
         if(GameData.isDebug)
         {
         }
         for each(var _loc3_:SkillConfigVO in param1)
         {
            if(_loc3_ && _loc3_.resourceId > 0)
            {
               _loc5_ = ResourceManager.getIns().getResourceByID(_loc3_.resourceId);
               if(_loc5_.battle != null)
               {
                  _loc2_.push(_loc5_.getManBattleURL());
                  _loc4_.push({
                     "url":_loc5_.getManBattleURL(),
                     "type":_loc5_.resourceType || 11
                  });
               }
               if(_loc5_.battle2 != null)
               {
                  _loc2_ = _loc2_.concat(_loc5_.getManBattle2URLs());
                  _loc6_ = 0;
                  while(_loc6_ < _loc5_.getManBattle2URLs().length)
                  {
                     _loc4_.push({
                        "url":_loc5_.getManBattle2URLs()[_loc6_],
                        "type":_loc5_.resourceType || 11
                     });
                     _loc6_++;
                  }
               }
            }
         }
         return [_loc2_,_loc4_];
      }
      
      private function onLoadProgress(... rest) : void
      {
         var _loc3_:Number = Number(rest[0][0]);
         var _loc2_:Number = Number(rest[0][1]);
         if(loadingMc)
         {
            loadingMc.update(_loc3_,"正在加载...\t(" + _loc2_ + ")\t");
         }
         if(this.vs)
         {
            if(getTimer() - _lastTime > 3000)
            {
               _lastTime = getTimer();
               if(getProxy())
               {
                  _loc3_ = int(50 - rest[0][1]);
                  if(_loc3_ < 0)
                  {
                     _loc3_ = 0;
                  }
                  if(this.isRobot)
                  {
                     on_event_onLoadingProgress({
                        "playerId":-1,
                        "percent":_loc3_
                     });
                  }
                  else
                  {
                     getProxy().notify("room.waitingRoomHandler.loadingProgress",{
                        "roomId":this.roomId,
                        "percent":_loc3_,
                        "version":1
                     });
                  }
               }
            }
         }
      }
      
      private function onIoError(param1:String) : void
      {
      }
      
      public function destroy() : void
      {
         var _loc1_:Sprite = null;
         if(loadingMc)
         {
            loadingMc.destroy();
         }
         loadingMc = null;
         if(vsLoadingBars)
         {
            while(vsLoadingBars.length > 0)
            {
               _loc1_ = vsLoadingBars.shift();
               if(_loc1_ && _loc1_.parent && _loc1_.parent.contains(_loc1_))
               {
                  _loc1_.parent.removeChild(_loc1_);
               }
            }
         }
         if(_timeOutTxt && _timeOutTxt.parent.parent.contains(_timeOutTxt.parent))
         {
            _timeOutTxt.parent.parent.removeChild(_timeOutTxt.parent);
            _timeOutTxt = null;
         }
         EventManager.off("battle_start",this.on_event_enter_battle);
         EventManager.off("event_enter_battle_error",this.on_event_enter_battle_error);
         EventManager.off("onLoadingProgress",this.on_event_onLoadingProgress);
         this._bun = null;
         this._fairyRes = null;
         this._magicWeaponRes = null;
         this._items = null;
         this._props = null;
         this._sounds = null;
         this._pets = null;
         this._needTakeMasterTk = null;
         this._mans = null;
         this._pets = null;
         this._bun = null;
         this.aniPath = null;
         this.bp = null;
      }
      
      private function onLoadC(param1:*) : void
      {
         var _loc22_:AssetItem = null;
         var _loc25_:ManResourceVO = null;
         var _loc2_:ResourceVO = null;
         var _loc32_:int = 0;
         var _loc40_:int = 0;
         var _loc46_:int = 0;
         var _loc5_:int = 0;
         var _loc9_:ManResourceVO = null;
         var _loc8_:int = 0;
         var _loc18_:Array = null;
         var _loc24_:Array = null;
         var _loc19_:Array = null;
         var _loc34_:String = null;
         var _loc30_:String = null;
         var _loc15_:Dictionary = null;
         var _loc20_:Array = null;
         var _loc45_:ManResourceVO = null;
         var _loc27_:int = 0;
         var _loc38_:int = 0;
         var _loc10_:UserVO = null;
         var _loc11_:int = 0;
         var _loc12_:SkillConfigVO = null;
         var _loc35_:ResourceVO = null;
         var _loc17_:String = null;
         var _loc4_:Array = null;
         var _loc3_:RoleConfigVO = null;
         var _loc33_:int = 0;
         var _loc23_:ResourceVO = null;
         _loc46_ = 0;
         _loc8_ = 0;
         var _loc39_:int = 0;
         var _loc21_:PetUserVO = null;
         var _loc43_:Array = null;
         var _loc31_:String = null;
         _loc46_ = 0;
         _loc8_ = 0;
         _loc46_ = 0;
         _loc45_ = null;
         var _loc44_:int = 0;
         _loc20_ = null;
         _loc45_ = null;
         _loc27_ = 0;
         var _loc26_:Object = null;
         _loc12_ = null;
         _loc35_ = null;
         _loc17_ = null;
         var _loc14_:int = 0;
         var _loc29_:ResourceVO = null;
         _loc8_ = 0;
         _loc29_ = null;
         var _loc37_:int = 0;
         var _loc28_:int = 0;
         var _loc42_:int = 0;
         var _loc41_:int = 0;
         var _loc7_:uint = 0;
         _loc30_ = null;
         var _loc16_:ByteArray = null;
         _loc32_ = 0;
         _loc40_ = 0;
         var _loc36_:int = 0;
         _loc16_ = null;
         _bun = null;
         SimpleTextLog.getIns().log2("----------------------onLoadC");
         _mans = ArrayUtils.filterKeepOne(_mans);
         _loc32_ = 0;
         while(_loc32_ < _mans.length)
         {
            _loc40_ = int(_mans[_loc32_]);
            _loc2_ = ModelManager.getManResVO(_loc40_);
            _loc46_ = 0;
            while(_loc46_ < param1.length)
            {
               _loc22_ = param1[_loc46_];
               if(_loc2_.normal && _loc22_.url == _loc2_.getManNormalURL())
               {
                  ManResourceManager.getIns().BuildManResourceVOByLoad(_loc22_.url,_loc22_.data,_loc2_.resourceType,null);
               }
               if(_loc22_.url == _loc2_.getManBattleURL())
               {
                  _loc5_ = 11;
                  if(_loc2_.resourceType == 12)
                  {
                     _loc5_ = 12;
                  }
                  if(_loc2_.resourceType == 120)
                  {
                     _loc5_ = 120;
                  }
                  ManResourceManager.getIns().BuildManResourceVOByLoad(_loc22_.url,_loc22_.data,_loc5_,null);
               }
               _loc46_++;
            }
            _loc9_ = ManResourceManager.getIns().getResourceByURL(_loc2_.getManBattleURL());
            if(_loc2_.resourceType == 12 || _loc2_.resourceType == 120)
            {
               _loc9_ = ManResourceManager.getIns().getResourceByURL(_loc2_.getManNormalURL());
               if(_loc9_)
               {
                  _loc25_ = ManResourceManager.getIns().getResourceByURL(_loc2_.getManBattleURL());
                  if(_loc25_)
                  {
                     _loc9_.AddManResourceVo(_loc25_);
                  }
               }
            }
            if(_loc2_.battle2 != null)
            {
               for each(var _loc6_:String in _loc2_.getManBattle2URLs())
               {
                  _loc22_ = AssetManager.getIns().getAsset(_loc6_);
                  _loc8_ = 11;
                  if(_loc2_.resourceType == 12)
                  {
                     _loc8_ = 12;
                  }
                  else if(_loc2_.resourceType == 120)
                  {
                     _loc8_ = 120;
                  }
                  ManResourceManager.getIns().BuildManResourceVOByLoad(_loc6_,_loc22_.data,_loc8_,null);
                  _loc25_ = ManResourceManager.getIns().getResourceByURL(_loc6_);
                  _loc9_.AddManResourceVo(_loc25_);
               }
            }
            if(_loc2_.battle12 != null)
            {
               _loc9_;
               _loc18_ = _loc2_.getManBattle12URLs();
               _loc24_ = [];
               _loc19_ = [];
               while(_loc18_.length > 0)
               {
                  _loc30_ = _loc18_.shift();
                  if(!_loc34_)
                  {
                     _loc34_ = _loc30_;
                  }
                  SimpleTextLog.getIns().log2("battle12 url",_loc30_);
                  if(_loc24_.length < 4)
                  {
                     _loc22_ = AssetManager.getIns().getAsset(_loc30_);
                     _loc24_.push(_loc22_.data);
                     _loc19_.push(_loc30_);
                  }
                  if(_loc24_.length == 4)
                  {
                     ManResourceManager.getIns().BuildManResourceVOByLoad(_loc34_,_loc22_.data,12,null,_loc24_);
                     _loc24_ = [];
                     _loc34_ = null;
                  }
               }
               for each(_loc6_ in undefined)
               {
               }
            }
            _loc15_ = ManModelManager.getIns().getManById(_mans[_loc32_]).skills;
            _loc20_ = getRoleAllSkillAssUrl(_loc15_)[1];
            _loc45_ = ManResourceManager.getIns().getResourceByURL(ModelManager.getManBattleUrl(_mans[_loc32_]));
            _loc27_ = 0;
            while(_loc27_ < _loc20_.length)
            {
               _loc22_ = AssetManager.getIns().getAsset(_loc20_[_loc27_].url);
               if(_loc22_)
               {
                  ManResourceManager.getIns().BuildManResourceVOByLoad(_loc20_[_loc27_].url,_loc22_.data,_loc20_[_loc27_].type,null);
                  _loc25_ = ManResourceManager.getIns().getResourceByURL(_loc20_[_loc27_].url);
                  if(_loc45_)
                  {
                     _loc45_.AddManResourceVo(_loc25_);
                  }
               }
               _loc27_++;
            }
            if(UserModelManager.getIns().isRole(_mans[_loc32_]))
            {
               _loc38_ = 0;
               while(_loc38_ < bp.users.length)
               {
                  _loc10_ = UserVO(bp.users[_loc38_]);
                  if(!(!_loc10_ || _loc10_.isNotJoinBattle))
                  {
                     if(_loc10_.equipments && _loc10_.equipments.wing)
                     {
                        _loc11_ = int(_loc10_.equipments.wing.wingSkillId || 0);
                        _loc11_ = int(_loc10_.wingSkill || _loc11_);
                        if(_loc11_ > 0)
                        {
                           _loc12_ = SkillModelManager.getIns().getSkillConfigVOByID(_loc11_);
                           _loc35_ = ResourceManager.getIns().getResourceByID(_loc12_.resourceId);
                           if(_loc35_.battle != null)
                           {
                              _loc17_ = _loc35_.getManBattleURL();
                              _loc22_ = AssetManager.getIns().getAsset(_loc17_);
                              SimpleTextLog.getIns().log("r.id================" + _loc35_.id);
                              SimpleTextLog.getIns().log(_loc22_);
                              SimpleTextLog.getIns().log(_loc17_);
                              ManResourceManager.getIns().BuildManResourceVOByLoad(_loc17_,_loc22_.data,_loc35_.resourceType,null);
                              _loc25_ = ManResourceManager.getIns().getResourceByURL(_loc17_);
                              _loc25_.owner = "wing";
                           }
                        }
                     }
                  }
                  _loc38_++;
               }
            }
            _loc4_ = [];
            _loc3_ = ManModelManager.getIns().getManById(_loc40_);
            if(_loc3_ is PetConfigVO)
            {
               _loc33_ = int(PetConfigVO(_loc3_).resource_female);
               _loc23_ = ResourceManager.getIns().getResourceByID(_loc33_);
               if(_loc23_)
               {
                  _loc46_ = 0;
                  while(_loc46_ < param1.length)
                  {
                     _loc22_ = param1[_loc46_];
                     if(_loc22_.url == _loc23_.getManNormalURL())
                     {
                        ManResourceManager.getIns().BuildManResourceVOByLoad(_loc22_.url,_loc22_.data,_loc2_.resourceType,null);
                     }
                     if(_loc22_.url == _loc23_.getManBattleURL())
                     {
                        _loc8_ = 11;
                        if(_loc2_.resourceType == 12)
                        {
                           _loc8_ = 12;
                           _loc4_.push([_loc23_.getManNormalURL(),_loc23_.getManBattleURL()]);
                        }
                        if(_loc2_.resourceType == 120)
                        {
                           _loc8_ = 120;
                           _loc4_.push([_loc23_.getManNormalURL(),_loc23_.getManBattleURL()]);
                        }
                        ManResourceManager.getIns().BuildManResourceVOByLoad(_loc22_.url,_loc22_.data,_loc8_,null);
                     }
                     _loc46_++;
                  }
               }
            }
            _loc32_++;
         }
         _loc39_ = 0;
         while(_loc39_ < this._pets.length)
         {
            _loc21_ = this._pets[_loc39_];
            _loc43_ = _loc21_.getResourceUrls();
            _loc2_ = _loc21_.getResourceVo();
            if(_loc21_.equipments && _loc21_.equipments.petElf)
            {
               _loc31_ = _loc21_.getPetelfUrl();
            }
            _loc46_ = 0;
            while(_loc46_ < param1.length)
            {
               _loc22_ = param1[_loc46_];
               if(_loc22_.url == _loc43_[0][0])
               {
                  ManResourceManager.getIns().BuildManResourceVOByLoad(_loc22_.url,_loc22_.data,_loc2_.resourceType,null);
               }
               if(_loc22_.url == _loc43_[1][0])
               {
                  _loc8_ = 11;
                  if(_loc2_.resourceType == 12)
                  {
                     _loc8_ = 12;
                     _loc4_.push([_loc43_[0][0],_loc43_[1][0]]);
                  }
                  if(_loc2_.resourceType == 120)
                  {
                     _loc8_ = 120;
                     _loc4_.push([_loc43_[0][0],_loc43_[1][0]]);
                  }
                  ManResourceManager.getIns().BuildManResourceVOByLoad(_loc22_.url,_loc22_.data,_loc8_,null);
               }
               if(_loc22_.url == _loc31_)
               {
                  ManResourceManager.getIns().BuildManResourceVOByLoad(_loc22_.url,_loc22_.data,12,null);
               }
               _loc46_++;
            }
            _loc39_++;
         }
         _loc46_ = 0;
         while(_loc46_ < _loc4_.length)
         {
            _loc45_ = ManResourceManager.getIns().getResourceByURL(_loc4_[_loc46_][0]);
            _loc25_ = ManResourceManager.getIns().getResourceByURL(_loc4_[_loc46_][1]);
            _loc45_.AddManResourceVo(_loc25_);
            _loc46_++;
         }
         _loc44_ = 0;
         while(_loc44_ < bp.users.length)
         {
            if(!(!bp.users[_loc44_] || bp.users[_loc44_].isNotJoinBattle))
            {
               _loc20_ = getRoleAllSkillAssUrl(bp.users[_loc44_].configVo.skills)[0];
               _loc45_ = ManResourceManager.getIns().getResourceByURL(ModelManager.getManBattleUrl(bp.users[_loc44_].charId));
               _loc27_ = 0;
               while(_loc27_ < _loc20_.length)
               {
                  _loc22_ = AssetManager.getIns().getAsset(_loc20_[_loc27_]);
                  if(_loc22_)
                  {
                     ManResourceManager.getIns().BuildManResourceVOByLoad(_loc20_[_loc27_],_loc22_.data,11,null);
                     _loc25_ = ManResourceManager.getIns().getResourceByURL(_loc20_[_loc27_]);
                     _loc45_.AddManResourceVo(_loc25_);
                  }
                  _loc27_++;
               }
               if(bp.users[_loc44_].getWingSkill())
               {
                  _loc26_ = bp.users[_loc44_].getWingSkill();
                  _loc12_ = SkillModelManager.getIns().getSkillConfigVOByID(_loc26_.skillId);
                  _loc35_ = ResourceManager.getIns().getResourceByID(_loc12_.resourceId);
                  if(_loc35_.battle != null)
                  {
                     _loc17_ = _loc35_.getManBattleURL();
                     _loc22_ = AssetManager.getIns().getAsset(_loc17_);
                     ManResourceManager.getIns().BuildManResourceVOByLoad(_loc17_,_loc22_.data,_loc35_.resourceType,null);
                     _loc25_ = ManResourceManager.getIns().getResourceByURL(_loc17_);
                     _loc25_.owner = "wing";
                  }
               }
               if(bp.users[_loc44_].isPetPk)
               {
                  _loc14_ = bp.users[_loc44_].configVo.resourceId;
                  if(bp.users[_loc44_] is PetUserVO && PetUserVO(bp.users[_loc44_]).sex == 2)
                  {
                     _loc14_ = int(PetConfigVO(bp.users[_loc44_].configVo).resource_female);
                  }
                  _loc29_ = ResourceManager.getIns().getResourceByID(_loc14_);
                  if(bp.users[_loc44_] is PetUserVO)
                  {
                     _loc29_ = PetUserVO(bp.users[_loc44_]).getResourceVo();
                  }
                  _loc8_ = 11;
                  if(_loc29_.resourceType == 12)
                  {
                     _loc8_ = 12;
                  }
                  else if(_loc29_.resourceType == 120)
                  {
                     _loc8_ = 120;
                  }
                  ManResourceManager.getIns().BuildManResourceVOByLoad(_loc29_.getManNormalURL(),AssetManager.getIns().getAsset(_loc29_.getManNormalURL()).data,_loc29_.resourceType,null);
                  ManResourceManager.getIns().BuildManResourceVOByLoad(_loc29_.getManBattleURL(),AssetManager.getIns().getAsset(_loc29_.getManBattleURL()).data,_loc8_,null);
                  if(_loc29_.resourceType == 12 || _loc29_.resourceType == 120)
                  {
                     _loc45_ = ManResourceManager.getIns().getResourceByURL(_loc29_.getManNormalURL());
                     _loc25_ = ManResourceManager.getIns().getResourceByURL(_loc29_.getManBattleURL());
                     _loc45_.AddManResourceVo(_loc25_);
                  }
               }
            }
            _loc44_++;
         }
         _loc28_ = 0;
         while(_loc28_ < _items.length)
         {
            _loc29_ = _items[_loc28_];
            if(_loc29_)
            {
               _loc22_ = AssetManager.getIns().getAsset(_loc29_.getItemURL());
               _loc37_ = _loc29_.resourceType;
               ManResourceManager.getIns().BuildManResourceVOByLoad(_loc22_.url,_loc22_.data,_loc37_,null);
               if(_loc29_.battle)
               {
                  _loc22_ = AssetManager.getIns().getAsset(_loc29_.getItemBattleURL());
                  ManResourceManager.getIns().BuildManResourceVOByLoad(_loc22_.url,_loc22_.data,11,null);
               }
            }
            _loc28_++;
         }
         _loc42_ = 0;
         while(_loc42_ < _magicWeaponRes.length)
         {
            _loc29_ = _magicWeaponRes[_loc42_];
            if(_loc29_)
            {
               _loc22_ = AssetManager.getIns().getAsset(_loc29_.getManNormalURL());
               _loc37_ = _loc29_.resourceType;
               ManResourceManager.getIns().BuildManResourceVOByLoad(_loc22_.url,_loc22_.data,_loc37_,null);
            }
            _loc42_++;
         }
         _loc41_ = 0;
         while(_loc41_ < _loc20_.length)
         {
            _loc29_ = _fairyRes[_loc41_];
            if(_loc29_)
            {
               _loc22_ = AssetManager.getIns().getAsset(_loc29_.getManNormalURL());
               _loc37_ = _loc29_.resourceType;
               ManResourceManager.getIns().BuildManResourceVOByLoad(_loc22_.url,_loc22_.data,_loc37_,null);
               _loc7_ = 11;
               if(_loc37_ == 12)
               {
                  _loc7_ = 12;
               }
               else if(_loc37_ == 120)
               {
                  _loc7_ = 120;
               }
               if(_loc29_.battle)
               {
                  ManResourceManager.getIns().BuildManResourceVOByLoad(_loc29_.getManBattleURL(),AssetManager.getIns().getAsset(_loc29_.getManBattleURL()).data,_loc7_,null);
               }
            }
            _loc41_++;
         }
         _loc30_ = ResourceManager.getIns().getAssetURLByName("mission2");
         _loc16_ = AssetManager.getIns().getAsset(_loc30_).data;
         ManResourceManager.getIns().BuildManResourceVOByLoad(_loc30_,_loc16_,11,null);
         if(bp.Config.isPetBrawl())
         {
            _loc30_ = ResourceManager.getIns().getAssetURLByName(AssetName.PET_BRAWL);
            _loc16_ = AssetManager.getIns().getAsset(_loc30_).data;
            ManResourceManager.getIns().BuildManResourceVOByLoad(_loc30_,_loc16_,120,null);
         }
         var _loc13_:Array = this.bp.manObjects || [];
         _loc32_ = 0;
         while(_loc32_ < _loc13_.length)
         {
            _loc40_ = int(_loc13_[_loc32_].charId);
            _loc29_ = ModelManager.getManResVO(_loc40_);
            _loc22_ = AssetManager.getIns().getAsset(_loc29_.getManNormalURL());
            if(_loc22_)
            {
               ManResourceManager.getIns().BuildManResourceVOByLoad(_loc22_.url,_loc22_.data,_loc29_.resourceType,null);
            }
            _loc32_++;
         }
         _loc36_ = 0;
         while(_loc36_ < _build120.length)
         {
            _loc30_ = _build120[_loc36_];
            _loc16_ = AssetManager.getIns().getAsset(_loc30_).data;
            ManResourceManager.getIns().BuildManResourceVOByLoad(_loc30_,_loc16_,120,null);
            _loc36_++;
         }
         if(bp.isLh)
         {
            NewBattleHander.getIns().loadComplete();
         }
         GameFrame.stage.addEventListener("enterFrame",onEnter);
      }
      
      protected function onEnter(param1:Event) : void
      {
         var _loc3_:Array = null;
         var _loc2_:int = 0;
         if(!_isAsseReady)
         {
            if(ManResourceManager.getIns().isAllReady)
            {
               _isAsseReady = true;
               if(loadingMc)
               {
                  loadingMc.update(1,"初始化完成,准备进入");
               }
               GameFrame.stage.removeEventListener("enterFrame",onEnter);
               this.dispatchEvent(new Event("event_asset_load_complete"));
               if(this.vs)
               {
                  checkBuildPer();
               }
            }
            else
            {
               if(loadingMc)
               {
                  _loc3_ = ManResourceManager.getIns().getReadyPerArr();
                  loadingMc.update(_loc3_[0] / _loc3_[1],"关卡初始化中...");
               }
               if(this.vs)
               {
                  checkBuildPer();
               }
            }
            if(_timeOutTxt)
            {
               _loc2_ = 90 - int((getTimer() - _lastTimeOut) / 1000);
               _timeOutTxt.text = _loc2_ + "";
            }
         }
      }
      
      private function checkBuildPer() : void
      {
         var _loc2_:Array = ManResourceManager.getIns().getReadyPerArr();
         var _loc1_:Number = _loc2_[0] / _loc2_[1];
         if(_loc1_ > 1)
         {
            _loc1_ = 1;
         }
         if(getTimer() - _lastTime > 1000 || _loc1_ == 1)
         {
            _lastTime = getTimer();
            if(this.isRobot)
            {
               on_event_onLoadingProgress({
                  "playerId":-1,
                  "percent":50 + _loc1_ * 50
               });
            }
            else if(getProxy())
            {
               getProxy().notify("room.waitingRoomHandler.loadingProgress",{
                  "roomId":this.roomId,
                  "percent":50 + _loc1_ * 50,
                  "version":1
               });
            }
         }
      }
      
      private function getMansURls(param1:Array) : Array
      {
         var _loc8_:int = 0;
         var _loc6_:int = 0;
         var _loc3_:RoleConfigVO = null;
         var _loc4_:int = 0;
         var _loc5_:ResourceVO = null;
         var _loc7_:String = null;
         var _loc2_:Array = [];
         _loc8_ = 0;
         while(_loc8_ < param1.length)
         {
            _loc6_ = int(param1[_loc8_]);
            _loc3_ = ManModelManager.getIns().getManById(_loc6_);
            _loc4_ = _loc3_.resourceId;
            _loc5_ = ResourceManager.getIns().getResourceByID(_loc4_);
            if(_loc5_.normal)
            {
               _loc2_ = _loc2_.concat(_loc5_.getManNormalURL());
            }
            if(_loc5_.battle)
            {
               _loc2_ = _loc2_.concat(_loc5_.getManBattleURL());
            }
            if(_loc5_.battle2 != null)
            {
               _loc2_ = _loc2_.concat(_loc5_.getManBattle2URLs());
            }
            if(_loc5_.battle12 != null)
            {
               _loc2_ = _loc2_.concat(_loc5_.getManBattle12URLs());
            }
            if(_loc3_ is PetConfigVO)
            {
               _loc4_ = int(PetConfigVO(_loc3_).resource_female);
               _loc5_ = ResourceManager.getIns().getResourceByID(_loc4_);
               if(_loc5_)
               {
                  _loc2_ = _loc2_.concat(_loc5_.getManNormalURL());
                  if(_loc5_.battle)
                  {
                     _loc2_ = _loc2_.concat(_loc5_.getManBattleURL());
                  }
               }
            }
            if(_loc3_.skills)
            {
               _loc2_ = _loc2_.concat(getRoleAllSkillAssUrl(_loc3_.skills)[0]);
            }
            _loc7_ = _loc5_.sound;
            if(_loc7_ && _loc7_ != "")
            {
               _loc7_ = _loc5_.getSoundUrl();
               this._sounds.push(_loc7_);
            }
            _loc8_++;
         }
         return _loc2_;
      }
      
      private function getPetsURls(param1:Array) : Array
      {
         var _loc6_:int = 0;
         var _loc3_:PetUserVO = null;
         var _loc5_:int = 0;
         var _loc2_:Array = [];
         _loc6_ = 0;
         while(_loc6_ < param1.length)
         {
            _loc3_ = param1[_loc6_];
            _loc2_ = _loc2_.concat(_loc3_.getResourceUrls()[3]);
            if(_loc3_ && _loc3_.configVo.addOtherMid)
            {
               _loc5_ = 0;
               while(_loc5_ < _loc3_.configVo.addOtherMid.length)
               {
                  this._mans.push(Number(_loc3_.configVo.addOtherMid[_loc5_]));
                  _loc2_ = _loc2_.concat(this.getMansURls([_loc3_.configVo.addOtherMid[_loc5_]]));
                  _loc5_++;
               }
            }
            if(_loc3_ && _loc3_.configVo && _loc3_.configVo.skills && false)
            {
               for each(var _loc4_:SkillConfigVO in _loc3_.configVo.skills)
               {
                  if(!SkillProxy.hasSkillParamBySkid(_loc4_.id))
                  {
                     _loc2_.push(AssetsURL.getAssetsUrlBySkc(_loc4_));
                  }
               }
            }
            if(_loc3_.equipments && _loc3_.equipments.petElf)
            {
               _loc2_.push(_loc3_.getPetelfUrl());
            }
            _loc6_++;
         }
         return _loc2_;
      }
      
      private function getProxy() : LoginSocketProxy
      {
         return ApplicationFacade.getInstance().retrieveProxy("LoginSocketProxy") as LoginSocketProxy;
      }
      
      public function createvOtherLoadingView(param1:Sprite) : Sprite
      {
         return param1;
      }
   }
}

