package controllers
{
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
   import com.wdcgame.net.AssetItem;
   import com.wdcgame.net.AssetManager;
   import com.wdcgame.net.AssetsURL;
   import com.wdcgame.utils.Alert;
   import com.wdcgame.utils.ArrayUtils;
   import com.wdcgame.utils.SimpleTextLog;
   import com.ywxgame.models.manager.ActivityManager;
   import com.ywxgame.models.manager.PersonalShowManager;
   import com.ywxgame.models.manager.TSManager;
   import flash.net.URLLoader;
   import flash.net.URLRequest;
   import flash.utils.ByteArray;
   import flash.utils.Dictionary;
   import localfix.AppearanceWarmup;
   import localfix.StageBoatWarmup;
   import localfix.StageTrace;
   import models.GameData;
   import models.configs.CommonConfig;
   import models.managers.BattleModelManager;
   import models.managers.CGModelManager;
   import models.managers.ModelManager;
   import models.managers.PetModelManamger;
   import models.managers.UserModelManager;
   import models.proxys.DungeonActivityProxy;
   import models.proxys.NewBattleHander;
   import models.vo.BattleLevelParam;
   import models.vo.PetConfigVO;
   import models.vo.PetUserVO;
   import models.vo.RequestVO;
   import models.vo.UserVO;
   import models.vo.fairy.FairyVo;
   import models.vo.module.ActivityCommon;
   import models.vo.module.ItemVoManager;
   import models.vo.module.MagicweaponVo;
   import models.vo.module.PropVo;
   import models.vo.pet.PetElfVo;
   import models.vo.players.ItemVo;
   import modules.unionWar.model.UnionWarManager;
   import modules.utils.CreateComponent;
   import org.moon.TipsManager;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class LoadBattleAssetCmd extends SimpleCommand
   {
      
      public static var OLD_MAN_RESOURCE:Array = [];
      
      private var _mans:Array;
      
      private var _elfRes:Array = [];
      
      private var _lastTime:Number;
      
      private var szurl:Array;
      
      private var _newarr:Array;
      
      private var bp:BattleLevelParam;
      
      private var _items:Array = [];
      
      private var _props:Array = [];
      
      private var _magicWeaponRes:Array = [];
      
      private var _hasRemoveTip:Boolean;
      
      private var _fairyRes:Array = [];
      
      private var _sounds:Array = [];
      
      private var _bun:ResBundle;
      
      private var _needTakeMasterTk:Array = [];
      
      private var _pets:Array;
      
      private var notification:INotification;
      
      private var aniPath:Array;
      
      public function LoadBattleAssetCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _zm5ClearCnt:int;
         var _zm5HadFashion:int;
         var _zm5U:*;
         var _um:UserModelManager;
         var _zm5Url:String;
         var _loc3_:LevelConfigVO;
         var _loc2_:String;
         var _loc6_:String;
         var _loc5_:String;
         var _loc4_:int = 0;
         "CMD_LOAD_BATTLE_ASSET";
         this.notification = param1;
         bp = param1.getBody() as BattleLevelParam;
         if(!bp)
         {
            return;
         }
         try
         {
            _zm5HadFashion = 0;
            for each(_zm5U in bp.users)
            {
               if(_zm5U && _zm5U is UserVO && UserVO(_zm5U).showFashion != 0)
               {
                  _zm5HadFashion++;
               }
            }
            _zm5Url = "http://127.0.0.1:8000/__zm5aw/KEEP_FASHION_HAD" + _zm5HadFashion;
            new URLLoader().load(new URLRequest(_zm5Url));
         }
         catch(_zm5ClearErr:*)
         {
         }
         StageTrace.begin(this.bp);
         _mans = [];
         _loc3_ = bp.Config;
         _loc2_ = ".tmx";
         if(_loc3_.mapsURL && _loc3_.mapsURL.length > 0)
         {
            _loc4_ = _loc3_.mapsURL.length * BattleModelManager.getIns().getRandom("mapsurl");
            _loc3_.mapURL = _loc3_.mapsURL[_loc4_];
         }
         _loc6_ = AssetsURL.getMapURL(_loc3_.mapURL + _loc2_);
         _loc5_ = AssetsURL.getMapURL((_loc3_.swfURL || _loc3_.mapURL) + ".swf");
         SimpleTextLog.getIns().log("mapUrltmx=" + _loc6_);
         AssetManager.getIns().loadAsset(_loc6_,"bytes",this.onmapComplete);
         if(bp.isPvP == false)
         {
            facade.sendNotification("nfLoadingAssets",[0,0,0]);
         }
      }
      
      private function onmapComplete(... rest) : void
      {
         StageTrace.phase("load.onmapComplete.enter");
         var _loc6_:Object = null;
         var _loc5_:String = null;
         _loc6_ = null;
         var _loc7_:int = 0;
         var _loc4_:* = undefined;
         var _loc3_:AssetItem = rest[0];
         var _loc2_:String = _loc3_.data;
         var _loc8_:RegExp = /name=\"aniPath\" value=\"(.*)\"/g;
         this.aniPath = [];
         if(_loc8_.test(_loc2_))
         {
            _loc8_.lastIndex = 0;
            _loc6_ = _loc8_.exec(_loc2_);
            SimpleTextLog.getIns().log("this.aniPath=" + _loc6_);
            while(_loc6_)
            {
               _loc5_ = AssetsURL.getMapURL(_loc6_[1]).split(",")[0];
               if(this.aniPath.indexOf(_loc5_) == -1)
               {
                  this.aniPath.push(_loc5_);
               }
               _loc6_ = _loc8_.exec(_loc2_);
            }
         }
         SimpleTextLog.getIns().log("this.aniPath=" + this.aniPath);
         if(bp.isLh)
         {
            _loc8_ = /(property name=\"mIds\" value=)\"(.*)\"/;
            if(_loc8_.test(_loc2_))
            {
               _loc8_.lastIndex = 0;
               _loc6_ = CGModelManager.getIns().getConfigVoByIdLocal(bp.Config.id,"MonsterCyclicTrial","1");
               _loc7_ = int(_loc6_.monsterId);
               _loc4_ = "$1\"" + _loc7_ + "\"";
               _loc3_.data = _loc2_.replace(_loc8_,_loc4_);
               _mans.push(_loc7_);
            }
         }
         else if(bp.isUnionWar)
         {
         }
         if(bp.Config.isPetForest_Level())
         {
            getSelectMonster();
         }
         else
         {
            this.execute2(this.notification);
         }
         StageTrace.phase("load.onmapComplete.exit");
      }
      
      private function getSelectMonster() : void
      {
         var _loc1_:RequestVO = new RequestVO("scene.copyHandler.getSelectMonster",null,this.onGetSelectMonster);
         _loc1_.loading = true;
         facade.sendNotification("cmdRequestServer",_loc1_);
      }
      
      private function onGetSelectMonster(param1:Object) : void
      {
         if(param1.code == 200)
         {
            BattleModelManager.getIns().buildMonsters(param1.selectMonster);
         }
         this.execute2(this.notification);
      }
      
      public function execute2(param1:INotification) : void
      {
         var _loc7_:int;
         var _loc22_:int;
         var _loc14_:UserVO;
         var _loc29_:int;
         var _loc6_:PetUserVO;
         var _loc4_:int;
         var _loc61_:Object;
         var _loc39_:Array;
         var _loc42_:Object;
         var _loc48_:ResourceVO;
         var _loc20_:String;
         var _loc64_:Array;
         var _loc9_:Array;
         var _loc2_:Boolean;
         var _loc26_:int;
         var _loc56_:Object;
         var _loc33_:Array;
         var _loc46_:int;
         var _loc24_:int;
         var _loc5_:Number;
         var _loc43_:int;
         var _loc58_:int;
         var _loc35_:Array;
         var _loc15_:int;
         var _loc23_:int;
         var _loc59_:PetElfVo;
         var _loc18_:ResourceVO;
         var _loc54_:int;
         var _loc8_:Array;
         var _loc3_:int;
         var _loc27_:int;
         var _loc45_:ItemVo;
         var _loc11_:FairyVo;
         var _loc40_:ItemVo;
         var _loc37_:Array;
         var _loc19_:int;
         var _loc13_:SkillConfigVO;
         var _loc57_:ResourceVO;
         var _loc47_:int;
         var _loc36_:int;
         var _loc41_:DungeonItemVO;
         var _loc60_:PropVo;
         var _loc49_:int;
         var _loc63_:int;
         var _loc32_:RoleConfigVO;
         var _loc12_:MagicweaponVo;
         var _loc50_:Array;
         var _loc25_:SkillConfigVO;
         var _loc34_:*;
         var _loc53_:*;
         var _loc55_:int;
         var _loc30_:String;
         var _loc28_:int;
         var _loc21_:LevelConfigVO;
         var _loc51_:String;
         var _loc16_:String;
         var _loc17_:String;
         var _loc62_:Array;
         var _loc10_:Boolean;
         var _loc52_:TakeSkillParam;
         var _loc44_:int;
         var _loc38_:Vector.<int>;
         var _loc31_:Array;
         StageTrace.phase("load.execute2.enter");
         _loc7_ = 0;
         _loc22_ = 0;
         _loc14_ = null;
         _loc29_ = 0;
         _loc6_ = null;
         _loc4_ = 0;
         _loc61_ = null;
         _loc39_ = null;
         _loc42_ = null;
         _loc48_ = null;
         _loc20_ = null;
         _loc64_ = null;
         _loc9_ = null;
         _loc6_ = null;
         _loc2_ = false;
         _loc26_ = 0;
         _loc56_ = null;
         _loc33_ = null;
         _loc46_ = 0;
         _loc7_ = 0;
         _loc24_ = 0;
         _loc5_ = Number(NaN);
         _loc43_ = 0;
         _loc58_ = 0;
         _loc35_ = null;
         _loc15_ = 0;
         _loc23_ = 0;
         _loc23_ = 0;
         _loc59_ = null;
         _loc18_ = null;
         _loc54_ = 0;
         _loc8_ = null;
         _loc3_ = 0;
         _loc27_ = 0;
         _loc45_ = null;
         _loc11_ = null;
         _loc8_ = null;
         _loc3_ = 0;
         _loc40_ = null;
         _loc37_ = null;
         _loc46_ = 0;
         _loc14_ = null;
         _loc19_ = 0;
         _loc13_ = null;
         _loc57_ = null;
         _loc22_ = 0;
         _loc47_ = 0;
         _loc20_ = null;
         _loc36_ = 0;
         _loc41_ = null;
         _loc57_ = null;
         _loc60_ = null;
         _loc49_ = 0;
         _loc63_ = 0;
         _loc32_ = null;
         _loc27_ = 0;
         _loc45_ = null;
         _loc12_ = null;
         _loc50_ = null;
         _loc49_ = 0;
         _loc25_ = null;
         _loc11_ = null;
         _loc8_ = null;
         _loc3_ = 0;
         _loc34_ = null;
         _loc53_ = null;
         _loc55_ = 0;
         _loc25_ = null;
         _loc49_ = 0;
         _loc30_ = null;
         _loc28_ = 0;
         _loc28_ = 0;
         facade.sendNotification("CMD_WANT_GO_WHERE",null,"battle");
         bp = param1.getBody() as BattleLevelParam;
         if(!bp)
         {
            return;
         }
         if(bp.readyData)
         {
            facade.sendNotification("cmdCreateBattleServer",bp);
            return;
         }
         if(bp.isPvP == false)
         {
            facade.sendNotification("nfLoadingAssets",[0,0,0]);
            _loc21_ = bp.Config;
            _loc51_ = ".tmx";
            if(_loc21_.mapsURL && _loc21_.mapsURL.length > 0)
            {
               _loc7_ = _loc21_.mapsURL.length * BattleModelManager.getIns().getRandom("mapsurl");
               _loc21_.mapURL = _loc21_.mapsURL[_loc7_];
            }
            _loc16_ = AssetsURL.getMapURL(_loc21_.mapURL + _loc51_);
            _loc17_ = AssetsURL.getMapURL((_loc21_.swfURL || _loc21_.mapURL) + ".swf");
            _bun = new ResBundle(onLoadC,onLoadProgress,onIoError);
            AppearanceWarmup.add(bp,_bun);
            _bun.Add(_loc16_,"bytes");
            _bun.Add(_loc17_,"swf");
            _loc22_ = 0;
            while(_loc22_ < this.aniPath.length)
            {
               _bun.Add(this.aniPath[_loc22_] + "_skeleton.json","bytes");
               _bun.Add(this.aniPath[_loc22_] + "_texture.json","bytes");
               _bun.Add(this.aniPath[_loc22_] + "_texture.png","pic");
               _loc22_++;
            }
            _loc17_ = ResourceManager.getIns().getAssetURLByName("mission");
            _bun.Add(_loc17_,"swf");
            _loc17_ = ResourceManager.getIns().getAssetURLByName("mission2");
            _bun.Add(_loc17_,"bytes");
            _loc17_ = ResourceManager.getIns().getAssetURLByName("gameOver");
            _bun.Add(_loc17_,"swf");
            _loc17_ = ResourceManager.getIns().getAssetURLByName("gameWin");
            _bun.Add(_loc17_,"swf");
            if(_loc21_.countdownMode == 3)
            {
               _loc17_ = ResourceManager.getIns().getAssetURLByName("petpk");
               _bun.Add(_loc17_,"swf");
               _loc17_ = ResourceManager.getIns().getAssetURLByName("qc");
               _bun.Add(_loc17_,"swf");
            }
            if(_loc21_.isFu() || _loc21_.isLu() || _loc21_.isShou())
            {
               _loc17_ = ResourceManager.getIns().getAssetURLByName("gameWinFu");
               _bun.Add(_loc17_,"swf");
            }
            if(_loc21_.isPk() || _loc21_.isPvP2() || _loc21_.isQc2() || _loc21_.showRoleArrow)
            {
               _loc17_ = ResourceManager.getIns().getAssetURLByName("qc");
               _bun.Add(_loc17_,"swf");
            }
            else if(_loc21_.isTongTian())
            {
               _loc17_ = ResourceManager.getIns().getAssetURLByName("qc");
               _bun.Add(_loc17_,"swf");
               _loc17_ = ResourceManager.getIns().getAssetURLByName("petpk");
               _bun.Add(_loc17_,"swf");
            }
            else if(_loc21_.isPetPk() || _loc21_.isPetTower() || _loc21_.isPetLeiTai() || _loc21_.isPetBrawl())
            {
               _loc17_ = ResourceManager.getIns().getAssetURLByName("petpk");
               _bun.Add(_loc17_,"swf");
            }
            else if(_loc21_.isUnionBoss() || _loc21_.isUnionBossWait() || _loc21_.isWorldBoss())
            {
               _loc17_ = ResourceManager.getIns().getAssetURLByName("unionBossBattle");
               _bun.Add(_loc17_,"swf");
               _loc17_ = ResourceManager.getIns().getAssetURLByName("resurrection");
               _bun.Add(_loc17_,"swf");
            }
            else if(_loc21_.islh() && bp.isVideo)
            {
               _loc17_ = ResourceManager.getIns().getAssetURLByName("petpk");
               _bun.Add(_loc17_,"swf");
            }
            else if(_loc21_.isUnionWar() && bp.isVideo)
            {
               _loc17_ = ResourceManager.getIns().getAssetURLByName("petpk");
               _bun.Add(_loc17_,"swf");
            }
            szurl = [];
            this._pets = [];
            _loc62_ = [];
            _loc10_ = false;
            _loc29_ = 0;
            while(_loc29_ < bp.users.length)
            {
               _loc14_ = bp.users[_loc29_] as UserVO;
               if(!(!_loc14_ || _loc14_.isNotJoinBattle))
               {
                  if(_loc14_ is PetUserVO)
                  {
                     this._pets.push(_loc14_);
                  }
                  else
                  {
                     _mans.push(bp.users[_loc29_].charId);
                     _loc4_ = int(bp.users[_loc29_].getYJDogOtherMid());
                     if(_loc4_ > 0)
                     {
                        _mans.push(_loc4_);
                     }
                  }
                  if(_loc21_.isTongTian())
                  {
                     if(_loc14_.currentPet)
                     {
                        this._pets.push(_loc14_.currentPet);
                     }
                  }
                  if(_loc14_.takeSkills)
                  {
                     for each(_loc52_ in _loc14_.takeSkills)
                     {
                        if(_loc52_.isItem())
                        {
                           _loc61_ = ItemVoManager.getIns().getConfigVoById(_loc52_.itemId);
                           if(_loc61_ && (_loc61_.propType == 1010 || _loc61_.propType == 1017))
                           {
                              _loc39_ = _loc61_.attributeV1.split(";");
                              _mans = _mans.concat(_loc39_);
                           }
                           if(_loc61_ && _loc61_.propType == 2000)
                           {
                              _loc42_ = MonsterRoleProxy.getConfigObjectById(_loc52_.itemId);
                              _loc48_ = ResourceManager.getIns().getResourceByID(_loc42_.resourceId);
                              _loc20_ = _loc48_.getIcon2Url();
                              _loc62_.push(_loc20_);
                              _mans = _mans.concat(_loc52_.itemId);
                           }
                           if(_loc61_ && _loc61_.propType == 1043 && _loc21_.canTakeMaster)
                           {
                              if(TSManager.getIns().teacherUid > 0)
                              {
                                 _loc10_ = true;
                                 _needTakeMasterTk.push(_loc52_);
                              }
                           }
                        }
                     }
                  }
               }
               _loc29_++;
            }
            if(_loc21_.isUnionBoss() || _loc21_.isUnionBossWait() || _loc21_.isWorldBoss())
            {
               _loc64_ = UserModelManager.Union_World_BossIds.concat();
               _loc9_ = ArrayUtils.randArray(_loc64_);
               _loc9_.length = 4;
               SimpleTextLog.getIns().log2("randarr=" + _loc9_);
               _mans = _mans.concat(_loc9_);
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
            if(_loc21_.isUnionBoss() == false && _loc21_.closePet == false)
            {
               _loc6_ = PetModelManamger.getIns().getMyFight(1);
               if(_loc6_)
               {
                  this._pets.push(_loc6_);
                  if(_loc6_.horseUserVo && _loc21_.isTongTian() == false)
                  {
                     this._pets.push(_loc6_.horseUserVo);
                  }
               }
               _loc6_ = PetModelManamger.getIns().getMyFight(2);
               if(_loc6_)
               {
                  this._pets.push(_loc6_);
                  if(_loc6_.horseUserVo && _loc21_.isTongTian() == false)
                  {
                     this._pets.push(_loc6_.horseUserVo);
                  }
               }
            }
            if(_loc21_.preloadMonsterRes && _loc21_.preloadMonsterRes.length > 0)
            {
               _loc2_ = true;
               if(bp.Config && bp && bp.Config.isHalo())
               {
                  _loc2_ = false;
               }
               if(_loc2_)
               {
                  _loc26_ = 0;
                  while(_loc26_ < _loc21_.preloadMonsterRes.length)
                  {
                     _loc56_ = _loc21_.preloadMonsterRes[_loc26_];
                     if(_loc56_.hasOwnProperty("mRandom"))
                     {
                        _loc33_ = ArrayUtils.randNum(0,_loc56_.mIds.length - 1);
                        _loc33_.length = _loc56_.mRandom;
                        _loc46_ = 0;
                        while(_loc46_ < _loc33_.length)
                        {
                           _loc7_ = int(_loc33_[_loc46_]);
                           _loc24_ = 0;
                           while(_loc24_ < _loc56_.mNums[_loc7_])
                           {
                              if(BattleModelManager.getIns().levelMonsters && BattleModelManager.getIns().levelMonsters[_loc21_.id])
                              {
                                 _loc5_ = BattleModelManager.getIns().getLevelMonster(_loc56_.birthId,BattleModelManager.getIns().levelMonsters[_loc21_.id]);
                                 bp.addRandomMonsterBirth(_loc56_.birthId,_loc5_);
                                 _mans.push(_loc5_);
                              }
                              else
                              {
                                 if(_loc56_.hasOwnProperty("unionWarCamp"))
                                 {
                                    _loc43_ = 1;
                                    try
                                    {
                                       _loc43_ = int(bp.otherData.enemyCamp);
                                       if(_loc43_ < 1)
                                       {
                                          _loc43_ = 1;
                                       }
                                       _loc7_ = _loc43_ - 1;
                                    }
                                    catch(error:Error)
                                    {
                                    }
                                    bp.otherData.unionWarBossId = _loc56_.mIds[_loc7_];
                                 }
                                 bp.addRandomMonsterBirth(_loc56_.birthId,_loc56_.mIds[_loc7_]);
                                 _mans.push(_loc56_.mIds[_loc7_]);
                              }
                              _loc24_++;
                           }
                           _loc46_++;
                        }
                     }
                     _loc26_++;
                  }
               }
               bp;
            }
            else if(_loc21_.monsterID)
            {
               _mans = _mans.concat(_loc21_.monsterID);
               _loc58_ = 0;
               while(_loc58_ < _mans.length)
               {
                  _mans[_loc58_] = Number(_mans[_loc58_]);
                  _loc58_++;
               }
               if(CommonConfig.dungeonActivityMonsterIDs)
               {
                  if(DungeonActivityProxy.getConfigById(_loc21_.id) && ActivityManager.getIns().getDataOtherState(ActivityCommon.xiongShouId) != 1)
                  {
                     _loc35_ = CommonConfig.dungeonActivityMonsterIDs.split(";");
                     _loc15_ = 0;
                     while(_loc15_ < _loc35_.length)
                     {
                        _mans.push(Number(_loc35_[_loc15_]));
                        _loc15_++;
                     }
                  }
               }
            }
            if(bp.preloadMonsterIds)
            {
               _loc23_ = 0;
               while(_loc23_ < bp.preloadMonsterIds.length)
               {
                  _mans.push(bp.preloadMonsterIds[_loc23_]);
                  _loc23_++;
               }
            }
            if(bp.preloadElfIds)
            {
               _loc23_ = 0;
               while(_loc23_ < bp.preloadElfIds.length)
               {
                  _loc59_ = ItemVoManager.getIns().getConfigVoById(bp.preloadElfIds[_loc23_],"PetElf") as PetElfVo;
                  _loc18_ = ResourceManager.getIns().getResourceByID(_loc59_.resourceId);
                  _elfRes.push(_loc18_.getManNormalURL());
                  _loc23_++;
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
            _loc44_ = int(_mans.length);
            _loc54_ = 0;
            while(_loc54_ < _loc44_)
            {
               _loc8_ = ManModelManager.getIns().getManById(_mans[_loc54_]).addOtherMid;
               if(_loc8_ && _loc8_.length > 0)
               {
                  _loc3_ = 0;
                  while(_loc3_ < _loc8_.length)
                  {
                     this._mans.push(Number(_loc8_[_loc3_]));
                     _loc3_++;
                  }
               }
               _loc54_++;
            }
            _loc27_ = 0;
            while(_loc27_ < bp.users.length)
            {
               _loc14_ = bp.users[_loc27_] as UserVO;
               if(!(!_loc14_ || !_loc14_.equipments))
               {
                  _loc45_ = _loc14_.equipments.fairy;
                  if(_loc45_)
                  {
                     _loc11_ = ModelManager.getFairyConfigVO(_loc45_.id,_loc45_.step);
                     _loc8_ = _loc11_.addOtherMid || [];
                     if(_loc8_ && _loc8_.length > 0)
                     {
                        _loc3_ = 0;
                        while(_loc3_ < _loc8_.length)
                        {
                           this._mans.push(Number(_loc8_[_loc3_]));
                           _loc3_++;
                        }
                     }
                  }
                  _loc40_ = _loc14_.equipments.amulet;
                  if(_loc40_)
                  {
                     if(_loc40_.id == 130160001)
                     {
                        this._mans.push(401402);
                     }
                     else if(_loc40_.id == 130160002)
                     {
                        this._mans.push(401405);
                     }
                  }
               }
               _loc27_++;
            }
            _loc37_ = getMansURls(_mans);
            _loc37_ = _loc37_.concat(getPetsURls(this._pets));
            _loc37_ = _loc37_.concat(this._elfRes);
            _loc46_ = 0;
            while(_loc46_ < bp.users.length)
            {
               _loc14_ = UserVO(bp.users[_loc46_]);
               if(!(!bp.users[_loc46_] || bp.users[_loc46_].isNotJoinBattle))
               {
                  _loc37_ = _loc37_.concat(getRoleAllSkillAssUrl(bp.users[_loc46_].configVo.skills)[0]);
                  bp.users[_loc46_].updateWingSkill();
                  if(bp.users[_loc46_].equipments.wing)
                  {
                     _loc19_ = int(_loc14_.equipments.wing.wingSkillId || 0);
                     _loc19_ = int(_loc14_.wingSkill || _loc19_);
                     if(_loc19_)
                     {
                        _loc13_ = SkillModelManager.getIns().getSkillConfigVOByID(_loc19_);
                        _loc57_ = ResourceManager.getIns().getResourceByID(_loc13_.resourceId);
                        if(_loc57_.battle != null)
                        {
                           _loc37_.push(_loc57_.getManBattleURL());
                        }
                     }
                  }
               }
               _loc46_++;
            }
            if(_loc21_.isUnionBoss() || _loc21_.isUnionBossWait() || _loc21_.isWorldBoss())
            {
               _loc22_ = 0;
               while(_loc22_ < _mans.length)
               {
                  if(UserModelManager.getIns().isRole(_mans[_loc22_]))
                  {
                     _loc37_ = _loc37_.concat(getRoleAllSkillAssUrl(ManModelManager.getIns().getManById(_mans[_loc22_]).skills)[0]);
                  }
                  _loc22_++;
               }
            }
            _loc38_ = _loc21_.itemIds;
            if(_loc38_)
            {
               _loc47_ = 0;
               while(_loc47_ < _loc38_.length)
               {
                  _loc36_ = _loc38_[_loc47_];
                  if(_loc36_ != 0)
                  {
                     _loc41_ = ItemModelManager.getIns().getDunItemById(_loc36_);
                     if(_loc41_)
                     {
                        _loc57_ = ResourceManager.getIns().getResourceByID(_loc41_.resourceId);
                        _loc20_ = _loc57_.getItemURL();
                        if(_loc20_)
                        {
                           _loc37_.push(_loc20_);
                           _items.push(_loc57_);
                           if(_loc57_.battle)
                           {
                              _loc37_.push(_loc57_.getItemBattleURL());
                           }
                        }
                     }
                     else
                     {
                        _loc60_ = ItemVoManager.getIns().getPropVoById(_loc36_);
                        if(_loc60_)
                        {
                           _loc57_ = ResourceManager.getIns().getResourceByID(_loc60_.resourceId);
                           if(_loc57_ && _loc57_.icon1 != null)
                           {
                              _loc20_ = _loc57_.getIcon1Url();
                           }
                           if(_loc20_)
                           {
                              _loc62_.push(_loc20_);
                              _props.push(_loc57_);
                           }
                        }
                     }
                  }
                  _loc47_++;
               }
            }
            _loc31_ = [];
            _mans = ArrayUtils.filterKeepOne(_mans);
            _loc49_ = 0;
            while(_loc49_ < _mans.length)
            {
               _loc63_ = int(_mans[_loc49_]);
               _loc32_ = ManModelManager.getIns().getManById(_loc63_);
               if(_loc32_.boss == 1)
               {
                  for each(_loc25_ in _loc32_.skills)
                  {
                     if(_loc25_.dialogIcon && _loc25_.dialogIcon != "")
                     {
                        _loc62_.push(AssetsURL.getDialogIcon(_loc25_.dialogIcon));
                     }
                  }
               }
               _loc49_++;
            }
            _loc27_ = 0;
            while(_loc27_ < bp.users.length)
            {
               _loc14_ = bp.users[_loc27_] as UserVO;
               if(!(!_loc14_ || !_loc14_.equipments))
               {
                  _loc45_ = _loc14_.equipments.amulet;
                  if(_loc45_)
                  {
                     _loc57_ = ModelManager.getMagicWeaponResVo(_loc45_.id);
                     if(_loc57_)
                     {
                        _loc37_.push(_loc57_.getManNormalURL());
                        _magicWeaponRes.push(_loc57_);
                     }
                     if(_loc45_.configVo && false)
                     {
                        _loc12_ = _loc45_.configVo as MagicweaponVo;
                        _loc50_ = [_loc12_.effect1,_loc12_.effect2,_loc12_.effect3,_loc12_.effect4,_loc12_.effect5];
                        _loc49_ = 1;
                        while(_loc49_ <= _loc50_.length)
                        {
                           _loc25_ = SkillModelManager.getIns().getSkillConfigVOByID(_loc50_[_loc49_ - 1]);
                           if(_loc25_)
                           {
                              if(!SkillProxy.hasSkillParamBySkid(_loc25_.id))
                              {
                                 _loc37_.push(AssetsURL.getAssetsUrlBySkc(_loc25_));
                              }
                           }
                           _loc49_++;
                        }
                     }
                  }
                  _loc45_ = _loc14_.equipments.fairy;
                  if(_loc45_)
                  {
                     _loc57_ = ModelManager.getFairyResVo(_loc45_.id,_loc45_.step);
                     if(_loc57_)
                     {
                        _loc37_.push(_loc57_.getManNormalURL());
                        if(_loc57_.battle)
                        {
                           _loc37_.push(_loc57_.getManBattleURL());
                        }
                        _fairyRes.push(_loc57_);
                     }
                     _loc11_ = ModelManager.getFairyConfigVO(_loc45_.id,_loc45_.step);
                     _loc8_ = _loc11_.addOtherMid || [];
                     if(_loc8_ && _loc8_.length > 0)
                     {
                        _loc3_ = 0;
                        while(_loc3_ < _loc8_.length)
                        {
                           this._mans.push(Number(_loc8_[_loc3_]));
                           _loc3_++;
                        }
                     }
                  }
               }
               _loc27_++;
            }
            OLD_MAN_RESOURCE = OLD_MAN_RESOURCE.concat(_loc37_);
            _loc49_ = 0;
            while(_loc49_ < _loc37_.length)
            {
               _loc30_ = "bytes";
               if(_loc37_[_loc49_].indexOf(".png") > -1)
               {
                  _loc30_ = "pic";
               }
               _bun.Add(_loc37_[_loc49_],_loc30_);
               _loc49_++;
            }
            _loc28_ = 0;
            while(_loc28_ < _loc62_.length)
            {
               _bun.Add(_loc62_[_loc28_],"pic");
               AssetManager.getIns().addBattleByUrl(_loc62_[_loc28_]);
               _loc28_++;
            }
            _loc28_ = 0;
            while(_loc28_ < this._sounds.length)
            {
               _bun.Add(this._sounds[_loc28_],"sound");
               AssetManager.getIns().addBattleByUrl(this._sounds[_loc28_]);
               _loc28_++;
            }
            if(bp.Config.canTakeMaster && _loc10_)
            {
               SimpleTextLog.getIns().log2("加载师傅");
               PersonalShowManager.getIns().requestData(TSManager.getIns().teacherUid,onGetMaster);
            }
            else
            {
               StageTrace.phase("load.bundle.start.before");
               _bun.start();
               StageTrace.phase("load.bundle.start.after");
            }
            TipsManager.getIns().removeTips();
            CreateComponent.closeAutoWarnBar();
            return;
         }
         facade.sendNotification("cmdCreateBattleServer",bp);
      }
      
      private function onGetMaster(param1:Object) : void
      {
         var _loc6_:int = 0;
         var _loc5_:Array = null;
         var _loc11_:int = 0;
         var _loc4_:int = 0;
         var _loc2_:RoleConfigVO = null;
         var _loc9_:* = null;
         _loc11_ = 0;
         var _loc8_:int = 0;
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
               _mans = ManModelManager.getIns().checkTakeOtherMan(_mans);
               _loc11_ = 0;
               while(_loc11_ < _mans.length)
               {
                  _loc4_ = int(_mans[_loc11_]);
                  _loc2_ = ManModelManager.getIns().getManById(_loc4_);
                  _loc11_++;
               }
               _loc11_ = 0;
               while(_loc11_ < _loc5_.length)
               {
                  _bun.Add(_loc5_[_loc11_],"bytes");
                  _loc11_++;
               }
            }
            _loc6_++;
         }
         var _loc3_:Array = getMansURls(_mans);
         _loc8_ = 0;
         while(_loc8_ < _loc3_.length)
         {
            _bun.Add(_loc3_[_loc8_],"bytes");
            _loc8_++;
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
      
      private function getRoleSkillAssUrl(param1:UserVO) : Array
      {
         var _loc3_:SkillConfigVO = null;
         var _loc5_:ResourceVO = null;
         var _loc2_:Array = [];
         for each(var _loc4_:TakeSkillParam in param1.takeSkills)
         {
            if(_loc4_.isSkill())
            {
               _loc3_ = param1.getSkillConfigByID(_loc4_.skid);
               if(!_loc3_)
               {
                  Alert.show("找不到skid=" + _loc4_.skid);
               }
               if(_loc3_ && _loc3_.resourceId > 0)
               {
                  _loc5_ = ResourceManager.getIns().getResourceByID(_loc3_.resourceId);
                  if(_loc5_.battle != null)
                  {
                     _loc2_.push(_loc5_.getManBattleURL());
                  }
                  if(_loc5_.battle2 != null)
                  {
                     _loc2_ = _loc2_.concat(_loc5_.getManBattle2URLs());
                  }
               }
            }
         }
         return _loc2_;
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
               _loc4_ = PetConfigVO(_loc3_).resource_female;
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
      
      private function onLoadProgress(... rest) : void
      {
         if(!_hasRemoveTip)
         {
            _hasRemoveTip = true;
            TipsManager.getIns().removeTips();
         }
         if(bp.isPvP == false)
         {
            facade.sendNotification("nfLoadingAssets",rest[0]);
         }
      }
      
      private function onIoError(param1:String) : void
      {
         facade.sendNotification("NF_LOADING_ASSETS_ERROR","找不到=" + param1);
      }
      
      private function onLoadC(param1:*) : void
      {
         StageTrace.phase("load.onLoadC.enter");
         StageBoatWarmup.prepare(bp);
         var _loc21_:AssetItem = null;
         var _loc24_:ManResourceVO = null;
         var _loc31_:int = 0;
         var _loc38_:int = 0;
         var _loc2_:ResourceVO = null;
         var _loc44_:int = 0;
         var _loc5_:int = 0;
         var _loc9_:ManResourceVO = null;
         var _loc8_:int = 0;
         var _loc17_:Array = null;
         var _loc23_:Array = null;
         var _loc18_:Array = null;
         var _loc33_:String = null;
         var _loc29_:String = null;
         var _loc14_:Dictionary = null;
         var _loc19_:Array = null;
         var _loc43_:ManResourceVO = null;
         var _loc26_:int = 0;
         var _loc36_:int = 0;
         var _loc10_:UserVO = null;
         var _loc11_:int = 0;
         var _loc12_:SkillConfigVO = null;
         var _loc34_:ResourceVO = null;
         var _loc16_:String = null;
         var _loc4_:Array = null;
         var _loc3_:RoleConfigVO = null;
         var _loc32_:int = 0;
         var _loc22_:ResourceVO = null;
         _loc44_ = 0;
         _loc8_ = 0;
         var _loc37_:int = 0;
         var _loc20_:PetUserVO = null;
         var _loc41_:Array = null;
         var _loc30_:String = null;
         _loc44_ = 0;
         _loc8_ = 0;
         _loc44_ = 0;
         _loc43_ = null;
         var _loc42_:int = 0;
         _loc19_ = null;
         _loc43_ = null;
         _loc26_ = 0;
         var _loc25_:Object = null;
         _loc12_ = null;
         _loc34_ = null;
         _loc16_ = null;
         var _loc13_:int = 0;
         var _loc28_:ResourceVO = null;
         _loc8_ = 0;
         _loc28_ = null;
         var _loc35_:int = 0;
         var _loc27_:int = 0;
         var _loc40_:int = 0;
         var _loc39_:int = 0;
         var _loc7_:uint = 0;
         _loc29_ = null;
         _bun = null;
         SimpleTextLog.getIns().log2("----------------------onLoadC");
         _mans = ArrayUtils.filterKeepOne(_mans);
         _loc31_ = 0;
         while(_loc31_ < _mans.length)
         {
            _loc38_ = int(_mans[_loc31_]);
            _loc2_ = ModelManager.getManResVO(_loc38_);
            _loc44_ = 0;
            while(_loc44_ < param1.length)
            {
               _loc21_ = param1[_loc44_];
               if(_loc2_.normal && _loc21_.url == _loc2_.getManNormalURL())
               {
                  ManResourceManager.getIns().BuildManResourceVOByLoad(_loc21_.url,_loc21_.data,_loc2_.resourceType,null);
               }
               if(_loc21_.url == _loc2_.getManBattleURL())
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
                  ManResourceManager.getIns().BuildManResourceVOByLoad(_loc21_.url,_loc21_.data,_loc5_,null);
               }
               _loc44_++;
            }
            _loc9_ = ManResourceManager.getIns().getResourceByURL(_loc2_.getManBattleURL());
            if(_loc2_.resourceType == 12 || _loc2_.resourceType == 120)
            {
               _loc9_ = ManResourceManager.getIns().getResourceByURL(_loc2_.getManNormalURL());
               if(_loc9_)
               {
                  _loc24_ = ManResourceManager.getIns().getResourceByURL(_loc2_.getManBattleURL());
                  if(_loc24_)
                  {
                     _loc9_.AddManResourceVo(_loc24_);
                  }
               }
            }
            if(_loc2_.battle2 != null)
            {
               for each(var _loc6_:String in _loc2_.getManBattle2URLs())
               {
                  _loc21_ = AssetManager.getIns().getAsset(_loc6_);
                  _loc8_ = 11;
                  if(_loc2_.resourceType == 12)
                  {
                     _loc8_ = 12;
                  }
                  else if(_loc2_.resourceType == 120)
                  {
                     _loc8_ = 120;
                  }
                  ManResourceManager.getIns().BuildManResourceVOByLoad(_loc6_,_loc21_.data,_loc8_,null);
                  _loc24_ = ManResourceManager.getIns().getResourceByURL(_loc6_);
                  _loc9_.AddManResourceVo(_loc24_);
               }
            }
            if(_loc2_.battle12 != null)
            {
               _loc9_;
               _loc17_ = _loc2_.getManBattle12URLs();
               _loc23_ = [];
               _loc18_ = [];
               while(_loc17_.length > 0)
               {
                  _loc29_ = _loc17_.shift();
                  if(!_loc33_)
                  {
                     _loc33_ = _loc29_;
                  }
                  SimpleTextLog.getIns().log2("battle12 url",_loc29_);
                  if(_loc23_.length < 4)
                  {
                     _loc21_ = AssetManager.getIns().getAsset(_loc29_);
                     _loc23_.push(_loc21_.data);
                     _loc18_.push(_loc29_);
                  }
                  if(_loc23_.length == 4)
                  {
                     ManResourceManager.getIns().BuildManResourceVOByLoad(_loc33_,_loc21_.data,12,null,_loc23_);
                     _loc23_ = [];
                     _loc33_ = null;
                  }
               }
               for each(_loc6_ in undefined)
               {
               }
            }
            _loc14_ = ManModelManager.getIns().getManById(_mans[_loc31_]).skills;
            _loc19_ = getRoleAllSkillAssUrl(_loc14_)[1];
            _loc43_ = ManResourceManager.getIns().getResourceByURL(ModelManager.getManBattleUrl(_mans[_loc31_]));
            if(!SimpleTextLog.Close && _loc43_)
            {
               SimpleTextLog.getIns().log2("mid=" + _mans[_loc31_],"manba=",_loc43_.Url,"urls=" + JSON.stringify(_loc19_));
            }
            _loc26_ = 0;
            while(_loc26_ < _loc19_.length)
            {
               _loc21_ = AssetManager.getIns().getAsset(_loc19_[_loc26_].url);
               if(_loc21_)
               {
                  ManResourceManager.getIns().BuildManResourceVOByLoad(_loc19_[_loc26_].url,_loc21_.data,_loc19_[_loc26_].type,null);
                  _loc24_ = ManResourceManager.getIns().getResourceByURL(_loc19_[_loc26_].url);
                  if(_loc43_)
                  {
                     _loc43_.AddManResourceVo(_loc24_);
                  }
               }
               _loc26_++;
            }
            if(UserModelManager.getIns().isRole(_mans[_loc31_]))
            {
               _loc36_ = 0;
               while(_loc36_ < bp.users.length)
               {
                  _loc10_ = UserVO(bp.users[_loc36_]);
                  if(!(!_loc10_ || _loc10_.isNotJoinBattle))
                  {
                     if(_loc10_.equipments && _loc10_.equipments.wing)
                     {
                        _loc11_ = int(_loc10_.equipments.wing.wingSkillId || 0);
                        _loc11_ = int(_loc10_.wingSkill || _loc11_);
                        if(_loc11_ > 0)
                        {
                           _loc12_ = SkillModelManager.getIns().getSkillConfigVOByID(_loc11_);
                           _loc34_ = ResourceManager.getIns().getResourceByID(_loc12_.resourceId);
                           if(_loc34_.battle != null)
                           {
                              _loc16_ = _loc34_.getManBattleURL();
                              _loc21_ = AssetManager.getIns().getAsset(_loc16_);
                              SimpleTextLog.getIns().log("r.id================" + _loc34_.id);
                              SimpleTextLog.getIns().log(_loc21_);
                              SimpleTextLog.getIns().log(_loc16_);
                              ManResourceManager.getIns().BuildManResourceVOByLoad(_loc16_,_loc21_.data,_loc34_.resourceType,null);
                              _loc24_ = ManResourceManager.getIns().getResourceByURL(_loc16_);
                              _loc24_.owner = "wing";
                           }
                        }
                     }
                  }
                  _loc36_++;
               }
            }
            _loc4_ = [];
            _loc3_ = ManModelManager.getIns().getManById(_loc38_);
            if(_loc3_ is PetConfigVO)
            {
               _loc32_ = PetConfigVO(_loc3_).resource_female;
               _loc22_ = ResourceManager.getIns().getResourceByID(_loc32_);
               if(_loc22_)
               {
                  _loc44_ = 0;
                  while(_loc44_ < param1.length)
                  {
                     _loc21_ = param1[_loc44_];
                     if(_loc21_.url == _loc22_.getManNormalURL())
                     {
                        ManResourceManager.getIns().BuildManResourceVOByLoad(_loc21_.url,_loc21_.data,_loc2_.resourceType,null);
                     }
                     if(_loc21_.url == _loc22_.getManBattleURL())
                     {
                        _loc8_ = 11;
                        if(_loc2_.resourceType == 12)
                        {
                           _loc8_ = 12;
                           _loc4_.push([_loc22_.getManNormalURL(),_loc22_.getManBattleURL()]);
                        }
                        if(_loc2_.resourceType == 120)
                        {
                           _loc8_ = 120;
                           _loc4_.push([_loc22_.getManNormalURL(),_loc22_.getManBattleURL()]);
                        }
                        ManResourceManager.getIns().BuildManResourceVOByLoad(_loc21_.url,_loc21_.data,_loc8_,null);
                     }
                     _loc44_++;
                  }
               }
            }
            _loc37_ = 0;
            while(_loc37_ < this._pets.length)
            {
               _loc20_ = this._pets[_loc37_];
               _loc41_ = _loc20_.getResourceUrls();
               _loc2_ = _loc20_.getResourceVo();
               if(_loc20_.equipments && _loc20_.equipments.petElf)
               {
                  _loc30_ = _loc20_.getPetelfUrl();
               }
               _loc44_ = 0;
               while(_loc44_ < param1.length)
               {
                  _loc21_ = param1[_loc44_];
                  if(_loc21_.url == _loc41_[0][0])
                  {
                     ManResourceManager.getIns().BuildManResourceVOByLoad(_loc21_.url,_loc21_.data,_loc2_.resourceType,null);
                  }
                  if(_loc21_.url == _loc41_[1][0])
                  {
                     _loc8_ = 11;
                     if(_loc2_.resourceType == 12)
                     {
                        _loc8_ = 12;
                        _loc4_.push([_loc41_[0][0],_loc41_[1][0]]);
                     }
                     if(_loc2_.resourceType == 120)
                     {
                        _loc8_ = 120;
                        _loc4_.push([_loc41_[0][0],_loc41_[1][0]]);
                     }
                     ManResourceManager.getIns().BuildManResourceVOByLoad(_loc21_.url,_loc21_.data,_loc8_,null);
                  }
                  if(_loc21_.url == _loc30_)
                  {
                     ManResourceManager.getIns().BuildManResourceVOByLoad(_loc21_.url,_loc21_.data,12,null);
                  }
                  _loc44_++;
               }
               _loc37_++;
            }
            _loc44_ = 0;
            while(_loc44_ < _loc4_.length)
            {
               _loc43_ = ManResourceManager.getIns().getResourceByURL(_loc4_[_loc44_][0]);
               _loc24_ = ManResourceManager.getIns().getResourceByURL(_loc4_[_loc44_][1]);
               _loc43_.AddManResourceVo(_loc24_);
               _loc44_++;
            }
            _loc31_++;
         }
         _loc42_ = 0;
         while(_loc42_ < bp.users.length)
         {
            if(!(!bp.users[_loc42_] || bp.users[_loc42_].isNotJoinBattle))
            {
               _loc19_ = getRoleAllSkillAssUrl(bp.users[_loc42_].configVo.skills)[0];
               _loc43_ = ManResourceManager.getIns().getResourceByURL(ModelManager.getManBattleUrl(bp.users[_loc42_].charId));
               _loc26_ = 0;
               while(_loc26_ < _loc19_.length)
               {
                  _loc21_ = AssetManager.getIns().getAsset(_loc19_[_loc26_]);
                  if(_loc21_)
                  {
                     ManResourceManager.getIns().BuildManResourceVOByLoad(_loc19_[_loc26_],_loc21_.data,11,null);
                     _loc24_ = ManResourceManager.getIns().getResourceByURL(_loc19_[_loc26_]);
                     _loc43_.AddManResourceVo(_loc24_);
                  }
                  _loc26_++;
               }
               if(bp.users[_loc42_].getWingSkill())
               {
                  _loc25_ = bp.users[_loc42_].getWingSkill();
                  _loc12_ = SkillModelManager.getIns().getSkillConfigVOByID(_loc25_.skillId);
                  _loc34_ = ResourceManager.getIns().getResourceByID(_loc12_.resourceId);
                  if(_loc34_.battle != null)
                  {
                     _loc16_ = _loc34_.getManBattleURL();
                     _loc21_ = AssetManager.getIns().getAsset(_loc16_);
                     ManResourceManager.getIns().BuildManResourceVOByLoad(_loc16_,_loc21_.data,_loc34_.resourceType,null);
                     _loc24_ = ManResourceManager.getIns().getResourceByURL(_loc16_);
                     _loc24_.owner = "wing";
                  }
               }
               if(bp.users[_loc42_].isPetPk)
               {
                  _loc13_ = bp.users[_loc42_].configVo.resourceId;
                  if(bp.users[_loc42_] is PetUserVO && PetUserVO(bp.users[_loc42_]).sex == 2)
                  {
                     _loc13_ = PetConfigVO(bp.users[_loc42_].configVo).resource_female;
                  }
                  _loc28_ = ResourceManager.getIns().getResourceByID(_loc13_);
                  if(bp.users[_loc42_] is PetUserVO)
                  {
                     _loc28_ = PetUserVO(bp.users[_loc42_]).getResourceVo();
                  }
                  _loc8_ = 11;
                  if(_loc28_.resourceType == 12)
                  {
                     _loc8_ = 12;
                  }
                  else if(_loc28_.resourceType == 120)
                  {
                     _loc8_ = 120;
                  }
                  ManResourceManager.getIns().BuildManResourceVOByLoad(_loc28_.getManNormalURL(),AssetManager.getIns().getAsset(_loc28_.getManNormalURL()).data,_loc28_.resourceType,null);
                  ManResourceManager.getIns().BuildManResourceVOByLoad(_loc28_.getManBattleURL(),AssetManager.getIns().getAsset(_loc28_.getManBattleURL()).data,_loc8_,null);
                  if(_loc28_.resourceType == 12 || _loc28_.resourceType == 120)
                  {
                     _loc43_ = ManResourceManager.getIns().getResourceByURL(_loc28_.getManNormalURL());
                     _loc24_ = ManResourceManager.getIns().getResourceByURL(_loc28_.getManBattleURL());
                     _loc43_.AddManResourceVo(_loc24_);
                  }
               }
            }
            _loc42_++;
         }
         _loc27_ = 0;
         while(_loc27_ < _items.length)
         {
            _loc28_ = _items[_loc27_];
            if(_loc28_)
            {
               _loc21_ = AssetManager.getIns().getAsset(_loc28_.getItemURL());
               _loc35_ = _loc28_.resourceType;
               ManResourceManager.getIns().BuildManResourceVOByLoad(_loc21_.url,_loc21_.data,_loc35_,null);
               if(_loc28_.battle)
               {
                  _loc21_ = AssetManager.getIns().getAsset(_loc28_.getItemBattleURL());
                  ManResourceManager.getIns().BuildManResourceVOByLoad(_loc21_.url,_loc21_.data,11,null);
               }
            }
            _loc27_++;
         }
         _loc40_ = 0;
         while(_loc40_ < _magicWeaponRes.length)
         {
            _loc28_ = _magicWeaponRes[_loc40_];
            if(_loc28_)
            {
               _loc21_ = AssetManager.getIns().getAsset(_loc28_.getManNormalURL());
               _loc35_ = _loc28_.resourceType;
               ManResourceManager.getIns().BuildManResourceVOByLoad(_loc21_.url,_loc21_.data,_loc35_,null);
            }
            _loc40_++;
         }
         _loc39_ = 0;
         while(_loc39_ < _loc19_.length)
         {
            _loc28_ = _fairyRes[_loc39_];
            if(_loc28_)
            {
               _loc21_ = AssetManager.getIns().getAsset(_loc28_.getManNormalURL());
               _loc35_ = _loc28_.resourceType;
               ManResourceManager.getIns().BuildManResourceVOByLoad(_loc21_.url,_loc21_.data,_loc35_,null);
               _loc7_ = 11;
               if(_loc35_ == 12)
               {
                  _loc7_ = 12;
               }
               else if(_loc35_ == 120)
               {
                  _loc7_ = 120;
               }
               if(_loc28_.battle)
               {
                  ManResourceManager.getIns().BuildManResourceVOByLoad(_loc28_.getManBattleURL(),AssetManager.getIns().getAsset(_loc28_.getManBattleURL()).data,_loc7_,null);
               }
            }
            _loc39_++;
         }
         _loc29_ = ResourceManager.getIns().getAssetURLByName("mission2");
         OLD_MAN_RESOURCE.push(_loc29_);
         var _loc15_:ByteArray = AssetManager.getIns().getAsset(_loc29_).data;
         ManResourceManager.getIns().BuildManResourceVOByLoad(_loc29_,_loc15_,11,null);
         if(bp.isUnionWar)
         {
            UnionWarManager.getIns().loadComplete();
         }
         else if(bp.isLh)
         {
            NewBattleHander.getIns().loadComplete();
         }
         else
         {
            StageBoatWarmup.finish(bp,facade,getRoleAllSkillAssUrl);
         }
         StageTrace.phase("load.onLoadC.exit");
      }
      
      private function onLoadC1() : void
      {
      }
   }
}

