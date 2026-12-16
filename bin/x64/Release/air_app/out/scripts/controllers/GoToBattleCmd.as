package controllers
{
   import com.wdcgame.engine.actions.man.ActionState;
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.error.NullError;
   import com.wdcgame.engine.model.SkillConfigVO;
   import com.wdcgame.engine.model.TakeSkillParam;
   import com.wdcgame.engine.model.UserVOBase;
   import com.wdcgame.engine.model.proxy.DungeonRoleProxy;
   import com.wdcgame.engine.model.proxy.DungeonTryPlayProxy;
   import com.wdcgame.frame.ApplicationFacade;
   import com.wdcgame.utils.SimpleTextLog;
   import controllers.battle.union.HandUnionBossInfoCmd;
   import controllers.battle.union.HandWorldBossInfoCmd;
   import flash.net.URLLoader;
   import flash.net.URLRequest;
   import localfix.LocalDailyFourUI;
   import models.GameData;
   import models.configs.CommonConfig;
   import models.configs.PvpPowerAttributeConfigVO;
   import models.constants.Const;
   import models.managers.BattleModelManager;
   import models.managers.ChapterRoleManager;
   import models.managers.TowerModelManager;
   import models.managers.UserModelManager;
   import models.proxys.NewBattleHander;
   import models.proxys.PvpPowerAttributeProxy;
   import models.vo.BattleLevelParam;
   import models.vo.DungeonTowerConfigVO;
   import models.vo.PetConfigVO;
   import models.vo.PetUserVO;
   import models.vo.UserVO;
   import models.vo.module.ItemVoManager;
   import models.vo.players.Equipment;
   import modules.unionWar.model.UnionWarManager;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class GoToBattleCmd extends SimpleCommand
   {
      
      private static const useNew2:Boolean = true;
      
      private static const propertyS:Array = ["hpMax","mpMax","atk","phyDef","reHP","reMP"];
      
      private static const propertyP:Array = ["hit","dodge","critical","toughness","lucky","guardian"];
      
      private var bparam:BattleLevelParam;
      
      private var minfightPower:int;
      
      private var maxfightPower:int;
      
      private var correction:Number;
      
      private var PropertyTotal:Array;
      
      private var PropertyTotal2:Array;
      
      private var correctionRatioS:Number = 1;
      
      private var PVPcorrection:Number;
      
      private var correctionRatioP:Number = 1;
      
      public function GoToBattleCmd()
      {
         super();
         Const.CMD_GO_TO_BATTLE;
      }
      
      private static function gbprobe(tag:String) : void
      {
         try
         {
            new URLLoader().load(new URLRequest("http://127.0.0.1:8000/__zm5sp/B_" + tag));
         }
         catch(e:Error)
         {
         }
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc43_:int;
         var _loc25_:Array;
         var _loc38_:Object;
         var _loc19_:UserVO;
         var _loc7_:UserVO;
         var _loc6_:UserVO;
         var _loc28_:int;
         var _loc21_:Object;
         var _loc46_:int;
         var _loc14_:int;
         var _loc2_:int;
         var _loc26_:int;
         var _loc17_:PetConfigVO;
         var _loc10_:PetUserVO;
         var _loc39_:UserVO;
         var _loc41_:Boolean;
         var _loc45_:int;
         var _loc3_:TakeSkillParam;
         var _loc27_:DungeonTowerConfigVO;
         var _loc22_:UserVO;
         var _loc35_:Number;
         var _loc36_:Object;
         var _loc24_:PetUserVO;
         var _loc40_:UserVO;
         var _loc5_:Boolean;
         var _loc42_:Boolean;
         var _loc18_:Object;
         var _loc11_:int;
         var _loc34_:Object;
         var _loc29_:int;
         var _loc9_:Number;
         var _loc4_:Boolean;
         var _loc37_:Object;
         var _loc20_:Array;
         var _loc16_:Boolean;
         var _loc31_:int;
         var _loc30_:UserVO;
         var _loc32_:int;
         var _loc23_:UserVO;
         var _loc8_:Object;
         var _loc13_:Object;
         var _loc15_:int;
         var _loc12_:Boolean;
         var _loc33_:int;
         var _loc44_:String;
         gbprobe("EXEC_START");
         _loc43_ = 0;
         _loc25_ = null;
         _loc38_ = null;
         _loc19_ = null;
         _loc7_ = null;
         _loc6_ = null;
         _loc7_ = null;
         _loc6_ = null;
         _loc7_ = null;
         _loc6_ = null;
         _loc28_ = 0;
         _loc28_ = 0;
         _loc21_ = null;
         _loc46_ = 0;
         _loc28_ = 0;
         _loc14_ = 0;
         _loc2_ = 0;
         _loc14_ = 0;
         _loc2_ = 0;
         _loc28_ = 0;
         _loc26_ = 0;
         _loc17_ = null;
         _loc10_ = null;
         _loc39_ = null;
         _loc41_ = false;
         _loc45_ = 0;
         _loc3_ = null;
         _loc27_ = null;
         _loc22_ = null;
         _loc28_ = 0;
         _loc28_ = 0;
         _loc35_ = Number(NaN);
         _loc28_ = 0;
         _loc36_ = null;
         _loc24_ = null;
         _loc40_ = null;
         _loc5_ = false;
         _loc42_ = false;
         _loc18_ = null;
         _loc11_ = 0;
         _loc34_ = null;
         _loc29_ = 0;
         _loc9_ = Number(NaN);
         _loc4_ = false;
         _loc37_ = null;
         _loc20_ = null;
         _loc16_ = false;
         _loc31_ = 0;
         _loc30_ = null;
         _loc32_ = 0;
         _loc31_ = 0;
         _loc23_ = null;
         _loc8_ = null;
         _loc13_ = null;
         _loc15_ = 0;
         super.execute(param1);
         bparam = param1.getBody() as BattleLevelParam;
         if(!bparam)
         {
            throw new NullError();
         }
         _loc12_ = UserModelManager.getIns().getCanEnterLevel(bparam.Config,true);
         SimpleTextLog.getIns().log2("canin=" + _loc12_);
         if(!_loc12_)
         {
            return;
         }
         facade.sendNotification("CLOSE_VIEW");
         ApplicationFacade.getInstance().removeMediator("TownMapMediator");
         facade.sendNotification("CMD_CLOSE_MODULE",null,"closeAllModule");
         if(LoadTeamBattleAssetCmd.levo == bparam.Config && LoadTeamBattleAssetCmd.randomBirth.length > 0)
         {
            SimpleTextLog.getIns().log("LoadTeamBattleAssetCmd.randomBirth",LoadTeamBattleAssetCmd.randomBirth);
            _loc43_ = 0;
            while(_loc43_ < LoadTeamBattleAssetCmd.randomBirth.length)
            {
               _loc25_ = LoadTeamBattleAssetCmd.randomBirth[_loc43_];
               bparam.addRandomMonsterBirth(_loc25_[0],_loc25_[1]);
               _loc43_++;
            }
            LoadTeamBattleAssetCmd.randomBirth.length = 0;
         }
         BattleModelManager.getIns().setCurrentLevelInfo(bparam);
         _loc33_ = 1;
         UserVOBase.Reset_EID();
         if(_loc12_)
         {
            if(bparam.Config.fixedAttribute)
            {
               _loc7_ = getP1(UserModelManager.getIns().playerUserVo1);
               bparam.addUservo(_loc7_,false);
               _loc6_ = getP1(UserModelManager.getIns().playerUserVo2);
               bparam.addUservo(_loc6_,false);
            }
            else if(bparam.Config.fixedUserAttribute)
            {
               _loc7_ = getCP1(UserModelManager.getIns().playerUserVo1);
               bparam.addUservo(_loc7_,false);
               _loc6_ = getCP1(UserModelManager.getIns().playerUserVo2);
               bparam.addUservo(_loc6_,false);
            }
            else if(bparam.Config.isTryPlay)
            {
               _loc7_ = getTryP(bparam.otherData.charId,UserModelManager.getIns().playerUserVo1);
               bparam.addUservo(_loc7_,false);
               _loc6_ = getTryP(bparam.otherData.charId,UserModelManager.getIns().playerUserVo2);
               bparam.addUservo(_loc6_,false);
            }
            else
            {
               if(bparam.isMultiplayer == false)
               {
                  if(bparam.Config.isPk())
                  {
                     _loc28_ = 0;
                     while(_loc28_ < bparam.Response.message.playerInfos.length)
                     {
                        _loc38_ = bparam.Response.message.playerInfos[_loc28_];
                        if(_loc38_ == null)
                        {
                           _loc38_ = bparam.Response.message.playerInfos[0];
                        }
                        if(_loc38_ is UserVO)
                        {
                           _loc19_ = _loc38_ as UserVO;
                           bparam.SaveData(_loc38_);
                        }
                        else
                        {
                           _loc19_ = UserModelManager.getIns().BuildUserVoByObject(_loc38_,_loc33_,_loc38_.playerId,"role",1,_loc38_.name,false,true);
                           _loc19_.Id = UserVOBase.getEID();
                        }
                        _loc19_.oldProperty = {"hpMax":_loc19_.hpMax};
                        _loc19_.teamPs = _loc28_;
                        _loc19_.hpMax *= CommonConfig.pkHpMaxQualificationIndex;
                        _loc19_.hp = _loc19_.hpMax;
                        _loc19_.isNotJoinBattle = false;
                        if(GameData.isDebug == false)
                        {
                        }
                        _loc33_++;
                        if(_loc28_ == 1)
                        {
                           _loc19_.isMe = false;
                           _loc19_.isRobot = true;
                        }
                        bparam.addUservo(_loc19_,false);
                        _loc19_.isPk = true;
                        _loc28_++;
                     }
                  }
                  else if(bparam.isPetPk || bparam.isPetLeiTai)
                  {
                     BattleModelManager.getIns().addPetPkLog(-1,null,null);
                     _loc28_ = 0;
                     while(_loc28_ < bparam.Response.message.playerInfos.length)
                     {
                        _loc19_ = bparam.Response.message.playerInfos[_loc28_];
                        if(_loc19_)
                        {
                           _loc19_.Id = UserVOBase.getEID();
                           _loc19_.teamPs = _loc28_;
                           _loc19_.hpMax *= CommonConfig.petpkHpMaxQualificationIndex;
                           _loc19_.hp = _loc19_.hpMax;
                           _loc19_.isPk = true;
                           _loc19_.isPetPk = true;
                           _loc19_.isMultiple = true;
                           if(_loc19_.userId == 0 || isNaN(_loc19_.userId))
                           {
                              _loc19_.userId = UserModelManager.getIns().getCurretPlayerInfo().uid;
                           }
                           _loc21_ = _loc19_.cloneToObject();
                           delete _loc21_.configVo;
                           delete _loc21_.keyboard;
                           _loc46_ = _loc19_.isMe ? 0 : 1;
                           BattleModelManager.getIns().addPetPkLog(_loc46_,"start_" + _loc19_.Id + "_" + _loc19_.userId,_loc21_);
                           bparam.addUservo(_loc19_,false);
                           SimpleTextLog.getIns().log("宠物" + _loc19_.name,"hp=" + _loc19_.hp,"dark=" + _loc19_.alldarkResist,"fire=" + _loc19_.allfireResist,"water=" + _loc19_.allwaterResist,"wind=" + _loc19_.allwindResist,"wood=" + _loc19_.allwoodResist,"light=" + _loc19_.alllightResist,"soil=" + _loc19_.allsoilResist,"lray=" + _loc19_.allrayResist);
                        }
                        _loc28_++;
                     }
                  }
                  else if(bparam.isPetTower)
                  {
                     _loc28_ = 0;
                     while(_loc28_ < bparam.Response.message.playerInfos.length)
                     {
                        _loc19_ = bparam.Response.message.playerInfos[_loc28_];
                        if(_loc19_)
                        {
                           _loc19_.Id = UserVOBase.getEID();
                           _loc19_.teamPs = _loc28_ % 3;
                           _loc19_.hpMax *= CommonConfig.petpkHpMaxQualificationIndex;
                           _loc19_.hp = _loc19_.hpMax;
                           bparam.addUservo(_loc19_,false);
                           _loc19_.isPk = true;
                           _loc19_.isPetPk = true;
                           _loc19_.isPetTower = true;
                           _loc19_.isMultiple = true;
                           SimpleTextLog.getIns().log("宠物 " + _loc19_.name,"hp=" + _loc19_.hp,"dark=" + _loc19_.alldarkResist,"fire=" + _loc19_.allfireResist,"water=" + _loc19_.allwaterResist,"wind=" + _loc19_.allwindResist,"wood=" + _loc19_.allwoodResist,"light=" + _loc19_.alllightResist,"soil=" + _loc19_.allsoilResist,"lray=" + _loc19_.allrayResist);
                        }
                        _loc28_++;
                     }
                  }
                  else if(bparam.isUnionBoss)
                  {
                     _loc14_ = HandUnionBossInfoCmd.ResuretionTotalTime;
                     _loc2_ = 0;
                     while(_loc2_ < bparam.Response.message.playerInfos.length)
                     {
                        _loc38_ = bparam.Response.message.playerInfos[_loc2_];
                        _loc19_ = UserModelManager.getIns().BuildUserVoByObject(_loc38_.userdata,_loc33_,_loc38_.uid,"role",1,_loc38_.userdata.name,false);
                        _loc19_.Id = UserVOBase.getEID();
                        _loc19_.teamPs = _loc2_;
                        _loc19_.isNotJoinBattle = false;
                        bparam.addUservo(_loc19_,false);
                        if(HandUnionBossInfoCmd.UserHPMP)
                        {
                           _loc19_.SetHp(HandUnionBossInfoCmd.UserHPMP.hp);
                           _loc19_.SetMp(HandUnionBossInfoCmd.UserHPMP.mp);
                        }
                        _loc19_.isMe = true;
                        _loc2_++;
                     }
                  }
                  else if(bparam.isWorldBoss)
                  {
                     gbprobe("WB_BRANCH_enter");
                     _loc14_ = HandWorldBossInfoCmd.ResuretionTotalTime;
                     _loc2_ = 0;
                     while(_loc2_ < bparam.Response.message.playerInfos.length)
                     {
                        _loc38_ = bparam.Response.message.playerInfos[_loc2_];
                        gbprobe("WB_LOOP_i" + _loc2_ + "_ud" + (_loc38_ && _loc38_.userdata ? (_loc38_.userdata is UserVO ? "VO" : "OBJ") : "nil") + "_nm" + (_loc38_ && _loc38_.userdata ? String(_loc38_.userdata.name).slice(0,6) : "nil"));
                        try
                        {
                           if(_loc38_.userdata is UserVO)
                           {
                              _loc19_ = _loc38_.userdata as UserVO;
                              gbprobe("WB_REUSE_VO_i" + _loc2_);
                           }
                           else
                           {
                              _loc19_ = UserModelManager.getIns().BuildUserVoByObject(_loc38_.userdata,_loc33_,_loc38_.uid,"role",1,_loc38_.userdata.name,false);
                              gbprobe("WB_BUILD_OK_i" + _loc2_);
                           }
                        }
                        catch(e:Error)
                        {
                           gbprobe("WB_BUILD_THROW_i" + _loc2_ + "_" + e.errorID + "_" + String(e.message).slice(0,20));
                           throw e;
                        }
                        _loc19_.Id = UserVOBase.getEID();
                        _loc19_.teamPs = _loc2_;
                        _loc19_.isNotJoinBattle = false;
                        _loc19_.isFightWorldBoss = true;
                        bparam.addUservo(_loc19_,false);
                        gbprobe("WB_ADDUSERVO_OK_i" + _loc2_);
                        _loc19_.isMe = true;
                        _loc2_++;
                     }
                     gbprobe("WB_BRANCH_done");
                  }
                  else if(bparam.isTongTian)
                  {
                     _loc28_ = 0;
                     while(_loc28_ < bparam.Response.message.playerInfos.length)
                     {
                        _loc38_ = bparam.Response.message.playerInfos[_loc28_];
                        if(_loc38_ is UserVO)
                        {
                           _loc19_ = _loc38_ as UserVO;
                           bparam.SaveData(_loc38_);
                           _loc33_ = 1;
                        }
                        else
                        {
                           _loc33_ = 2;
                           _loc19_ = UserModelManager.getIns().BuildUserVoByObject(_loc38_,_loc33_,_loc38_.playerId,"role",1,_loc38_.name,false,true);
                           _loc19_.Id = UserVOBase.getEID();
                           _loc19_.isMe = false;
                           _loc19_.isRobot = true;
                           if(_loc38_.isHire)
                           {
                              _loc19_.isTeam = true;
                           }
                           if(!_loc38_.isHire && _loc38_.equipments && _loc38_.equipments.pet)
                           {
                              _loc26_ = int(_loc38_.equipments.pet.id);
                              _loc17_ = ItemVoManager.getIns().getConfigVoById(_loc26_) as PetConfigVO;
                              if(_loc17_.type == 2)
                              {
                                 _loc17_ = ItemVoManager.getIns().getConfigVoById(_loc17_.switchId) as PetConfigVO;
                                 _loc26_ = _loc17_.id;
                              }
                              _loc38_.equipments.pet.id = _loc38_.equipments.pet.charId = _loc26_;
                              _loc38_.equipments.pet.campId = 2;
                              _loc10_ = UserModelManager.getIns().BuildUserVoByObject(_loc38_.equipments.pet,_loc33_,0,"pet",_loc28_ + 1,"pet") as PetUserVO;
                              _loc19_.currentPet = _loc10_;
                           }
                        }
                        _loc19_.oldProperty = {"hpMax":_loc19_.hpMax};
                        _loc19_.teamPs = _loc28_;
                        _loc19_.hpMax *= CommonConfig.pkHpMaxQualificationIndex;
                        _loc19_.hp = _loc19_.hpMax;
                        _loc19_.isNotJoinBattle = false;
                        bparam.addUservo(_loc19_,false);
                        _loc19_.isPk = true;
                        _loc28_++;
                     }
                  }
                  else if(bparam.Config.countdownMode == 3)
                  {
                     _loc39_ = UserModelManager.getIns().playerUserVo1;
                     _loc41_ = false;
                     if(_loc39_.isNotJoinBattle)
                     {
                        _loc39_ = UserModelManager.getIns().playerUserVo2;
                        _loc41_ = true;
                     }
                     _loc45_ = 0;
                     while(_loc45_ < 2)
                     {
                        _loc33_ = _loc45_ + 1;
                        _loc38_ = _loc39_.cloneToObject();
                        _loc19_ = UserModelManager.getIns().BuildUserVoByObject(_loc38_,_loc33_,_loc38_.playerId,"role",1,_loc38_.name,false,true);
                        _loc19_.Id = UserVOBase.getEID();
                        _loc19_.equipments = _loc39_.equipments;
                        _loc19_.isNotJoinBattle = false;
                        _loc19_.CloneUvoAllProperty(_loc39_);
                        _loc19_.keyBoard = _loc39_.keyBoard;
                        if(_loc45_ == 0)
                        {
                           _loc19_.clearTakeSkill();
                           _loc19_.userId = _loc39_.userId;
                           for(_loc44_ in _loc39_.takeSkills)
                           {
                              _loc3_ = _loc39_.takeSkills[_loc44_];
                              _loc19_.setTakeSkill(_loc3_.skid,_loc3_.itemId,_loc3_.acname);
                           }
                           _loc19_.isPKSelf = true;
                           _loc19_.isPk = true;
                           if(_loc41_)
                           {
                              _loc19_.ps = 2;
                           }
                        }
                        else if(_loc45_ == 1)
                        {
                           _loc19_.isMe = false;
                           _loc19_.isRobot = true;
                           _loc19_.teamPs = _loc45_;
                           _loc19_.isPk = true;
                           _loc19_.isNotShowName = true;
                           _loc19_.isNotShowTitle = true;
                        }
                        _loc19_.oldProperty = {"hpMax":_loc19_.hpMax};
                        _loc19_.hpMax *= CommonConfig.pkHpMaxQualificationIndex;
                        _loc19_.hp = _loc19_.hpMax;
                        if(_loc19_.isMe == false)
                        {
                           _loc27_ = TowerModelManager.getIns().currDungeonTowerConfig;
                           TowerModelManager.curr(_loc19_,_loc27_ ? _loc27_.dungeonCorrection : 1,1,_loc19_.level);
                        }
                        bparam.addUservo(_loc19_,false);
                        _loc45_++;
                     }
                     if(_loc41_)
                     {
                        _loc22_ = UserVO(bparam.users[0]);
                        bparam.users[0] = bparam.users[1];
                        bparam.users[1] = _loc22_;
                     }
                  }
                  else if(bparam.Config.countdownMode > 0)
                  {
                     if(UserModelManager.getIns().playerUserVo1.isNotJoinBattle == false)
                     {
                        bparam.addUservo(UserModelManager.getIns().playerUserVo1,false,false);
                     }
                     else if(UserModelManager.getIns().playerUserVo2)
                     {
                        if(UserModelManager.getIns().playerUserVo2.isNotJoinBattle == false)
                        {
                           bparam.addUservo(UserModelManager.getIns().playerUserVo2,false,false);
                        }
                     }
                  }
                  else if(bparam.Config.isChapter())
                  {
                     bparam.addUservo(ChapterRoleManager.getIns().getUserVo(),false,false);
                  }
                  else if(bparam.Config.islh())
                  {
                     _loc28_ = 0;
                     while(_loc28_ < bparam.Response.message.playerInfos.length)
                     {
                        _loc38_ = bparam.Response.message.playerInfos[_loc28_];
                        _loc19_ = UserModelManager.getIns().BuildUserVoByObject(_loc38_,_loc33_,_loc38_.playerId,"role",1,_loc38_.name,false,false);
                        _loc19_.Id = UserVOBase.getEID();
                        _loc19_.teamPs = _loc28_;
                        _loc19_.isNotJoinBattle = false;
                        _loc19_.isMe = true;
                        bparam.addUservo(_loc19_,false);
                        _loc28_++;
                     }
                  }
                  else if(bparam.Config.isPetBrawl())
                  {
                     _loc28_ = 0;
                     while(_loc28_ < bparam.Response.message.playerInfos.length)
                     {
                        _loc19_ = bparam.Response.message.playerInfos[_loc28_];
                        bparam.addUservo(_loc19_,false);
                        _loc28_++;
                     }
                  }
                  else if(bparam.Config.isHetiBattle())
                  {
                     _loc35_ = UserModelManager.getIns().getCurretPlayerInfo().uid;
                     _loc28_ = 0;
                     while(_loc28_ < bparam.Response.message.playerInfos.length)
                     {
                        _loc36_ = bparam.Response.message.playerInfos[_loc28_];
                        _loc36_.charId = _loc36_.id;
                        _loc24_ = UserModelManager.getIns().BuildUserVoByObject(_loc36_,1,0,"pet",1,"horse",false,false,false) as PetUserVO;
                        _loc24_.userId = _loc35_;
                        _loc24_.playerId = _loc35_;
                        _loc24_.isMe = true;
                        _loc24_._isHeTi = true;
                        _loc24_.campId = 1;
                        _loc24_.Init();
                        _loc24_.endurance = _loc24_.enduranceMax;
                        _loc24_.reduceEndurance = 0;
                        if(!_loc24_.equipments)
                        {
                           _loc24_.equipments = new Equipment();
                        }
                        if(bparam.Config.id == 500142)
                        {
                           _loc40_ = UserModelManager.getIns().playerUserVo1;
                           if(_loc40_.isNotJoinBattle && UserModelManager.getIns().playerUserVo2)
                           {
                              if(UserModelManager.getIns().playerUserVo2.isNotJoinBattle == false)
                              {
                                 _loc40_ = UserModelManager.getIns().playerUserVo2;
                              }
                           }
                           _loc24_.playerUserVo = _loc40_;
                           _loc24_.copyPropertyFrom(_loc24_,true);
                           _loc24_.hp = _loc24_.hpMax;
                        }
                        bparam.addUservo(_loc24_,false,false,false,true);
                        _loc24_.traceProperty();
                        _loc28_++;
                     }
                  }
                  else
                  {
                     _loc5_ = bparam.Config.inheritPrevPlayerProperty;
                     _loc42_ = bparam.Config.inheritPrevPlayerXP;
                     bparam.addUservo(UserModelManager.getIns().playerUserVo1,_loc5_,_loc42_);
                     bparam.addUservo(UserModelManager.getIns().playerUserVo2,_loc5_,_loc42_);
                  }
               }
               else
               {
                  if(bparam.isPvP || bparam.isPvP2 || bparam.isXzQc)
                  {
                     _loc11_ = 0;
                     _loc29_ = 0;
                     while(_loc29_ < bparam.Response.message.playerInfos.length)
                     {
                        _loc38_ = bparam.Response.message.playerInfos[_loc29_];
                        if(!SimpleTextLog.Close)
                        {
                           SimpleTextLog.getIns().log2("gotobattle:=====================",JSON.stringify(_loc38_));
                        }
                        if(_loc38_)
                        {
                           if(!_loc34_)
                           {
                              _loc34_ = _loc38_;
                           }
                           if(_loc38_.fightPower > _loc11_)
                           {
                              _loc18_ = _loc38_;
                              _loc11_ = int(_loc38_.fightPower);
                           }
                           else
                           {
                              _loc34_ = _loc38_;
                           }
                        }
                        _loc29_++;
                     }
                     this.maxfightPower = _loc11_;
                     this.minfightPower = _loc34_.fightPower;
                     _loc9_ = _loc11_ / _loc34_.fightPower * CommonConfig.PVPcorrection;
                     this.correction = _loc9_;
                     _loc4_ = true;
                     SimpleTextLog.getIns().log2("minPlayer.fightPower",_loc34_.fightPower,"maxfightPower",_loc11_,"CommonConfig.PVPcorrection",CommonConfig.PVPcorrection);
                     if(_loc34_.fightPower / _loc11_ > CommonConfig.PVPcorrection)
                     {
                        _loc4_ = false;
                     }
                     this.PVPcorrection = CommonConfig.PVPcorrection;
                  }
                  _loc20_ = [];
                  _loc16_ = false;
                  _loc31_ = 0;
                  while(_loc31_ < bparam.Response.message.playerInfos.length)
                  {
                     _loc38_ = bparam.Response.message.playerInfos[_loc31_];
                     if(_loc38_ && _loc38_.playerId == UserModelManager.getIns().getCurretPlayerInfo().uid)
                     {
                        _loc16_ = true;
                     }
                     if(_loc38_)
                     {
                        if(_loc38_.equipments && _loc38_.equipments.title)
                        {
                           _loc38_.equipments.title.expiredTime = -1;
                        }
                        if(_loc38_.equipments && _loc38_.equipments.fashionArmor)
                        {
                           _loc38_.equipments.fashionArmor.expiredTime = -1;
                        }
                        if(_loc38_.equipments && _loc38_.equipments.fashionHelmet)
                        {
                           _loc38_.equipments.fashionHelmet.expiredTime = -1;
                        }
                        if(_loc38_.equipments && _loc38_.equipments.fashionWeapon)
                        {
                           _loc38_.equipments.fashionWeapon.expiredTime = -1;
                        }
                        _loc30_ = UserModelManager.getIns().BuildUserVoByObject(_loc38_,_loc33_,_loc38_.playerId,"role",1,_loc38_.name,false,_loc38_.isRobot);
                        _loc20_[_loc31_] = _loc30_;
                        if(_loc18_ && _loc38_.entityId == _loc18_.entityId)
                        {
                           _loc37_ = getPlayerProperty(_loc30_);
                        }
                     }
                     _loc31_++;
                  }
                  _loc32_ = int(bparam.Response.message.playerInfos.length);
                  SimpleTextLog.getIns().log("plen=" + _loc32_);
                  _loc33_ = 1;
                  _loc31_ = 0;
                  while(_loc31_ < _loc32_)
                  {
                     _loc38_ = bparam.Response.message.playerInfos[_loc31_];
                     if(_loc38_)
                     {
                        _loc23_ = _loc20_[_loc31_];
                        _loc23_.campId = _loc33_;
                        SimpleTextLog.getIns().log2("add uvo",_loc23_.name,_loc23_.campId,"uvo.isMe=" + _loc23_.isMe);
                        _loc23_.Id = _loc31_;
                        _loc23_.isTeam = true;
                        _loc23_.isQc = bparam.isQc;
                        this.tracePvp(_loc23_,"前");
                        _loc23_.teamPs = _loc31_;
                        bparam.addUservo(_loc23_,false);
                        if(bparam.Config.isHalo())
                        {
                           _loc23_.haloState = 1;
                        }
                     }
                     else
                     {
                        bparam.addUservo(null,false,false,true);
                     }
                     if(!_loc23_)
                     {
                        SimpleTextLog.getIns().log2("uvo=null.");
                     }
                     if(bparam.isQc)
                     {
                        if(_loc23_)
                        {
                           _loc23_.oldProperty = {"hpMax":_loc23_.hpMax};
                           _loc23_.hpMax *= CommonConfig.pkHpMaxQualificationIndex;
                           _loc23_.hp = _loc23_.hpMax;
                           this.setXpSkillLev(_loc23_,1);
                        }
                        _loc33_++;
                     }
                     else if(bparam.isPvP || bparam.isXzQc)
                     {
                        _loc23_.isPvP = true;
                        if(_loc38_.isRobot)
                        {
                           _loc23_.isRobot = true;
                        }
                        else
                        {
                           this.setXpSkillLev(_loc23_,1);
                        }
                        if(_loc38_.isVideo)
                        {
                           if(!_loc16_)
                           {
                              if(_loc31_ == 0)
                              {
                                 _loc23_.isMe = true;
                              }
                           }
                        }
                        this.tracePvp(_loc23_,"前");
                        _loc23_.fightPowerOld = _loc23_.fightPower;
                        if(_loc4_)
                        {
                           this.PropertyTotal2 = this.getPropertyTotal2(_loc23_);
                           this.correction = this.getNewCorrection(this.PropertyTotal2,_loc23_,_loc11_,minfightPower);
                           this.PropertyTotal = this.getCorrMin(_loc11_ / 12,_loc23_,_loc9_);
                        }
                        _loc23_.oldProperty = {"hpMax":_loc23_.hpMax};
                        if((bparam.isPvP || bparam.isXzQc) && _loc4_ && _loc38_.entityId != _loc18_.entityId)
                        {
                           this.minfightPower = _loc23_.fightPower;
                           _loc8_ = getPlayerProperty(_loc23_);
                           SimpleTextLog.getIns().log2("低战超出总:",PropertyTotal[0]);
                           SimpleTextLog.getIns().log2("uvo.hpMax=" + _loc23_.hpMax,"p.hpmax=" + _loc38_.hpMax,_loc9_);
                           _loc23_.hpMax = checkCorr(_loc11_ / 12,_loc23_.charId,"hpMax",_loc23_.hpMax,_loc9_);
                           _loc23_.mpMax = checkCorr(_loc11_ / 12,_loc23_.charId,"mpMax",_loc23_.mpMax,_loc9_);
                           _loc23_.hit = checkCorr(_loc11_ / 12,_loc23_.charId,"hit",_loc23_.hit,_loc9_);
                           _loc23_.phyDef = checkCorr(_loc11_ / 12,_loc23_.charId,"phyDef",_loc23_.phyDef,_loc9_);
                           _loc23_.atk = checkCorr(_loc11_ / 12,_loc23_.charId,"atk",_loc23_.atk,_loc9_);
                           _loc23_.reHP = Math.round(checkCorr(_loc11_ / 12,_loc23_.charId,"reHP",_loc23_.reHP,_loc9_));
                           _loc23_.reMP = checkCorr(_loc11_ / 12,_loc23_.charId,"reMP",_loc23_.reMP,_loc9_);
                           _loc23_.dodge = checkCorr(_loc11_ / 12,_loc23_.charId,"dodge",_loc23_.dodge,_loc9_);
                           _loc23_.critical = checkCorr(_loc11_ / 12,_loc23_.charId,"critical",_loc23_.critical,_loc9_);
                           _loc23_.toughness = checkCorr(_loc11_ / 12,_loc23_.charId,"toughness",_loc23_.toughness,_loc9_);
                           _loc23_.lucky = checkCorr(_loc11_ / 12,_loc23_.charId,"lucky",_loc23_.lucky,_loc9_);
                           _loc23_.guardian = checkCorr(_loc11_ / 12,_loc23_.charId,"guardian",_loc23_.guardian,_loc9_);
                           _loc23_.fightPower *= _loc9_;
                           _loc23_.fightPowerCorrection = _loc23_.fightPower;
                           this.checkMax(_loc23_,_loc8_,_loc37_);
                           this.tracePvp(_loc23_,"后1");
                        }
                        _loc23_.hpMax *= CommonConfig.pkBaseHpMaxQualificationIndex + CommonConfig.pkLvHpMaxQualificationIndex * _loc18_.level;
                        _loc23_.mpMax *= CommonConfig.PVPmpMaxQualificationIndex;
                        _loc23_.hpMax = Math.round(_loc23_.hpMax);
                        _loc23_.mpMax = Math.round(_loc23_.mpMax);
                        _loc23_.hp = _loc23_.hpMax;
                        _loc23_.mp = _loc23_.mpMax;
                        this.tracePvp(_loc23_,"后2");
                        if(_loc38_.entityId != _loc18_.entityId)
                        {
                           _loc23_.level = _loc18_.level;
                        }
                        _loc33_++;
                     }
                     else if(bparam.isPvP2)
                     {
                        if(_loc38_)
                        {
                           _loc23_.isPvP = true;
                           if(_loc38_.isRobot)
                           {
                              _loc23_.isRobot = true;
                           }
                           else
                           {
                              this.setXpSkillLev(_loc23_,1);
                           }
                           if(_loc38_.isVideo)
                           {
                              if(!_loc16_)
                              {
                                 if(_loc31_ == 0)
                                 {
                                    _loc23_.isMe = true;
                                 }
                              }
                           }
                           _loc9_ = _loc11_ / _loc38_.fightPower * CommonConfig.PVPcorrection;
                           _loc4_ = true;
                           SimpleTextLog.getIns().log3("minPlayer.fightPower",_loc34_.fightPower,"maxfightPower",_loc11_,"CommonConfig.PVPcorrection",CommonConfig.PVPcorrection);
                           if(_loc38_.fightPower / _loc11_ > CommonConfig.PVPcorrection)
                           {
                              _loc4_ = false;
                           }
                           if(false && _loc4_)
                           {
                              this.PropertyTotal = this.getCorrMin(_loc11_ / 12,_loc23_,_loc9_);
                           }
                           else if(_loc4_)
                           {
                              this.PropertyTotal2 = this.getPropertyTotal2(_loc23_);
                              this.correction = this.getNewCorrection(this.PropertyTotal2,_loc23_,_loc11_,minfightPower);
                              this.PropertyTotal = this.getCorrMin(_loc11_ / 12,_loc23_,_loc9_);
                           }
                           _loc23_.fightPowerOld = _loc23_.fightPower;
                           _loc23_.isPvP2 = true;
                           _loc23_.fightPowerOld = _loc23_.fightPower;
                           _loc23_.oldProperty = {"hpMax":_loc23_.hpMax};
                           this.tracePvp(_loc23_,"前");
                           if(bparam.isPvP2 && _loc4_ && _loc38_.entityId != _loc18_.entityId)
                           {
                              this.minfightPower = _loc23_.fightPower;
                              _loc13_ = getPlayerProperty(_loc23_);
                              SimpleTextLog.getIns().log2("低战超出总:",PropertyTotal[0]);
                              _loc23_.hpMax = checkCorr(_loc11_ / 12,_loc23_.charId,"hpMax",_loc23_.hpMax,_loc9_);
                              _loc23_.mpMax = checkCorr(_loc11_ / 12,_loc23_.charId,"mpMax",_loc23_.mpMax,_loc9_);
                              _loc23_.hit = checkCorr(_loc11_ / 12,_loc23_.charId,"hit",_loc23_.hit,_loc9_);
                              _loc23_.phyDef = checkCorr(_loc11_ / 12,_loc23_.charId,"phyDef",_loc23_.phyDef,_loc9_);
                              _loc23_.atk = checkCorr(_loc11_ / 12,_loc23_.charId,"atk",_loc23_.atk,_loc9_);
                              _loc23_.reHP = Math.round(checkCorr(_loc11_ / 12,_loc23_.charId,"reHP",_loc23_.reHP,_loc9_));
                              _loc23_.reMP = Math.round(checkCorr(_loc11_ / 12,_loc23_.charId,"reMP",_loc23_.reMP,_loc9_));
                              _loc23_.dodge = checkCorr(_loc11_ / 12,_loc23_.charId,"dodge",_loc23_.dodge,_loc9_);
                              _loc23_.critical = checkCorr(_loc11_ / 12,_loc23_.charId,"critical",_loc23_.critical,_loc9_);
                              _loc23_.toughness = checkCorr(_loc11_ / 12,_loc23_.charId,"toughness",_loc23_.toughness,_loc9_);
                              _loc23_.lucky = checkCorr(_loc11_ / 12,_loc23_.charId,"lucky",_loc23_.lucky,_loc9_);
                              _loc23_.guardian = checkCorr(_loc11_ / 12,_loc23_.charId,"guardian",_loc23_.guardian,_loc9_);
                              _loc23_.fightPower *= _loc9_;
                              _loc23_.fightPowerCorrection = _loc23_.fightPower;
                              this.checkMax(_loc23_,_loc13_,_loc37_);
                              this.tracePvp(_loc23_,"后1");
                           }
                           _loc23_.hpMax *= CommonConfig.PVP2BaseHpMaxQualificationIndex + CommonConfig.PVP2LvHpMaxQualificationIndex * _loc18_.level;
                           _loc23_.mpMax *= CommonConfig.PVPmpMaxQualificationIndex;
                           _loc23_.hpMax = int(_loc23_.hpMax);
                           _loc23_.mpMax = int(_loc23_.mpMax);
                           _loc23_.hp = _loc23_.hpMax;
                           _loc23_.mp = _loc23_.mpMax;
                           _loc23_.reMP *= CommonConfig.PVPreMPHpQualificationIndex;
                           this.tracePvp(_loc23_,"后2");
                           if(_loc38_.entityId != _loc18_.entityId)
                           {
                              _loc23_.level = _loc18_.level;
                           }
                           this.setSkillLevel(_loc23_,_loc23_.level / 5);
                        }
                        if(_loc31_ + 1 >= _loc32_ / 2)
                        {
                           if(++_loc33_ > 2)
                           {
                              _loc33_ = 2;
                           }
                        }
                     }
                     else if(bparam.isLh)
                     {
                        _loc23_.isMe = true;
                     }
                     else if(bparam.isUnionWar)
                     {
                        _loc23_.isMe = true;
                     }
                     _loc31_++;
                  }
               }
               _loc15_ = 0;
               _loc31_ = 0;
               while(_loc31_ < GameFrame.battleModelManager.levelInfo.users.length)
               {
                  _loc23_ = GameFrame.battleModelManager.levelInfo.users[_loc31_] as UserVO;
                  if(_loc23_ && _loc23_.isMe)
                  {
                     _loc15_ = _loc23_.campId;
                  }
                  _loc31_++;
               }
               _loc31_ = 0;
               while(_loc31_ < GameFrame.battleModelManager.levelInfo.users.length)
               {
                  _loc23_ = GameFrame.battleModelManager.levelInfo.users[_loc31_] as UserVO;
                  if(_loc23_ && _loc23_.campId != _loc15_)
                  {
                     _loc23_.isEnemy = true;
                  }
                  _loc31_++;
               }
            }
            if(bparam.isUnionWar)
            {
               UnionWarManager.getIns().load(bparam);
               return;
            }
            if(bparam.isLh)
            {
               NewBattleHander.getIns().load(bparam);
               return;
            }
            LocalDailyFourUI.configure(this.bparam);
            gbprobe("EXEC_PRE_LOADASSET_wb" + (bparam.isWorldBoss ? 1 : 0));
            facade.sendNotification("CMD_LOAD_BATTLE_ASSET",bparam);
            gbprobe("EXEC_POST_LOADASSET");
         }
      }
      
      private function getPropertyTotal2(param1:UserVO) : Array
      {
         var _loc6_:String = null;
         var _loc3_:Number = Number(NaN);
         var _loc8_:int = 0;
         var _loc5_:Array = ["hpMax","mpMax","atk","phyDef","hit","dodge","critical","toughness","lucky","guardian","reHP","reMP"];
         var _loc7_:Array = [];
         var _loc4_:PvpPowerAttributeConfigVO = PvpPowerAttributeProxy.getConfigById(3,false);
         var _loc9_:int = 0;
         var _loc2_:Array = [0,0];
         _loc9_ = 0;
         while(_loc9_ < _loc5_.length)
         {
            _loc6_ = _loc5_[_loc9_];
            _loc3_ = Number(param1[_loc6_]);
            _loc7_[_loc9_] = _loc3_ * _loc4_[_loc6_];
            _loc9_++;
         }
         _loc7_ = _loc7_.sort(0x10 | 2);
         _loc8_ = 0;
         while(_loc8_ < _loc7_.length)
         {
            if(_loc8_ < 8)
            {
               _loc2_[0] += _loc7_[_loc8_];
            }
            else
            {
               _loc2_[1] += _loc7_[_loc8_];
            }
            _loc8_++;
         }
         return _loc2_;
      }
      
      private function getNewCorrection(param1:*, param2:UserVO, param3:Number, param4:Number) : Number
      {
         var _loc5_:Number = Number(NaN);
         var _loc12_:Number = Number(NaN);
         var _loc10_:Number = Number(NaN);
         var _loc8_:Number = Number(NaN);
         var _loc13_:Number = Number(NaN);
         var _loc11_:Number = Number(NaN);
         var _loc9_:Number = Number(NaN);
         var _loc14_:Number = Number(NaN);
         var _loc7_:Object = CommonConfig.PVPcorrectionConfigObject;
         SimpleTextLog.getIns().log("totals=",param1);
         var _loc6_:Number = param1[0] / param1[1];
         SimpleTextLog.getIns().log2("B=" + _loc6_);
         if(_loc6_ > _loc7_.C)
         {
            _loc5_ = Number(_loc7_.F || 14);
            _loc12_ = Number(_loc7_.V || 0.125);
            _loc10_ = _loc12_ * (_loc6_ - _loc7_.C) / _loc5_;
            _loc10_ = Math.min(_loc12_,_loc10_);
            _loc10_ = Math.max(0,_loc10_);
            _loc8_ = CommonConfig.PVPcorrection - _loc10_;
            this.PVPcorrection = _loc8_;
            _loc13_ = _loc8_ / CommonConfig.PVPcorrection;
            this.correctionRatioS = _loc13_;
            _loc11_ = Number(_loc7_.W || 0.15);
            _loc9_ = _loc11_ * (_loc6_ - _loc7_.C) / _loc5_;
            _loc9_ = Math.min(_loc11_,_loc9_);
            _loc9_ = Math.max(0,_loc9_);
            _loc14_ = (CommonConfig.PVPcorrection - _loc9_) / CommonConfig.PVPcorrection;
            this.correctionRatioP = _loc14_;
            this.correction = param3 / param4 * _loc8_;
            SimpleTextLog.getIns().log2("j=" + _loc10_,"N=" + _loc8_,"S=" + _loc13_,"k=" + _loc9_,"p=" + _loc14_,"minfightPower=" + param4,"this.correction=" + this.correction);
         }
         return this.correction;
      }
      
      private function getPlayerProperty(param1:UserVO) : Object
      {
         var _loc4_:int = 0;
         var _loc3_:Object = {};
         var _loc2_:Array = ["hpMax","mpMax","atk","phyDef","hit","dodge","critical","toughness","lucky","guardian","reHP","reMP"];
         _loc4_ = 0;
         while(_loc4_ < _loc2_.length)
         {
            _loc3_[_loc2_[_loc4_]] = param1[_loc2_[_loc4_]];
            _loc4_++;
         }
         return _loc3_;
      }
      
      private function checkMax(param1:UserVO, param2:Object, param3:Object) : void
      {
         var _loc8_:int = 0;
         var _loc7_:String = null;
         var _loc4_:Number = Number(NaN);
         var _loc5_:PvpPowerAttributeConfigVO = PvpPowerAttributeProxy.getConfigById(31,false);
         var _loc6_:Array = ["hpMax","mpMax","atk","phyDef","hit","dodge","critical","toughness","lucky","guardian","reHP","reMP"];
         _loc8_ = 0;
         while(_loc8_ < _loc6_.length)
         {
            _loc7_ = _loc6_[_loc8_];
            _loc4_ = _loc5_[_loc7_] * param3[_loc7_];
            _loc4_ = Math.max(_loc4_,param2[_loc7_]);
            if(param1[_loc7_] > _loc4_)
            {
               param1[_loc7_] = _loc4_;
            }
            _loc8_++;
         }
      }
      
      private function getCorrMin(param1:Number, param2:UserVO, param3:Number) : Array
      {
         var _loc13_:int = 0;
         var _loc11_:String = null;
         var _loc5_:Number = Number(NaN);
         var _loc14_:int = 0;
         var _loc12_:int = 0;
         var _loc8_:PvpPowerAttributeConfigVO = null;
         var _loc15_:Number = Number(NaN);
         var _loc6_:Number = Number(NaN);
         var _loc9_:Array = ["hpMax","mpMax","atk","phyDef","hit","dodge","critical","toughness","lucky","guardian","reHP","reMP"];
         var _loc4_:Array = [0,0];
         var _loc10_:PvpPowerAttributeConfigVO = PvpPowerAttributeProxy.getConfigById(1,false);
         var _loc7_:PvpPowerAttributeConfigVO = PvpPowerAttributeProxy.getConfigById(3,false);
         var _loc16_:int = param2.charId;
         _loc13_ = 0;
         while(_loc13_ < _loc9_.length)
         {
            _loc11_ = _loc9_[_loc13_];
            _loc5_ = Number(param2[_loc11_]);
            _loc14_ = 2;
            _loc12_ = UserModelManager.getRawCharId(_loc16_);
            _loc14_ = _loc12_ - 2000 + 10;
            _loc8_ = PvpPowerAttributeProxy.getConfigById(_loc14_,false);
            _loc15_ = 1;
            if(propertyS.indexOf(_loc11_) > -1)
            {
               _loc15_ = this.correctionRatioS;
            }
            else if(propertyP.indexOf(_loc11_) > -1)
            {
               _loc15_ = this.correctionRatioP;
            }
            SimpleTextLog.getIns().log2("属性:" + _loc11_,"A=" + param1,_loc10_[_loc11_],_loc8_[_loc11_],"ra=" + _loc15_,"old=" + _loc5_);
            _loc6_ = param1 / _loc10_[_loc11_] * _loc8_[_loc11_] * _loc15_;
            if(_loc5_ > _loc6_)
            {
               var _loc17_:int = 0;
               var _loc18_:Number = _loc4_[_loc17_] + (_loc5_ - _loc6_) * _loc7_[_loc11_];
               _loc4_[_loc17_] = _loc18_;
            }
            _loc13_++;
         }
         return _loc4_;
      }
      
      private function checkCorr(param1:Number, param2:int, param3:String, param4:Number, param5:Number) : Number
      {
         var _loc11_:PvpPowerAttributeConfigVO = PvpPowerAttributeProxy.getConfigById(1,false);
         var _loc7_:int = 2;
         var _loc12_:int = UserModelManager.getRawCharId(param2);
         _loc7_ = _loc12_ - 2000 + 10;
         var _loc10_:PvpPowerAttributeConfigVO = PvpPowerAttributeProxy.getConfigById(_loc7_,false);
         var _loc8_:Number = 1;
         if(propertyS.indexOf(param3) > -1)
         {
            _loc8_ = this.correctionRatioS;
         }
         else if(propertyP.indexOf(param3) > -1)
         {
            _loc8_ = this.correctionRatioP;
         }
         var _loc9_:Number = param1 / _loc11_[param3] * _loc10_[param3] * _loc8_;
         SimpleTextLog.getIns().log2(param5,param3 + "修正前=" + param4,"max=",_loc9_,"比例SP=" + _loc8_);
         if(param4 >= _loc9_)
         {
            return param4;
         }
         var _loc6_:Number = param4 * ((this.maxfightPower * this.PVPcorrection - this.PropertyTotal[0]) / (this.minfightPower - this.PropertyTotal[0]));
         SimpleTextLog.getIns().log2(_loc6_,"this.maxfightPower",this.maxfightPower,"this.minfightPower",this.minfightPower,"f=" + _loc6_);
         if(_loc6_ > _loc9_)
         {
            _loc6_ = _loc9_;
         }
         if(_loc6_ < param4)
         {
            _loc6_ = param4;
         }
         SimpleTextLog.getIns().log2(param3 + "修正后=" + _loc6_);
         return _loc6_;
      }
      
      private function tracePvp(param1:UserVO, param2:String) : void
      {
         var _loc4_:int = 0;
         var _loc3_:Array = ["fightPower","hpMax","mpMax","atk","phyDef","hit","dodge","critical","toughness","lucky","guardian","reHP","reMP","baoZhu"];
         SimpleTextLog.getIns().log2(param2 + "=======================>" + param1.name);
         _loc4_ = 0;
         while(_loc4_ < _loc3_.length)
         {
            SimpleTextLog.getIns().log2(_loc3_[_loc4_],param1[_loc3_[_loc4_]]);
            _loc4_++;
         }
         SimpleTextLog.getIns().log2("<=======================");
      }
      
      private function setSkillLevel(param1:UserVO, param2:int) : void
      {
         var _loc4_:int = 0;
         for each(var _loc3_:SkillConfigVO in param1.configVo.skills)
         {
            if(_loc3_)
            {
               if(!(_loc3_.actionName == "skillXp" || _loc3_.actionName == "skillXp1" || _loc3_.actionName == "skillXp2"))
               {
                  if(_loc3_.level < param2)
                  {
                     _loc3_.level = param2;
                     if(_loc3_.subs && _loc3_.subs.length > 0)
                     {
                        _loc4_ = 0;
                        while(_loc4_ < _loc3_.subs.length)
                        {
                           if(_loc3_.subs[_loc4_])
                           {
                              _loc3_.subs[_loc4_].level = _loc3_.level;
                           }
                           _loc4_++;
                        }
                     }
                  }
               }
            }
         }
      }
      
      private function setXpSkillLev(param1:UserVO, param2:int) : void
      {
         for each(var _loc3_:SkillConfigVO in param1.configVo.skills)
         {
            if(_loc3_)
            {
               if(_loc3_.actionName == "skillXp" || _loc3_.actionName == "skillXp1" || _loc3_.actionName == "skillXp2")
               {
                  _loc3_.level = param2;
               }
            }
         }
      }
      
      private function getP1(param1:UserVO) : UserVO
      {
         var _loc4_:UserVO = null;
         var _loc8_:Object = null;
         var _loc9_:int = 0;
         var _loc5_:String = null;
         var _loc3_:int = 0;
         var _loc2_:* = null;
         if(param1)
         {
            _loc8_ = DungeonRoleProxy.getJsonDataByRoleId(param1.charId);
            if(!_loc8_)
            {
               throw new NullError("DungeonRole 找不到=" + param1.charId);
            }
            _loc8_.charId = param1.charId;
            _loc8_.skill = {};
            _loc8_.keyboard = {};
            _loc9_ = 0;
            if(bparam.Config.bindUserKeyboard)
            {
               for each(var _loc7_:TakeSkillParam in param1.takeSkills)
               {
                  if(_loc7_.isSkill())
                  {
                     _loc8_.skill[_loc7_.skid] = _loc8_["skill1Lev"];
                     _loc8_.keyboard[_loc7_.acname] = _loc7_.skid;
                  }
               }
            }
            else
            {
               _loc9_ = 0;
               while(_loc9_ < ActionState.SKILL_NAMES.length)
               {
                  _loc5_ = ActionState.SKILL_NAMES[_loc9_];
                  if(_loc8_.hasOwnProperty(_loc5_))
                  {
                     _loc3_ = int(_loc8_[_loc5_]);
                     _loc8_.skill[_loc3_] = _loc8_[_loc5_ + "Lev"];
                     _loc8_.keyboard[_loc5_] = _loc3_;
                  }
                  _loc9_++;
               }
               _loc8_.keyboard[ActionState.SkillPassive] = _loc8_["passiveSkill"];
               _loc8_.keyboard["skillXp"] = _loc8_["skillXp"];
            }
            if(bparam.Config.canTakeItem)
            {
               for each(var _loc6_:TakeSkillParam in param1.takeSkills)
               {
                  if(_loc6_.isItem())
                  {
                     _loc8_.keyboard[_loc6_.acname] = _loc6_.itemId;
                  }
               }
               if(this.bparam.Config.autoTakeItemIds)
               {
                  _loc8_.keyboard["Item1"] = this.bparam.Config.autoTakeItemIds[0];
                  _loc8_.keyboard["Item2"] = this.bparam.Config.autoTakeItemIds[1];
               }
            }
            _loc4_ = UserModelManager.getIns().BuildUserVoByObject(_loc8_,param1.campId,param1.userId,param1.type,param1.ps,param1.name,true);
            _loc4_.isNotJoinBattle = param1.isNotJoinBattle;
            _loc4_.Id = param1.Id;
         }
         return _loc4_;
      }
      
      private function getCP1(param1:UserVO) : UserVO
      {
         var _loc4_:Object = null;
         var _loc2_:UserVO = null;
         if(param1)
         {
            _loc4_ = param1.cloneToObject();
            if(bparam.Config.canTakeItem)
            {
               for each(var _loc3_:TakeSkillParam in param1.takeSkills)
               {
                  if(_loc3_.isItem())
                  {
                     _loc4_.keyboard[_loc3_.acname] = _loc3_.itemId;
                  }
               }
               if(this.bparam.Config.autoTakeItemIds)
               {
                  _loc4_.keyboard["Item1"] = this.bparam.Config.autoTakeItemIds[0];
                  _loc4_.keyboard["Item2"] = this.bparam.Config.autoTakeItemIds[1];
               }
            }
            _loc2_ = UserModelManager.getIns().BuildUserVoByObject(_loc4_,param1.campId,param1.userId,param1.type,param1.ps,_loc4_.name,true);
            _loc2_.Id = param1.Id;
            _loc2_.equipments = param1.equipments;
            _loc2_.isNotJoinBattle = param1.isNotJoinBattle;
            _loc2_.CloneUvoAllProperty(param1);
            return _loc2_;
         }
         return null;
      }
      
      private function getTryP(param1:int, param2:UserVO) : UserVO
      {
         var _loc5_:UserVO = null;
         var _loc9_:Object = null;
         var _loc10_:int = 0;
         var _loc6_:String = null;
         var _loc4_:int = 0;
         var _loc3_:* = null;
         if(param2)
         {
            _loc9_ = DungeonTryPlayProxy.getJsonDataByRoleId(param1);
            if(!_loc9_)
            {
               throw new NullError("DungeonTryPlayProxy 找不到=" + param1);
            }
            _loc9_.charId = param1;
            _loc9_.skill = {};
            _loc9_.keyboard = {};
            _loc10_ = 0;
            if(bparam.Config.bindUserKeyboard)
            {
               for each(var _loc8_:TakeSkillParam in param2.takeSkills)
               {
                  if(_loc8_.isSkill())
                  {
                     _loc9_.skill[_loc8_.skid] = _loc9_["skill1Lev"];
                     _loc9_.keyboard[_loc8_.acname] = _loc8_.skid;
                  }
               }
            }
            else
            {
               _loc10_ = 0;
               while(_loc10_ < ActionState.SKILL_NAMES.length)
               {
                  _loc6_ = ActionState.SKILL_NAMES[_loc10_];
                  if(_loc9_.hasOwnProperty(_loc6_))
                  {
                     _loc4_ = int(_loc9_[_loc6_]);
                     _loc9_.skill[_loc4_] = _loc9_[_loc6_ + "Lev"];
                     _loc9_.keyboard[_loc6_] = _loc4_;
                  }
                  _loc10_++;
               }
               _loc9_.keyboard[ActionState.SkillPassive] = _loc9_["passiveSkill"];
               _loc9_.keyboard["skillXp"] = _loc9_["skillXp"];
            }
            if(bparam.Config.canTakeItem)
            {
               for each(var _loc7_:TakeSkillParam in param2.takeSkills)
               {
                  if(_loc7_.isItem())
                  {
                     _loc9_.keyboard[_loc7_.acname] = _loc7_.itemId;
                  }
               }
               if(this.bparam.Config.autoTakeItemIds)
               {
                  _loc9_.keyboard["Item1"] = this.bparam.Config.autoTakeItemIds[0];
                  _loc9_.keyboard["Item2"] = this.bparam.Config.autoTakeItemIds[1];
               }
            }
            _loc5_ = UserModelManager.getIns().BuildUserVoByObject(_loc9_,param2.campId,param2.userId,param2.type,param2.ps,param2.name,true);
            _loc5_.isNotJoinBattle = param2.isNotJoinBattle;
            _loc5_.Id = param2.Id;
         }
         return _loc5_;
      }
   }
}

