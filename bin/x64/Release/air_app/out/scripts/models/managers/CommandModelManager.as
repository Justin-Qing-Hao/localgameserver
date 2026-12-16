package models.managers
{
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.entitys.CharEntity;
   import com.wdcgame.engine.error.NullError;
   import com.wdcgame.engine.managers.LevelModelManager;
   import com.wdcgame.engine.managers.ManModelManager;
   import com.wdcgame.engine.model.AttackInfoVO;
   import com.wdcgame.engine.model.LevelConfigVO;
   import com.wdcgame.engine.model.LevelRecordVO;
   import com.wdcgame.engine.model.RoleConfigVO;
   import com.wdcgame.engine.model.SceneConfigVO;
   import com.wdcgame.engine.model.SkillConfigVO;
   import com.wdcgame.engine.model.buff.BuffConfigVO;
   import com.wdcgame.engine.model.buff.BuffManager;
   import com.wdcgame.frame.ApplicationFacade;
   import com.wdcgame.utils.Debug;
   import com.wdcgame.utils.SimpleTextLog;
   import com.wdcgame.utils.Singleton;
   import com.ywxgame.models.manager.BagModelManager;
   import com.ywxgame.models.manager.ScreenManManager;
   import com.ywxgame.models.manager.ShareCountManager;
   import controllers.LoadTeamBattleAssetCmd;
   import controllers.StartGameCmd;
   import controllers.battle.union.HandUnionBossInfoCmd;
   import controllers.battle.union.HandWorldBossInfoCmd;
   import flash.display.DisplayObject;
   import flash.geom.Point;
   import flash.net.URLLoader;
   import flash.net.URLRequest;
   import flash.utils.getTimer;
   import localfix.LocalActivityUI;
   import localfix.LocalDailyUI;
   import models.AssetName;
   import models.GameData;
   import models.configs.LandformConfigVo;
   import models.constants.Const;
   import models.proxys.CardProxy;
   import models.proxys.LandFormProxy;
   import models.proxys.NewBattleHander;
   import models.vo.BattleLevelParam;
   import models.vo.DropVO;
   import models.vo.GateWayParam;
   import models.vo.LevelResultParam;
   import models.vo.PetConfigVO;
   import models.vo.PetUserVO;
   import models.vo.RequestVO;
   import models.vo.TownParam;
   import models.vo.UserVO;
   import models.vo.module.DungeonHelperVo;
   import models.vo.module.ItemVoManager;
   import models.vo.module.PropVo;
   import models.vo.pet.PetElfVo;
   import models.vo.players.Equipment;
   import models.vo.players.ItemVo;
   import models.vo.wing.DungeonWingHelperVo;
   import modules.treeKing.model.TreeKingProxy;
   import modules.utils.CreateComponent;
   import modules.utils.Unify;
   import org.puremvc.as3.interfaces.IMediator;
   import prefabs.scripts.ManEntity;
   import viewers.container.BScene;
   import viewers.container.uis.FriendOptionViewer;
   import viewers.container.uis.FriendOptionViewerMediator;
   import viewers.container.uis.FriendRqeuestPetQcViewer;
   import viewers.container.uis.FriendRqeuestPetQcViewerMediator;
   import viewers.container.uis.FriendRqeuestQcViewer;
   import viewers.container.uis.FriendRqeuestQcViewerMediator;
   import xingdou.MazeDungeonManager;
   
   public class CommandModelManager extends Singleton
   {
      
      private static var _isGamePaused:Boolean;
      
      public static var _inPetQc:Boolean;
      
      public function CommandModelManager()
      {
         super();
      }
      
      public static function gtbprobe(tag:String) : void
      {
         try
         {
            new URLLoader().load(new URLRequest("http://127.0.0.1:8000/__zm5sp/G_" + tag));
         }
         catch(e:Error)
         {
         }
      }
      
      public static function goToBattle(param1:int, param2:int, param3:Boolean, param4:int, param5:Object, param6:Array = null, param7:Boolean = false) : void
      {
         gtbprobe("GTB_ENTER_id" + param1 + "_town" + (GameData.playerIsInTown ? 1 : 0));
         if(LocalDailyUI.interceptNativeBattle(param1,param2,param3,param4,param5,param6,param7))
         {
            gtbprobe("GTB_INTERCEPTED");
            return;
         }
         var _loc21_:Boolean = false;
         var _loc20_:UserVO = null;
         var _loc11_:Object = null;
         var _loc39_:Vector.<PetUserVO> = undefined;
         var _loc32_:int = 0;
         var _loc31_:int = 0;
         var _loc30_:Number = Number(NaN);
         var _loc35_:int = 0;
         var _loc22_:PetConfigVO = null;
         var _loc28_:PetUserVO = null;
         var _loc25_:Array = null;
         var _loc29_:Object = null;
         var _loc36_:PetUserVO = null;
         _loc32_ = 0;
         _loc22_ = null;
         var _loc12_:PetUserVO = null;
         _loc32_ = 0;
         var _loc10_:Array = null;
         var _loc16_:Number = Number(NaN);
         var _loc24_:RoleConfigVO = null;
         var _loc27_:UserVO = null;
         var _loc23_:ItemVo = null;
         var _loc38_:PetElfVo = null;
         var _loc43_:int = 0;
         var _loc42_:SkillConfigVO = null;
         var _loc17_:int = 0;
         _loc20_ = null;
         var _loc14_:Boolean = false;
         _loc31_ = 0;
         _loc30_ = Number(NaN);
         _loc35_ = 0;
         var _loc19_:Array = null;
         var _loc18_:Object = null;
         var _loc33_:int = 0;
         var _loc37_:Object = null;
         _loc22_ = null;
         var _loc26_:int = 0;
         _loc28_ = null;
         _loc39_ = undefined;
         var _loc44_:int = 0;
         _loc28_ = null;
         _loc44_ = 0;
         _loc28_ = null;
         var _loc34_:RequestVO = null;
         _loc34_ = null;
         var _loc9_:Array = null;
         _loc32_ = 0;
         if(ApplicationFacade.getInstance().hasMediator("Battle"))
         {
            exitBattle(null,param5,param1,false,true);
         }
         var _loc41_:LevelConfigVO = LevelModelManager.getIns().getLevelByID(param1);
         if(!_loc41_)
         {
            gtbprobe("GTB_NO_LEVEL_id" + param1);
            CreateComponent.createAutoWarnBar("副本表中找不到id=" + param1);
            return;
         }
         gtbprobe("GTB_LEVEL_OK_wb" + (_loc41_.isWorldBoss() ? 1 : 0) + "_name" + _loc41_.name);
         if(_loc41_.isChapter())
         {
            param2 = 1;
         }
         if(GameData.playerIsInTown == false)
         {
            SimpleTextLog.getIns().log("正在副本中");
            return;
         }
         var _loc13_:int = 1;
         if(param1 == 50010)
         {
            _loc21_ = true;
         }
         if(_loc41_.isPk())
         {
            if(!param5)
            {
               param5 = {};
               param5.message = {};
               param5.message.playerInfos = [UserModelManager.getIns().playerUserVo1,StartGameCmd.P1];
            }
            else
            {
               param5.message = {};
               _loc20_ = UserModelManager.getIns().playerUserVo1;
               if(param5.hasOwnProperty("myIndex") && param5.myIndex == 1)
               {
                  _loc20_ = UserModelManager.getIns().playerUserVo2;
               }
               _loc11_ = param5.p1;
               if(param5.hasOwnProperty("index") && param5.index == 1)
               {
                  _loc11_ = param5.p2;
               }
               _loc11_.name = param5.name;
               _loc11_.halo = param5.halo;
               _loc11_.formation = param5.formation;
               param5.message.playerInfos = [_loc20_,_loc11_];
            }
         }
         else if(_loc41_.isPetPk())
         {
            param5.message = {};
            param5.message.playerInfos = [];
            _loc39_ = ModelManager.getPetPKUserVos();
            _loc32_ = _loc39_.length - 1;
            while(_loc32_ >= 0)
            {
               param5.message.playerInfos.push(_loc39_[_loc32_]);
               _loc32_--;
            }
            _loc31_ = int(param5.pets.length);
            _loc35_ = 0;
            while(_loc35_ < _loc31_)
            {
               _loc30_ = Number(param5.pets[_loc35_].id);
               _loc22_ = ItemVoManager.getIns().getConfigVoById(_loc30_) as PetConfigVO;
               if(_loc22_.type == 2)
               {
                  if(_loc22_.switchId > 0)
                  {
                     _loc22_ = ItemVoManager.getIns().getConfigVoById(_loc22_.switchId) as PetConfigVO;
                  }
                  else if(_loc22_.hetiId > 0)
                  {
                     _loc22_ = ItemVoManager.getIns().getConfigVoById(_loc22_.hetiId) as PetConfigVO;
                  }
                  _loc30_ = _loc22_.id;
               }
               param5.pets[_loc35_].id = param5.pets[_loc35_].charId = _loc30_;
               _loc28_ = UserModelManager.getIns().BuildUserVoByObject(param5.pets[_loc35_],2,0,"pet",1,"pet",false,false,false,{"resistRatio":0.45}) as PetUserVO;
               _loc28_.userId = param5.playerId;
               param5.message.playerInfos.push(_loc28_);
               _loc35_++;
            }
         }
         else if(_loc41_.isPetTower())
         {
            _loc25_ = [];
            _loc32_ = 0;
            while(_loc32_ < 3)
            {
               _loc29_ = param5.message.playerInfos[_loc32_];
               if(_loc29_)
               {
                  _loc22_ = ItemVoManager.getIns().getConfigVoById(_loc29_.charId) as PetConfigVO;
                  if(_loc22_.type == 2)
                  {
                     _loc22_ = ItemVoManager.getIns().getConfigVoById(_loc22_.switchId) as PetConfigVO;
                     _loc29_.charId = _loc29_.id = _loc22_.id;
                  }
                  _loc29_.isMe = true;
                  _loc29_.campId = 1;
                  _loc12_ = UserModelManager.getIns().BuildUserVoByObject(_loc29_,1,0,"pet",1,"pet") as PetUserVO;
                  _loc12_.equipments = _loc29_.equipments;
                  _loc25_[_loc32_] = _loc12_;
                  if(!_loc36_)
                  {
                     _loc36_ = _loc12_;
                  }
                  _loc12_.calHitcomboxAddUserVo = _loc36_;
               }
               else
               {
                  _loc25_[_loc32_] = null;
               }
               _loc32_++;
            }
            param5.message.playerInfos[0] = _loc25_[2];
            param5.message.playerInfos[1] = _loc25_[1];
            param5.message.playerInfos[2] = _loc25_[0];
            _loc32_ = 3;
            while(_loc32_ < 6)
            {
               _loc29_ = param5.message.playerInfos[_loc32_];
               _loc10_ = param5.message.elfInfos || [];
               if(_loc29_)
               {
                  _loc16_ = Number(_loc29_);
                  _loc24_ = ManModelManager.getIns().getManById(_loc16_,true);
                  _loc27_ = UserVO.buildFormConfigVo(_loc24_);
                  _loc27_.equipments = new Equipment();
                  _loc27_.campId = 2;
                  if(_loc27_.level < 1)
                  {
                     _loc27_.level = 1;
                  }
                  _loc27_.type = "pet";
                  if(_loc10_[_loc32_ - 3])
                  {
                     _loc23_ = new ItemVo();
                     _loc27_.equipments.petElf = _loc23_;
                     _loc23_.id = _loc10_[_loc32_ - 3];
                     _loc38_ = ItemVoManager.getIns().getConfigVoById(_loc23_.id,"PetElf") as PetElfVo;
                     _loc27_.configVo.wearELfType = _loc38_.wearELfType;
                  }
                  _loc43_ = 0;
                  while(_loc43_ < _loc27_.configVo.skillLev.length)
                  {
                     _loc17_ = int(_loc27_.configVo.skillLev[_loc43_] || 1);
                     for(var _loc8_:String in _loc27_.configVo.skills)
                     {
                        _loc42_ = _loc27_.configVo.skills[_loc8_];
                        if(_loc8_ == "skill" + (_loc43_ + 1))
                        {
                           _loc42_.level = _loc17_;
                           break;
                        }
                        if(_loc43_ == _loc27_.configVo.skillLev.length - 1 && _loc8_ == "aoyiSkill")
                        {
                           _loc42_.level = int(_loc27_.configVo.skillLev[_loc43_]) || 1;
                           break;
                        }
                     }
                     _loc43_++;
                  }
                  param5.message.playerInfos[_loc32_] = _loc27_;
               }
               else
               {
                  param5.message.playerInfos[_loc32_] = null;
               }
               _loc32_++;
            }
            BattleModelManager.getIns().randomSeed = 1234567;
         }
         else if(_loc41_.isTongTian())
         {
            _loc20_ = UserModelManager.getIns().playerUserVo1;
            _loc14_ = false;
            if(_loc20_.isNotJoinBattle == false)
            {
               param5.message.playerInfos.unshift(_loc20_);
               _loc14_ = true;
            }
            if(_loc14_ == false && param2 == 2)
            {
               _loc20_ = UserModelManager.getIns().playerUserVo2;
               if(_loc20_.isNotJoinBattle == false)
               {
                  param5.message.playerInfos.unshift(_loc20_);
               }
            }
         }
         else if(_loc41_.isPetLeiTai())
         {
            param5.message.playerInfos = [];
            _loc31_ = int(param5.data.length);
            _loc35_ = 0;
            while(_loc35_ < _loc31_)
            {
               _loc19_ = param5.data[_loc35_].pets;
               if(!param5.setsit)
               {
                  param5.setsit = true;
                  if(_loc35_ == 0)
                  {
                     _loc18_ = _loc19_[0];
                     _loc19_[0] = _loc19_[2];
                     _loc19_[2] = _loc18_;
                  }
               }
               _loc33_ = 0;
               while(_loc33_ < _loc19_.length)
               {
                  _loc37_ = _loc19_[_loc33_];
                  if(_loc37_)
                  {
                     _loc30_ = Number(_loc37_.id);
                     _loc22_ = ItemVoManager.getIns().getConfigVoById(_loc30_) as PetConfigVO;
                     if(_loc22_.type == 2)
                     {
                        _loc26_ = _loc22_.switchId;
                        if(_loc26_ < 0)
                        {
                           SimpleTextLog.getIns().log2("pid==" + _loc30_);
                           _loc26_ = _loc22_.hetiId;
                        }
                        _loc22_ = ItemVoManager.getIns().getConfigVoById(_loc26_) as PetConfigVO;
                        _loc30_ = _loc22_.id;
                     }
                     _loc37_.id = _loc37_.charId = _loc30_;
                     _loc28_ = UserModelManager.getIns().BuildUserVoByObject(_loc37_,_loc35_ == 0 ? 1 : 2,0,"pet",1,"pet",false,false,false,{
                        "resistRatio":0.45,
                        "petcg":(param5.message.cg != ModelManager.CurrCg ? param5.message.cg : null)
                     }) as PetUserVO;
                     _loc28_.userId = param5.data[_loc35_].playerId;
                     _loc28_.isMe = _loc35_ == 0;
                     param5.message.playerInfos.push(_loc28_);
                  }
                  else
                  {
                     param5.message.playerInfos.push(null);
                  }
                  _loc33_++;
               }
               _loc35_++;
            }
         }
         else if(_loc41_.isPetBrawl())
         {
            if(!param5)
            {
               param5 = {};
               param5.message = {};
            }
            param5.message.playerInfos = [];
            _loc39_ = ModelManager.getPetPKUserVos();
            _loc44_ = 0;
            while(_loc44_ < _loc39_.length)
            {
               _loc28_ = _loc39_[_loc44_];
               _loc28_.campId = 1;
               param5.message.playerInfos.push(_loc28_);
               _loc44_++;
            }
            _loc44_ = 0;
            while(_loc44_ < _loc39_.length)
            {
               _loc28_ = _loc39_[_loc44_];
               _loc28_.campId = 2;
               _loc28_.isMe = false;
               param5.message.playerInfos.push(_loc28_);
               _loc44_++;
            }
         }
         else if(_loc41_.islh())
         {
         }
         if(GameFrame.battleModelManager.levelInfo)
         {
            GameFrame.battleModelManager.levelInfo.Destroy();
         }
         var _loc40_:BattleLevelParam = new BattleLevelParam(_loc41_,_loc13_,param2 == 2,param3,param5);
         if(LoadTeamBattleAssetCmd.readyData)
         {
            _loc40_.readyData = LoadTeamBattleAssetCmd.readyData;
         }
         LoadTeamBattleAssetCmd.readyData = null;
         _loc40_.isQc = _loc21_;
         _loc40_.isXzQc = param1 == 50080;
         if(_loc41_.isPk())
         {
            _loc40_.enterSendServer = param5.enterSendServer;
            _loc40_.isPK = true;
         }
         if(_loc41_.isPetPk())
         {
            _loc40_.enterSendServer = param5.enterSendServer;
            _loc40_.isPetPk = true;
         }
         if(_loc41_.isPetLeiTai())
         {
            _loc40_.isPetLeiTai = true;
         }
         if(_loc41_.isPetBrawl())
         {
            _loc40_.isPetBrawl = true;
         }
         if(_loc41_.isPetTower())
         {
            _loc40_.isPetTower = true;
         }
         if(_loc41_.isUnionBoss())
         {
            _loc40_.isUnionBoss = true;
         }
         if(_loc41_.isWorldBoss())
         {
            _loc40_.isWorldBoss = true;
         }
         if(_loc41_.isTongTian())
         {
            _loc40_.isTongTian = true;
         }
         if(_loc41_.islh())
         {
            _loc40_.isLh = true;
         }
         if(_loc41_.isPvP())
         {
            _loc40_.isPvP = true;
            if(param5.message.isRobot)
            {
               _loc40_.isPvPRobot = true;
            }
            else if(param5.message.isVideo)
            {
               _loc40_.isPvPVideo = true;
            }
            else
            {
               _loc34_ = new RequestVO("room.waitingRoomHandler.exitWaitingRoom",{"roomId":param5.message.roomId},null);
               ApplicationFacade.getInstance().sendNotification("cmdRequestServer",_loc34_);
            }
            if(param5.message.playerInfos.length < 2)
            {
               SimpleTextLog.getIns().log2("goto battle ,only me");
               CommandModelManager.exitBattle();
               CommandModelManager.gtoToLastTown();
               return;
            }
         }
         else if(_loc41_.isPvP2() || _loc41_.isQc2())
         {
            _loc40_.isPvP2 = true;
            if(param5.message.isRobot)
            {
               _loc40_.isPvPRobot = true;
            }
            else if(param5.message.isVideo)
            {
               _loc40_.isPvPVideo = true;
            }
            else
            {
               _loc34_ = new RequestVO("room.waitingRoomHandler.exitWaitingRoom",{"roomId":param5.message.roomId},null);
               ApplicationFacade.getInstance().sendNotification("cmdRequestServer",_loc34_);
            }
         }
         else if(_loc41_.isPetLeiTai())
         {
            _loc40_.isPetLeiTaiSee = param5.see;
         }
         else if(_loc41_.isPetBrawl())
         {
            _loc40_.isPetBrawlSee = param5.see;
         }
         else if(_loc41_.isPetTower())
         {
            _loc9_ = param5.message.elfInfos || [];
            _loc32_ = 0;
            while(_loc32_ < _loc9_.length)
            {
               _loc29_ = _loc9_[_loc32_];
               if(_loc29_)
               {
                  _loc40_.preloadElfIds = _loc40_.preloadElfIds || [];
                  _loc40_.preloadElfIds.push(_loc29_);
               }
               _loc32_++;
            }
         }
         else if(_loc41_.isTryPlay)
         {
            if(param5)
            {
               _loc40_.otherData = _loc40_.otherData || {};
               _loc40_.otherData.charId = param5.charId;
               param5 = null;
            }
         }
         _loc40_.SetRandomBIds(param6);
         _loc40_.isLoadingAsset = true;
         if(_loc40_.isUnionBoss == false || _loc40_.isWorldBoss == false)
         {
         }
         if(param5 && param5.message.isSingleVideo)
         {
            _loc40_.isVideo = true;
         }
         var _loc15_:Boolean = UserModelManager.getIns().getCanEnterLevel(_loc40_.Config,true,true);
         gtbprobe("GTB_CANENTER_" + (_loc15_ ? 1 : 0));
         SimpleTextLog.getIns().log2("canin=" + _loc15_);
         if(!_loc15_)
         {
            return;
         }
         gtbprobe("GTB_SEND_CMD_GO_TO_BATTLE");
         if(param7)
         {
            CGModelManager.isUse = true;
         }
         ApplicationFacade.getInstance().sendNotification(Const.CMD_GO_TO_BATTLE,_loc40_);
         if(param5 && _loc41_.isPk() == false && _loc41_.isPetPk() == false && _loc41_.isPetTower() == false && _loc41_.isUnionBoss() == false && _loc41_.isWorldBoss() == false && _loc41_.isTongTian() == false)
         {
            if(!_loc41_.isPvP())
            {
               if(!_loc41_.isPvP2())
               {
                  if(!_loc41_.isPetLeiTai())
                  {
                     if(!_loc41_.isPetBrawl())
                     {
                        if(!_loc40_.isVideo)
                        {
                           if(!_loc40_.isVideo)
                           {
                              if(!_loc40_.isLh)
                              {
                                 if(!_loc40_.isUnionWar)
                                 {
                                    if(!_loc41_.isHetiBattle())
                                    {
                                       _loc40_.ServerRand = param5.message.dungeonInfo.rnd;
                                       _loc40_.MyRand = param5.message.dungeonInfo.clientRnd;
                                       BattleModelManager.getIns().buildDrops(param5.message.dungeonInfo.drops);
                                       BattleModelManager.getIns().randomSeed = param5.message.randomSeed.seed1;
                                    }
                                 }
                              }
                           }
                        }
                     }
                  }
               }
            }
         }
         ApplicationFacade.getInstance().sendNotification("CMD_WANT_GO_WHERE",null,"battle");
         GameData.playerIsInTown = false;
         SimpleTextLog.getIns().log2("goToBattle","playerIsInTown=" + GameData.playerIsInTown);
      }
      
      public static function goToTower(param1:Array, param2:Object) : void
      {
      }
      
      public static function goToTown(param1:int, param2:int = -1) : void
      {
         BattleModelManager.getIns().buildDrops(null);
         var _loc3_:SceneConfigVO = LevelModelManager.getIns().getSceneConfigVo(param1);
         var _loc4_:TownParam = new TownParam(param1,_loc3_.dungeonId,_loc3_);
         _loc4_.onOpenNextAc = param2;
         ApplicationFacade.getInstance().sendNotification("cmdGoToTown",_loc4_);
      }
      
      public static function goToWorld() : void
      {
         var offlineWorldBattle:BattleLevelParam = GameFrame.battleModelManager ? GameFrame.battleModelManager.levelInfo as BattleLevelParam : null;
         if(GameData.isDevelopLocal && offlineWorldBattle && !offlineWorldBattle.isOut && !offlineWorldBattle.isSettle)
         {
            offlineWorldBattle.save["_offlineGoWorld"] = true;
            CommandModelManager.exitBattle();
            return;
         }
         goToTown(2);
         CommandModelManager.exitBattle();
      }
      
      public static function showTip(param1:int) : void
      {
         var _loc2_:String = ItemVoManager.getIns().getTipsContentById(param1);
         CreateComponent.createAutoWarnBar(_loc2_);
      }
      
      public static function getCanPickUpDrop(param1:DropVO, param2:Boolean = false) : Boolean
      {
         var _loc4_:PropVo = null;
         var _loc3_:Boolean = true;
         if(param1.getIsEquip())
         {
            _loc3_ = BagModelManager.getIns().getIsEquipBgFull() == false;
            if(param2 && !_loc3_)
            {
               showTip(4);
            }
         }
         if(param1.getIsItem())
         {
            _loc3_ = BagModelManager.getIns().getHasItemOrHasEmptyById(Number(param1.subType));
            _loc4_ = ItemVoManager.getIns().getPropVoById(Number(param1.subType));
            if(_loc4_.propType == 1014)
            {
               _loc3_ = true;
            }
            if(param2 && !_loc3_)
            {
               showTip(3);
            }
         }
         if(param1.getIsFeather())
         {
            _loc3_ = BagModelManager.getIns().getIsFeatherBgFull() == false;
            if(param2 && !_loc3_)
            {
               showTip(83);
            }
         }
         if(param1.getIsRune())
         {
            _loc3_ = BagModelManager.getIns().getIsRuneBgFull() == false;
            if(param2 && !_loc3_)
            {
               showTip(656);
            }
         }
         return _loc3_;
      }
      
      public static function addItemToBag(param1:String, param2:String, param3:int) : void
      {
         Debug.Log("addItemToBag=",param1,param2,param3);
         if(ModelManager.getIns().getObjectIsExp(param1,param2))
         {
            UserModelManager.getIns().addExp(param3);
         }
         else if(ModelManager.getIns().getObjectIsSpirit(param1,param2))
         {
            UserModelManager.getIns().updateMoney(param2,param3,1);
         }
      }
      
      public static function AddBuffToRole(param1:BuffConfigVO) : void
      {
         var _loc2_:ManEntity = null;
         var _loc3_:GameObject = GameObject.FindGameObjectWithTag("player1");
         if(_loc3_)
         {
            _loc2_ = _loc3_.getComponent(ManEntity) as ManEntity;
            BuffManager.getIns().createBuffs(param1.id,_loc2_,_loc2_);
         }
      }
      
      public static function AddBuffToMonster(param1:BuffConfigVO) : void
      {
         var _loc2_:ManEntity = null;
         var _loc3_:GameObject = GameObject.FindGameObjectWithTag("monster");
         if(_loc3_)
         {
            _loc2_ = _loc3_.getComponent(ManEntity) as ManEntity;
            BuffManager.getIns().createBuffs(param1.id,_loc2_,_loc2_);
         }
      }
      
      public static function missionCompleteFail(param1:String) : void
      {
         SimpleTextLog.getIns().log("missionCompleteFail",param1);
         if(GameFrame.battleModelManager.levelInfo && GameFrame.battleModelManager.levelInfo.isXingDou)
         {
            CommandModelManager.failXingDou();
            return;
         }
         ApplicationFacade.getInstance().sendNotification("cmdMissionComplete",new LevelResultParam(false,0,GameFrame.battleModelManager.levelInfo.hitComboMax,0,0,0,0,4,GameFrame.battleModelManager.useMagicWeaponCnt,GameFrame.battleModelManager.killMonsterCnt,GameFrame.battleModelManager.useBossCardCnt,param1));
      }
      
      public static function rePlay(param1:int = -1, param2:String = "fromBattleRePlay") : void
      {
         var _loc9_:GateWayParam = null;
         _loc9_ = null;
         var _loc6_:int = 0;
         _loc6_ = 0;
         _loc6_ = 0;
         _loc9_ = null;
         ApplicationFacade.getInstance().removeMediator("GameOverMediator");
         if(param1 == -1)
         {
            param1 = GameFrame.battleModelManager.levelInfo.Config.replayBId;
         }
         if(param1 < 1)
         {
            param1 = GameFrame.battleModelManager.levelInfo.Config.id;
         }
         if(LocalActivityUI.redirectReplay(param1,param2))
         {
            return;
         }
         var _loc5_:int = 0;
         var _loc3_:DungeonHelperVo = ModelManager.getIns().getDungeonHelpersByDungeonId(param1);
         if(_loc3_)
         {
            _loc5_ = ItemVoManager.getIns().getDungeonHelperNumRemain(_loc3_.type);
            if(_loc5_ < 1)
            {
               ApplicationFacade.getInstance().sendNotification("CMD_AGAIN_FIGHT",param1,param2);
            }
            else
            {
               _loc9_ = new GateWayParam(4,param1,null,false);
               ApplicationFacade.getInstance().sendNotification("CMD_EXIT_BATTLE_TO_OTHER_BATTLE_SERVER",_loc9_);
            }
            return;
         }
         if(param1 == 400101)
         {
            _loc5_ = ItemVoManager.getIns().getDungeonHelperNumRemain(3);
            if(_loc5_ < 1)
            {
               ApplicationFacade.getInstance().sendNotification("CMD_AGAIN_FIGHT",GameFrame.battleModelManager.levelInfo.Config.id,param2);
            }
            else
            {
               _loc9_ = new GateWayParam(4,GameFrame.battleModelManager.levelInfo.Config.id,null,false);
               ApplicationFacade.getInstance().sendNotification("CMD_EXIT_BATTLE_TO_OTHER_BATTLE_SERVER",_loc9_);
            }
            return;
         }
         if(param1 == 500102 || param1 == 500103)
         {
            return;
         }
         if(GameFrame.battleModelManager.levelInfo.Config.difficult == 2)
         {
            _loc6_ = ShareCountManager.box2;
            if(_loc6_ < 1)
            {
               ApplicationFacade.getInstance().sendNotification("CMD_AGAIN_FIGHT",param1,param2);
               return;
            }
         }
         if(GameFrame.battleModelManager.levelInfo.Config.difficult == 4)
         {
            _loc6_ = ShareCountManager.box3;
            if(_loc6_ < 1)
            {
               ApplicationFacade.getInstance().sendNotification("CMD_AGAIN_FIGHT",param1,param2);
               return;
            }
         }
         if(GameFrame.battleModelManager.levelInfo.Config.treasureShareId > 0)
         {
            _loc6_ = ShareCountManager.boxById(GameFrame.battleModelManager.levelInfo.Config.treasureShareId);
            if(_loc6_ < 1)
            {
               ApplicationFacade.getInstance().sendNotification("CMD_AGAIN_FIGHT",param1,param2);
               return;
            }
         }
         if(GameFrame.battleModelManager.levelInfo.Config.islh())
         {
            NewBattleHander.getIns().rePlay();
            return;
         }
         var _loc4_:LevelConfigVO = LevelModelManager.getIns().getLevelByID(param1);
         if(!_loc4_)
         {
            throw new NullError("找不到关卡=" + param1);
         }
         var _loc8_:LevelRecordVO = LevelModelManager.getIns().getRecordById(param1);
         var _loc7_:Boolean = true;
         if(_loc8_.dailyCountMax > 0 && _loc8_.dailyCount >= _loc8_.dailyCountMax + _loc8_.vipDailyCountMax)
         {
            _loc7_ = false;
         }
         if(_loc7_)
         {
            _loc7_ = UserModelManager.getIns().getHasEnoughConsume(_loc4_);
            if(!_loc7_)
            {
               CreateComponent.createAutoWarnBar("道具不足");
               CommandModelManager.exitBattle();
               CommandModelManager.gtoToLastTown();
               return;
            }
         }
         SimpleTextLog.getIns().log2("canin=" + param1);
         if(!_loc7_)
         {
            ApplicationFacade.getInstance().sendNotification("CMD_AGAIN_FIGHT",param1,param2);
            return;
         }
         _loc9_ = new GateWayParam(4,param1,null,false);
         ApplicationFacade.getInstance().sendNotification("CMD_EXIT_BATTLE_TO_OTHER_BATTLE_SERVER",_loc9_);
      }
      
      public static function exitBattle(param1:GateWayParam = null, param2:Object = null, param3:int = -1, param4:Boolean = true, param5:Boolean = false) : void
      {
         var _loc6_:BattleLevelParam = null;
         var _loc7_:RequestVO = null;
         _loc7_ = null;
         var offlineExitBattle:BattleLevelParam = GameFrame.battleModelManager ? GameFrame.battleModelManager.levelInfo as BattleLevelParam : null;
         if(GameData.isDevelopLocal && offlineExitBattle && !offlineExitBattle.isOut && !offlineExitBattle.isSettle)
         {
            offlineExitBattle.save["_offlineExitArgs"] = [param1,param2,param3,param4,param5];
            if(!offlineExitBattle.save["_offlineRequestPending"])
            {
               ApplicationFacade.getInstance().sendNotification("cmdExitBattleServer",{
                  "gate":param1,
                  "result":null
               });
            }
            return;
         }
         CGModelManager.isUse = false;
         if(param5)
         {
            LoadTeamBattleAssetCmd.readyData = null;
         }
         BattleModelManager.getIns().buildDrops(null);
         GameData.playerIsInTown = true;
         if(!GameFrame.battleModelManager || !GameFrame.battleModelManager.levelInfo)
         {
            return;
         }
         if(GameFrame.battleModelManager.levelInfo && GameFrame.battleModelManager.levelInfo.isWorldBoss)
         {
            HandUnionBossInfoCmd.SetResuretionTotalTime(30);
         }
         if(GameFrame.battleModelManager.levelInfo && (GameFrame.battleModelManager.levelInfo.Config.isPk() || GameFrame.battleModelManager.levelInfo.Config.isTongTian() || GameFrame.battleModelManager.levelInfo.Config.countdownMode == 3))
         {
            _loc6_ = GameFrame.battleModelManager.levelInfo as BattleLevelParam;
            if(_loc6_.save.hasOwnProperty(UserModelManager.getIns().playerUserVo1.ps))
            {
               UserModelManager.getIns().playerUserVo1.hpMax = _loc6_.save[UserModelManager.getIns().playerUserVo1.ps].hpMax;
               UserModelManager.getIns().playerUserVo1.isNotJoinBattle = _loc6_.save[UserModelManager.getIns().playerUserVo1.ps].isNotJoinBattle;
               UserModelManager.getIns().playerUserVo1.isPk = false;
            }
            else if(UserModelManager.getIns().playerUserVo2 && _loc6_.save.hasOwnProperty(UserModelManager.getIns().playerUserVo2.ps))
            {
               UserModelManager.getIns().playerUserVo2.hpMax = _loc6_.save[UserModelManager.getIns().playerUserVo2.ps].hpMax;
               UserModelManager.getIns().playerUserVo2.isNotJoinBattle = _loc6_.save[UserModelManager.getIns().playerUserVo2.ps].isNotJoinBattle;
               UserModelManager.getIns().playerUserVo2.isPk = false;
            }
         }
         if(!GameFrame.battleModelManager)
         {
            return;
         }
         if(GameFrame.battleModelManager.levelInfo && GameFrame.battleModelManager.levelInfo.Config.isUnionBoss())
         {
            ApplicationFacade.getInstance().sendNotification("CHAT_OPEN_CLOSE",1000);
         }
         else if(GameFrame.battleModelManager.levelInfo && GameFrame.battleModelManager.levelInfo.Config.isWorldBoss())
         {
            ApplicationFacade.getInstance().sendNotification("CHAT_OPEN_CLOSE",1000);
         }
         ApplicationFacade.getInstance().removeMediator("GameOverMediator");
         if(!param1)
         {
            param1 = new GateWayParam(1,0,null,param4);
         }
         if(param3 == 50010 || param3 == 50020 || param3 == 50080)
         {
            param1.type = 4;
         }
         if(param3 == 50040)
         {
            param1.noClearBattleAndSound = true;
         }
         ApplicationFacade.getInstance().sendNotification("cmdExitBattle",param1);
         if(GameData.playerPos != "menu")
         {
            ApplicationFacade.getInstance().sendNotification("CMD_WANT_GO_WHERE",null,"scnen");
         }
         ApplicationFacade.getInstance().sendNotification("nfUpdateTownRecord",null);
         SimpleTextLog.getIns().log2("exitBattle");
         if(BattleModelManager.getIns().levelInfo && BattleModelManager.getIns().levelInfo.isUnionBoss)
         {
            _loc7_ = new RequestVO("scene.leagueHandler.exitLeagueCopy",{});
            ApplicationFacade.getInstance().sendNotification("cmdRequestServer",_loc7_);
            HandUnionBossInfoCmd.setUserHPMP(GameFrame.battleModelManager.levelInfo.users[0].hp,GameFrame.battleModelManager.levelInfo.users[0].mp);
         }
         if(BattleModelManager.getIns().levelInfo && BattleModelManager.getIns().levelInfo.isWorldBoss)
         {
            _loc7_ = new RequestVO("scene.worldBossHandler.exitWorldBossCopy",{});
            ApplicationFacade.getInstance().sendNotification("cmdRequestServer",_loc7_);
            HandWorldBossInfoCmd.CurrRoomId = null;
         }
         ModelManager.friendRequest.length = 0;
         if(GameFrame.battleModelManager.levelInfo && GameFrame.battleModelManager.levelInfo.Config.id == 3)
         {
            ApplicationFacade.getInstance().sendNotification("CMD_LEVEL_TASK_CHANGE");
         }
      }
      
      public static function finishBattle(param1:LevelResultParam) : void
      {
         ApplicationFacade.getInstance().sendNotification("cmdExitBattleServer",{
            "gate":null,
            "result":param1
         });
      }
      
      public static function finishBattleByMenu() : void
      {
         var _loc2_:BattleLevelParam = null;
         var _loc1_:LevelResultParam = null;
         if(GameFrame.battleModelManager && GameFrame.battleModelManager.levelInfo)
         {
            _loc2_ = GameFrame.battleModelManager.levelInfo as BattleLevelParam;
            if(_loc2_.isMultiplayer && _loc2_.isPK == false && _loc2_.isQc == false && _loc2_.isXzQc == false && _loc2_.isPvP == false && _loc2_.isSettle == false)
            {
               _loc1_ = new LevelResultParam(false,GameFrame.time,1,1,1,1,_loc2_.Config.id,4,GameFrame.battleModelManager.useMagicWeaponCnt,GameFrame.battleModelManager.killMonsterCnt,GameFrame.battleModelManager.useBossCardCnt,"finishBattleByMenu");
               ApplicationFacade.getInstance().sendNotification("cmdExitBattleServer",{
                  "gate":null,
                  "result":_loc1_,
                  "type":"back"
               });
            }
         }
      }
      
      public static function finishBattleByExitAccount() : void
      {
         var _loc2_:BattleLevelParam = null;
         var _loc1_:LevelResultParam = null;
         if(GameFrame.battleModelManager && GameFrame.battleModelManager.levelInfo)
         {
            ApplicationFacade.getInstance().removeProxy("teamLoginSocketProxy");
            _loc2_ = GameFrame.battleModelManager.levelInfo as BattleLevelParam;
            if(_loc2_.isMultiplayer && _loc2_.isPK == false && _loc2_.isQc == false && _loc2_.isXzQc == false && _loc2_.isPvP == false)
            {
               _loc1_ = new LevelResultParam(false,GameFrame.time,1,1,1,1,_loc2_.Config.id,4,GameFrame.battleModelManager.useMagicWeaponCnt,GameFrame.battleModelManager.killMonsterCnt,GameFrame.battleModelManager.useBossCardCnt,"finishBattleByExitAccount");
               ApplicationFacade.getInstance().sendNotification("cmdExitBattleServer",{
                  "gate":null,
                  "result":_loc1_,
                  "type":"back"
               });
            }
         }
      }
      
      public static function GotoReplay() : void
      {
         var lvo:LevelConfigVO;
         var proxy:TreeKingProxy;
         if(!GameFrame.battleModelManager.levelInfo)
         {
            return;
         }
         lvo = GameFrame.battleModelManager.levelInfo.Config;
         if(!lvo)
         {
            return;
         }
         if(!lvo.canRetry)
         {
            CreateComponent.createWarnBar("当前副本无法再次挑战");
            return;
         }
         if(GameFrame.battleModelManager.levelInfo.isMultiplayer)
         {
            if(!lvo.islh())
            {
               return;
            }
         }
         if(GameFrame.battleModelManager.levelInfo.isVideo)
         {
            return;
         }
         if(lvo.isNewSkyTree())
         {
            proxy = ApplicationFacade.getInstance().retrieveProxy("MidAutumnProxy") as TreeKingProxy;
            if(!proxy)
            {
               proxy = new TreeKingProxy();
               ApplicationFacade.getInstance().registerProxy(proxy);
            }
            proxy.getCountBack(function(param1:*):void
            {
               var vo:DungeonWingHelperVo;
               var cnt:int;
               var ticket:int;
               var itemVo:ItemVo;
               var num:int;
               var str:String;
               var res:* = param1;
               if(res.code == 200)
               {
                  vo = Unify.vo(1,"DungeonWingHelper");
                  cnt = int(res.cnt || 0);
                  if(cnt < 1)
                  {
                     ticket = 0;
                     itemVo = BagModelManager.getIns().getUseItemVoById(Number(vo.consume_subType));
                     num = itemVo ? itemVo.count : 0;
                     str = "";
                     if(itemVo && num >= Number(vo.consume_count))
                     {
                        str = Unify.tip(925,[int(vo.consume_count),itemVo.configVo.name]);
                        ticket = 0;
                     }
                     else
                     {
                        str = Unify.tip(926,vo.challengeTicket);
                        ticket = 1;
                     }
                     CreateComponent.createWarnBar(str,0,false,false,false).backFunction = (function():*
                     {
                        var callBack:Function;
                        return callBack = function():void
                        {
                           proxy.buyCount({"ticket":ticket},function():void
                           {
                              CommandModelManager.rePlay();
                              ApplicationFacade.getInstance().removeMediator("GameOverMediator");
                              Unify.sendNotification("CLOSE_MODULE",null);
                           },function(param1:Object):void
                           {
                              if(param1.code == 500)
                              {
                                 CommandModelManager.gtoToLastTown();
                              }
                           });
                        };
                     })();
                  }
                  else
                  {
                     CommandModelManager.rePlay();
                     ApplicationFacade.getInstance().removeMediator("GameOverMediator");
                     Unify.sendNotification("CLOSE_MODULE",null);
                  }
               }
            });
            return;
         }
         CommandModelManager.rePlay(-1,"fromSetReplay");
         Unify.sendNotification("CLOSE_MODULE",null);
         CommandModelManager.pause();
      }
      
      public static function showAddHpNumber(param1:CharEntity, param2:int, param3:Point, param4:Boolean = false, param5:CharEntity = null) : void
      {
         var _loc6_:AttackInfoVO;
         try
         {
            if(param1.isHide && param1.userVo.isMe == false)
            {
               return;
            }
         }
         catch(error:Error)
         {
         }
         _loc6_ = new AttackInfoVO(null,param1.GetPosition(),param2,0,null,param1.userVo);
         _loc6_.bleedPos = new Point(param1.GetPosition().x,param1.GetPosition().y - 60);
         _loc6_.bleedPos = BScene(GameFrame.scene).localToGlobal(_loc6_.bleedPos);
         if(!param1.userVo.configVo.bleedOffset)
         {
            param1.userVo.configVo.bleedOffset = new Point(0,-60);
         }
         if(param3)
         {
            _loc6_.bleedPos = _loc6_.bleedPos.add(param3);
         }
         _loc6_.bleedPos = _loc6_.bleedPos.add(new Point(param1.GetDirection().x * param1.userVo.configVo.bleedOffset.x,param1.userVo.configVo.bleedOffset.y));
         _loc6_.isBao = param4;
         if(param2 > 0)
         {
            ApplicationFacade.getInstance().sendNotification("NF_ENTITY_ADD_HP",_loc6_);
         }
         else if(param2 < 0)
         {
            _loc6_.damageValue = Math.abs(_loc6_.damageValue);
            _loc6_.buffAttUser = true;
            ApplicationFacade.getInstance().sendNotification("NF_ENTITY_HURT",_loc6_);
         }
      }
      
      public static function showAddMpNumber(param1:CharEntity, param2:int, param3:Point) : void
      {
         if(!param1)
         {
            return;
         }
         var _loc4_:AttackInfoVO = new AttackInfoVO(null,param1.GetPosition(),param2,0,null,param1.userVo);
         _loc4_.bleedPos = new Point(param1.GetPosition().x,param1.GetPosition().y - 60);
         _loc4_.bleedPos = BScene(GameFrame.scene).localToGlobal(_loc4_.bleedPos);
         if(!param1.userVo.configVo.bleedOffset)
         {
            param1.userVo.configVo.bleedOffset = new Point(0,-60);
         }
         if(param3)
         {
            _loc4_.bleedPos = _loc4_.bleedPos.add(param3);
         }
         _loc4_.bleedPos = _loc4_.bleedPos.add(new Point(param1.GetDirection().x * param1.userVo.configVo.bleedOffset.x,param1.userVo.configVo.bleedOffset.y));
         ApplicationFacade.getInstance().sendNotification("NF_ENTITY_ADD_MP",_loc4_);
      }
      
      public static function pause() : void
      {
         GameFrame.current.Pause();
         _isGamePaused = true;
      }
      
      public static function resume() : void
      {
         GameFrame.current.Resume();
         _isGamePaused = false;
      }
      
      public static function pause2() : void
      {
         if(GameFrame.current.isPaused == false && ScreenManManager.getIns().deActivePauseGame)
         {
            GameFrame.current.Pause();
         }
      }
      
      public static function resume2() : void
      {
         if(_isGamePaused == false && ScreenManManager.getIns().deActivePauseGame)
         {
            GameFrame.current.Resume();
         }
      }
      
      public static function gtoToLastTown(param1:int = -1) : void
      {
         var _loc2_:TownParam = null;
         try
         {
            _loc2_ = UserModelManager.getIns().getLastEnterTown();
            if(_loc2_)
            {
               goToTown(_loc2_.Id,param1);
            }
            else
            {
               goToTown(1,param1);
            }
         }
         catch(error:Error)
         {
            if(GameData.isDevelopLocal)
            {
               throw error;
            }
         }
      }
      
      public static function ShowFriendOption(param1:UserVO, param2:*, param3:int, param4:int) : void
      {
         if(ApplicationFacade.getInstance().hasMediator("FriendOptionViewerMediator"))
         {
            ApplicationFacade.getInstance().removeMediator("FriendOptionViewerMediator");
         }
         ApplicationFacade.getInstance().registerMediator(new FriendOptionViewerMediator(new FriendOptionViewer(param1,param2,param3,param4)));
      }
      
      public static function RemoveFriendOption() : void
      {
         if(ApplicationFacade.getInstance().hasMediator("FriendOptionViewerMediator"))
         {
            ApplicationFacade.getInstance().removeMediator("FriendOptionViewerMediator");
         }
      }
      
      public static function RequestPetQc(param1:Object) : Boolean
      {
         var toWho:Object = param1;
         var nowtime:int = getTimer();
         ModelManager.getIns().lastRquestQcTime = nowtime;
         ApplicationFacade.getInstance().sendNotification("CMD_EnterTownCity",{
            "op":41,
            "param":{"targetId":toWho.userId},
            "callBack":function(param1:*):void
            {
               if(param1.code == 200)
               {
                  ApplicationFacade.getInstance().retrieveMediator("Battle").getViewComponent().addRequestQcTip(toWho.name);
               }
            }
         });
         return true;
      }
      
      public static function RequestQc(param1:Object) : Boolean
      {
         var _loc2_:int = 0;
         var _loc3_:int = getTimer();
         if(ModelManager.getIns().lastRquestQcTime != 0 && _loc3_ - ModelManager.getIns().lastRquestQcTime < 12000)
         {
            _loc2_ = 12 - (_loc3_ - ModelManager.getIns().lastRquestQcTime) / 1000;
            if(_loc2_ < 1)
            {
               _loc2_ = 1;
            }
            CreateComponent.createAutoWarnBar(_loc2_ + "秒后才能在发起切磋请求!");
            ApplicationFacade.getInstance().removeMediator("FriendOptionViewerMediator");
            return false;
         }
         ModelManager.getIns().lastRquestQcTime = _loc3_;
         ApplicationFacade.getInstance().sendNotification("CMD_EnterTownCity",{
            "op":4,
            "param":{
               "targetId":param1.userId,
               "dungeonId":50010
            }
         });
         ApplicationFacade.getInstance().retrieveMediator("Battle").getViewComponent().addRequestQcTip(param1.name);
         return true;
      }
      
      public static function RequestXzQc(param1:Object) : Boolean
      {
         var _loc2_:int = 0;
         var _loc3_:int = getTimer();
         if(ModelManager.getIns().lastRquestQcTime != 0 && _loc3_ - ModelManager.getIns().lastRquestQcTime < 12000)
         {
            _loc2_ = 12 - (_loc3_ - ModelManager.getIns().lastRquestQcTime) / 1000;
            if(_loc2_ < 1)
            {
               _loc2_ = 1;
            }
            CreateComponent.createAutoWarnBar(_loc2_ + "秒后才能在发起切磋请求!");
            ApplicationFacade.getInstance().removeMediator("FriendOptionViewerMediator");
            return false;
         }
         ModelManager.getIns().lastRquestQcTime = _loc3_;
         ApplicationFacade.getInstance().sendNotification("CMD_EnterTownCity",{
            "op":4,
            "param":{
               "targetId":param1.userId,
               "dungeonId":50080
            }
         });
         ApplicationFacade.getInstance().retrieveMediator("Battle").getViewComponent().addRequestQcTip(param1.name);
         return true;
      }
      
      public static function ShowFriendRqeust(param1:Object) : void
      {
         var _loc7_:int = 0;
         var _loc3_:IMediator = null;
         var _loc2_:Object = null;
         var _loc6_:int = 0;
         var _loc5_:int = 0;
         if(ModelManager.getIns().getAccpetQc() == false)
         {
            ApplicationFacade.getInstance().sendNotification("CMD_EnterTownCity",{
               "op":5,
               "param":{
                  "isAgree":0,
                  "targetId":param1.uid,
                  "token":param1.token
               }
            });
            return;
         }
         if(ApplicationFacade.getInstance().hasMediator("FriendRqeuestPetQcViewerMediator"))
         {
            return;
         }
         var _loc4_:Array = AssetName.noCanPk;
         _loc7_ = 0;
         while(_loc7_ < _loc4_.length)
         {
            if(ApplicationFacade.getInstance().hasMediator(_loc4_[_loc7_]))
            {
               ApplicationFacade.getInstance().sendNotification("CMD_EnterTownCity",{
                  "op":5,
                  "param":{
                     "isAgree":0,
                     "targetId":param1.uid,
                     "token":param1.token
                  }
               });
               return;
            }
            _loc7_++;
         }
         if(GameFrame.battleModelManager.levelInfo.Config.isTown)
         {
            if(ApplicationFacade.getInstance().hasMediator("FriendRqeuestQcViewerMediator"))
            {
               ModelManager.addFriendRequest(param1);
               return;
            }
            param1;
            _loc3_ = ApplicationFacade.getInstance().retrieveMediator("topLayer");
            _loc2_ = _loc3_.getViewComponent();
            _loc6_ = 470;
            _loc5_ = 295;
            ApplicationFacade.getInstance().registerMediator(new FriendRqeuestQcViewerMediator(new FriendRqeuestQcViewer(param1,_loc2_ as DisplayObject,_loc6_,_loc5_)));
         }
      }
      
      public static function ShowPetRqeust(param1:Object) : void
      {
         var _loc7_:int = 0;
         var _loc3_:IMediator = null;
         var _loc2_:Object = null;
         var _loc6_:int = 0;
         var _loc5_:int = 0;
         if(ModelManager.getIns().getAccpetQc() == false)
         {
            ApplicationFacade.getInstance().sendNotification("CMD_EnterTownCity",{
               "op":51,
               "param":{
                  "isAgree":0,
                  "targetId":param1.uid,
                  "token":param1.token
               }
            });
            return;
         }
         if(ApplicationFacade.getInstance().hasMediator("FriendRqeuestQcViewerMediator"))
         {
            return;
         }
         var _loc4_:Array = AssetName.noCanPk;
         _loc7_ = 0;
         while(_loc7_ < _loc4_.length)
         {
            if(ApplicationFacade.getInstance().hasMediator(_loc4_[_loc7_]))
            {
               ApplicationFacade.getInstance().sendNotification("CMD_EnterTownCity",{
                  "op":51,
                  "param":{
                     "isAgree":0,
                     "targetId":param1.uid,
                     "token":param1.token
                  }
               });
               return;
            }
            _loc7_++;
         }
         if(GameFrame.battleModelManager.levelInfo.Config.isTown)
         {
            if(ApplicationFacade.getInstance().hasMediator("FriendRqeuestPetQcViewerMediator"))
            {
               return;
            }
            param1;
            _loc3_ = ApplicationFacade.getInstance().retrieveMediator("topLayer");
            _loc2_ = _loc3_.getViewComponent();
            _loc6_ = 470;
            _loc5_ = 295;
            ApplicationFacade.getInstance().registerMediator(new FriendRqeuestPetQcViewerMediator(new FriendRqeuestPetQcViewer(param1,_loc2_ as DisplayObject,_loc6_,_loc5_)));
         }
      }
      
      public static function goToCbwBattle(param1:Object, param2:int = 1) : void
      {
         var _loc10_:LandformConfigVo = null;
         var _loc9_:int = 0;
         _loc9_ = 0;
         var _loc11_:int = 0;
         var _loc3_:Array = null;
         var _loc8_:int = 0;
         _loc11_ = 0;
         var _loc7_:Number = Number(NaN);
         param2 = UserModelManager.getIns().getCurretPlayerInfo().pMode;
         if(param1 && param1.hasOwnProperty("type"))
         {
            if(param1.type == 0)
            {
               _loc10_ = LandFormProxy.getConfigById(param1.userdata.landformId);
               _loc9_ = _loc10_.dungeon;
               CommandModelManager.goToPreviewCbw(_loc9_,param1,false,param2);
               return;
            }
         }
         if(ApplicationFacade.getInstance().hasMediator("Battle"))
         {
            exitBattle(null,null,-1,true,true);
         }
         param1;
         _loc10_ = LandFormProxy.getConfigById(param1.userdata.landformId);
         _loc9_ = _loc10_.dungeon;
         var _loc6_:LevelConfigVO = LevelModelManager.getIns().getLevelByID(_loc9_);
         if(!_loc6_)
         {
            CreateComponent.createAutoWarnBar("副本表中找不到id=" + _loc9_);
            return;
         }
         if(GameData.playerIsInTown == false)
         {
            SimpleTextLog.getIns().log("正在副本中");
            return;
         }
         var _loc4_:int = 1;
         var _loc5_:BattleLevelParam = new BattleLevelParam(_loc6_,_loc4_,param2 == 2,false,null);
         _loc5_.isCard = true;
         _loc5_.preloadMonsterIds = [];
         _loc5_.cardUserData = param1;
         param1.userLayout = [];
         _loc11_ = 0;
         while(_loc11_ < param1.userdata.ul.length)
         {
            _loc3_ = param1.userdata.ul[_loc11_];
            _loc8_ = 0;
            while(_loc8_ < _loc3_.length)
            {
               param1.userLayout.push({
                  "id":_loc3_[_loc8_][0],
                  "card":_loc3_[_loc8_][1],
                  "entityId":_loc3_[_loc8_][2]
               });
               _loc8_++;
            }
            _loc11_++;
         }
         _loc11_ = 0;
         while(_loc11_ < param1.userLayout.length)
         {
            _loc7_ = CardProxy.getConfigById(param1.userLayout[_loc11_].card,false).relateMonsteId;
            if(_loc5_.preloadMonsterIds.indexOf(_loc7_) < 0)
            {
               _loc5_.preloadMonsterIds.push(_loc7_);
            }
            _loc11_++;
         }
         _loc5_.isLoadingAsset = true;
         ApplicationFacade.getInstance().sendNotification(Const.CMD_GO_TO_BATTLE,_loc5_);
         GameData.playerIsInTown = false;
      }
      
      public static function goToPreviewCbw(param1:int, param2:Object, param3:Boolean, param4:int = 1) : void
      {
         var _loc11_:int = 0;
         var _loc5_:Array = null;
         var _loc10_:int = 0;
         _loc11_ = 0;
         var _loc9_:Number = Number(NaN);
         if(ApplicationFacade.getInstance().hasMediator("Battle"))
         {
            exitBattle(null);
         }
         var _loc8_:LevelConfigVO = LevelModelManager.getIns().getLevelByID(param1);
         if(!_loc8_)
         {
            CreateComponent.createAutoWarnBar("副本表中找不到id=" + param1);
            return;
         }
         param4 = UserModelManager.getIns().getCurretPlayerInfo().pMode;
         param2.userLayout = [];
         _loc11_ = 0;
         while(_loc11_ < param2.userdata.ul.length)
         {
            _loc5_ = param2.userdata.ul[_loc11_];
            _loc10_ = 0;
            while(_loc10_ < _loc5_.length)
            {
               param2.userLayout.push({
                  "id":_loc5_[_loc10_][0],
                  "card":_loc5_[_loc10_][1],
                  "entityId":_loc5_[_loc10_][2]
               });
               _loc10_++;
            }
            _loc11_++;
         }
         var _loc6_:int = 1;
         var _loc7_:BattleLevelParam = new BattleLevelParam(_loc8_,_loc6_,param4 == 2,false,null);
         _loc7_.isCard = true;
         _loc7_.isPreview = true;
         _loc7_.isMyCbw = param3;
         _loc7_.preloadMonsterIds = [];
         _loc7_.cardUserData = param2;
         _loc11_ = 0;
         while(_loc11_ < param2.userLayout.length)
         {
            _loc9_ = CardProxy.getConfigById(param2.userLayout[_loc11_].card,false).relateMonsteId;
            if(_loc7_.preloadMonsterIds.indexOf(_loc9_) < 0)
            {
               _loc7_.preloadMonsterIds.push(_loc9_);
            }
            _loc11_++;
         }
         _loc7_.isLoadingAsset = true;
         ApplicationFacade.getInstance().sendNotification(Const.CMD_GO_TO_BATTLE,_loc7_);
         GameData.playerIsInTown = false;
      }
      
      public static function failXingDou() : void
      {
         var _loc1_:LevelResultParam = new LevelResultParam(false,GameFrame.time,0,0,0,0,GameFrame.battleModelManager.levelInfo.Config.id,0,GameFrame.battleModelManager.useMagicWeaponCnt,GameFrame.battleModelManager.killMonsterCnt,GameFrame.battleModelManager.useBossCardCnt,"failXingDou");
         _loc1_.starInfo = 0;
         _loc1_.isXingDou = true;
         ApplicationFacade.getInstance().sendNotification("CMD_GAMEOVER",_loc1_);
         MazeDungeonManager.getIns().FinishBattle(false,_loc1_.time,null);
         GameFrame.current.Pause();
      }
      
      public static function gotoTry(param1:int) : void
      {
         GameObject.Clear();
         goToBattle(2100101,UserModelManager.getIns().getCurretPlayerInfo().pMode,false,1,{"charId":param1});
      }
   }
}

