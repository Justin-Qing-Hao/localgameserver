package prefabs
{
   import com.wdcgame.engine.actions.man.ActionState;
   import com.wdcgame.engine.animation.MovieClipAdvance;
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.entitys.AttackRecViewControl;
   import com.wdcgame.engine.entitys.CharEntity;
   import com.wdcgame.engine.entitys.ViewRecControl;
   import com.wdcgame.engine.error.NullError;
   import com.wdcgame.engine.managers.ManCreateManager;
   import com.wdcgame.engine.managers.ManModelManager;
   import com.wdcgame.engine.managers.ManResourceManager;
   import com.wdcgame.engine.managers.ResourceManager;
   import com.wdcgame.engine.model.ManResourceVO;
   import com.wdcgame.engine.model.RoleConfigVO;
   import com.wdcgame.engine.model.SkillConfigVO;
   import com.wdcgame.engine.model.SkillParam;
   import com.wdcgame.engine.model.UserVOBase;
   import com.wdcgame.engine.model.buff.BuffManager;
   import com.wdcgame.engine.nape.utils.CBTypes;
   import com.wdcgame.engine.nape.utils.CollisionGroup;
   import com.wdcgame.engine.phys.HBRigidBody;
   import com.wdcgame.frame.ApplicationFacade;
   import com.wdcgame.prefabs.PrefabBasic;
   import com.wdcgame.tile.model.ObjectVO;
   import com.wdcgame.utils.SimpleTextLog;
   import com.wdcgame.utils.Vector2D;
   import com.wdcgame.utils.ZSort;
   import com.ywxgame.models.manager.MCardManager;
   import controllers.battle.union.HandUnionBossInfoCmd;
   import controllers.battle.union.HandWorldBossInfoCmd;
   import flash.display.MovieClip;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import flash.utils.getDefinitionByName;
   import models.GameData;
   import models.configs.CommonConfig;
   import models.constants.BattleConst;
   import models.managers.BattleModelManager;
   import models.managers.ModelManager;
   import models.managers.TowerModelManager;
   import models.managers.UserModelManager;
   import models.proxys.NewBattleHander;
   import models.vo.BattleLevelParam;
   import models.vo.DungeonTowerConfigVO;
   import models.vo.UserVO;
   import nape.phys.BodyType;
   import nape.phys.Material;
   import prefabs.scripts.HeiBaiWuCanEntity;
   import prefabs.scripts.Lev14_3aFireEntity;
   import prefabs.scripts.Lev14_3aTriggerEntity;
   import prefabs.scripts.ManEntity;
   import prefabs.scripts.MonsterEntity;
   import prefabs.scripts.YJDogEntity;
   import prefabs.scripts.roles.MoYuanEntity;
   import prefabs.scripts.roles.wjs.WJKuiLei;
   import prefabs.scripts.roles.wjs.WJzz;
   import prefabs.scripts.roles.yys.YyDogEntity;
   import viewers.container.BattleMapBase;
   import viewers.entitys.enemys.*;
   
   public class Monster1 extends PrefabBasic
   {
      
      E30809;
      E20003;
      E300101;
      E9003;
      E10001;
      E500101;
      E50715;
      E60617;
      E60817;
      E60718;
      E800301;
      E600503;
      E90701;
      E800701;
      E1111601;
      E904001;
      E100901;
      E101001;
      E100501;
      E500201;
      E500204;
      E500205;
      E110701;
      E800901;
      E801001;
      E130701;
      E8998;
      E905101;
      E905102;
      E140501;
      E901901;
      E901902;
      HeiBaiWuCanEntity;
      E140601;
      E141201;
      Lev14_3aTriggerEntity;
      Lev14_3aFireEntity;
      E140701;
      E801201;
      E801202;
      E170931301;
      E170932301;
      E150601;
      E906201;
      E950101;
      E950102;
      E960101;
      E960102;
      E170831301;
      E170832301;
      E1710101;
      E171031201;
      E160501;
      E171032201;
      E1131001;
      E1612701;
      E160701;
      E970101;
      E970102;
      E960501;
      E960511;
      E960521;
      E970111;
      E960611;
      E960601;
      E960613;
      E906302;
      E171111201;
      E171112201;
      E970121;
      E960701;
      E950111;
      E960801;
      E801501;
      E970131;
      E970132;
      E170901;
      E170501;
      E960901;
      E970141;
      E170705;
      E170701;
      E401101;
      E180501;
      E180601;
      E181401;
      E906501;
      E181801;
      E181901;
      E180701;
      E970151;
      E1700101;
      E961101;
      E961102;
      E190501;
      E190601;
      E970161;
      E191001;
      E190701;
      E401301;
      E8992;
      E950121;
      E961202;
      E961201;
      E961203;
      E1700201;
      E1700301;
      E1700401;
      E401402;
      E401403;
      E401404;
      E1700501;
      E701001;
      E1700601;
      E801701;
      E171421201;
      E171422201;
      E171431301;
      E171432301;
      E210501;
      E210601;
      E210801;
      E220301;
      E171521201;
      E171522201;
      E220701;
      E701101;
      E401501;
      E401511;
      E230501;
      E230601;
      E231001;
      E230701;
      E230701;
      E701201;
      E220501;
      E220601;
      E231401;
      E232002;
      E170332301;
      E231701;
      E232101;
      E171621201;
      E232105;
      E401601;
      E401611;
      E232601;
      E232701;
      E2104001;
      E1700801;
      E210701;
      E970171;
      E200901;
      E201101;
      E906801;
      E970181;
      E171622201;
      E970191;
      E171721201;
      E171722201;
      E232801;
      E970201;
      E233501;
      E233701;
      E233801;
      E233901;
      E171821201;
      E171822201;
      E234001;
      E970211;
      E171922201;
      E171921201;
      E234801;
      E401711;
      E401701;
      E1710121;
      
      private var uservo:UserVO;
      
      private var summonSkill:SkillParam;
      
      private var otherData:Object;
      
      private var enabledCheckPlatform:Boolean;
      
      public function Monster1(param1:ObjectVO, param2:UserVO, param3:SkillParam, param4:Object, param5:Boolean = true)
      {
         this.summonSkill = param3;
         this.otherData = param4;
         this.enabledCheckPlatform = param5;
         if(GameData.isDebug)
         {
            if(param1.properties.manId == 2340011)
            {
               param1.properties["aiId"] = 0;
            }
         }
         this.uservo = param2;
         super(param1);
      }
      
      override protected function start() : void
      {
         if(manConfig && manConfig.showAppear > 0)
         {
            showAppear(manConfig.showAppear);
            return;
         }
         super.start();
      }
      
      private function showAppear(param1:int) : void
      {
         var _loc2_:MovieClip = ResourceManager.getIns().getAppearMc("appear" + param1);
         GameFrame.scene.addChild(_loc2_);
         _loc2_.x = getPositon().x;
         _loc2_.y = getPositon().y;
         _loc2_.gotoAndStop(1);
         new MovieClipAdvance(_loc2_,false,onAppearComplete);
      }
      
      private function onAppearComplete(param1:MovieClipAdvance) : void
      {
         if(param1.mc)
         {
            param1.mc.parent.removeChild(param1.mc);
            ResourceManager.getIns().putAppearMc(param1.mc);
         }
         if(this.gameObject.deleted)
         {
            return;
         }
         super.start();
      }
      
      override protected function endInit() : void
      {
         var _loc2_:Boolean = false;
         var _loc1_:CharEntity = null;
         super.endInit();
         if(manConfig.id == 2051)
         {
            this.gameObject.visible = false;
         }
         if(this.objectVo && this.objectVo.properties && this.objectVo.properties.hasOwnProperty("hideNoScreen"))
         {
            _loc2_ = this.objectVo.properties.hideNoScreen != GameFrame.battleModelManager.levelInfo.nowScreen;
            SimpleTextLog.getIns().log2("Monster1.nowscreen=" + GameFrame.battleModelManager.levelInfo.nowScreen,"hideNoScreen=" + _loc2_);
            if(_loc2_)
            {
               gameObject.visible = false;
               gameObject.noSkin = true;
               _loc1_ = gameObject.getComponent(CharEntity) as CharEntity;
               if(_loc1_ && _loc1_.userVo)
               {
                  _loc1_.userVo.noSkin = true;
               }
            }
         }
      }
      
      override protected function inInit() : void
      {
         var _loc9_:Point;
         var _loc2_:ManResourceVO;
         var _loc26_:Class;
         var _loc7_:Array;
         var _loc31_:String;
         var _loc16_:ManEntity;
         var _loc21_:String;
         var _loc25_:SkillConfigVO;
         var _loc20_:String;
         var _loc23_:Boolean;
         var _loc3_:Boolean;
         var _loc4_:String;
         var _locWBhp_:Number;
         var _locWBmax_:Number;
         var _locWBratio_:Number;
         var _loc15_:Boolean;
         var _loc32_:int = 0;
         var _loc19_:* = undefined;
         var _loc29_:HBRigidBody = null;
         var _loc8_:ManResourceVO = null;
         var _loc17_:Array = null;
         _loc8_ = null;
         var _loc24_:String = null;
         var _loc10_:Material = null;
         _loc10_ = null;
         var _loc12_:UserVO = null;
         _loc12_ = null;
         var _loc14_:int = 0;
         var _loc18_:DungeonTowerConfigVO = null;
         var _loc11_:GameObject = null;
         _loc12_ = null;
         var _loc5_:BattleLevelParam = null;
         var _loc27_:int = 0;
         var _loc22_:int = 0;
         var _loc1_:Number = Number(NaN);
         var _loc6_:Vector2D = null;
         _loc6_ = null;
         var _loc13_:SkillConfigVO = null;
         var _loc28_:Array = null;
         var _loc30_:int = 0;
         super.inInit();
         if(manConfig.moveType == 0)
         {
            manConfig.moveType = 1;
         }
         if(!BattleModelManager.getIns().levelInfo || !BattleModelManager.getIns().levelInfo.Config.screenStart)
         {
            return;
         }
         if(BattleModelManager.getIns().levelInfo.Config.islh())
         {
            _loc32_ = manConfig.id;
            NewBattleHander.getIns().initMonster(manConfig);
            manConfig.id = _loc32_;
            if(manConfig.boss == 1)
            {
               objectVo.properties.isLhBoss = true;
            }
         }
         gameObject.screenRangeConfigVo = BattleModelManager.getIns().levelInfo.Config.screenStart[BattleModelManager.getIns().levelInfo.nowScreen - 1];
         if(this.uservo && this.uservo.nowScreen > 0)
         {
            gameObject.screenRangeConfigVo = BattleModelManager.getIns().levelInfo.Config.screenStart[this.uservo.nowScreen - 1];
         }
         gameObject.tag = "monster";
         rigidBody.allowRotation = false;
         this.rigidBody.material = Material.ice();
         if(manConfig.bodySize <= 0)
         {
            manConfig.bodySize = 20;
         }
         if(manConfig.bodyRec == null)
         {
            manConfig.bodyRec = new Rectangle(-20,-60,40,60);
         }
         this.rigidBody.addCbTypes(CBTypes.manCbType);
         _loc9_ = new Point(0,-manConfig.bodySize);
         if(manConfig.bodyOffset)
         {
            _loc9_ = manConfig.bodyOffset;
         }
         rigidBody.addCircleCollider(manConfig.bodySize,_loc9_.x,_loc9_.y);
         rigidBody.addCollisionMask(256);
         rigidBody.addCollisionMask(65536);
         rigidBody.addCollisionMask(CollisionGroup.CEILING);
         if(manConfig.id == 2032 || manConfig.id == 1700202)
         {
            rigidBody.body.isBullet = true;
            rigidBody.addCollisionMask(16384);
         }
         if(manConfig.id == 2032 || manConfig.id == 2042 || manConfig.id == 2043 || manConfig.id == 2052 || manConfig.id == 2053 || manConfig.id == 1700202 || manConfig.id == 1700213 || manConfig.id == 1700212)
         {
            rigidBody.addCollisionMask(CollisionGroup.groundNoMonster);
         }
         if(manConfig.moveType != 2)
         {
            rigidBody.addCollisionMask(512);
         }
         rigidBody.addCollisionMask(1024);
         rigidBody.addCollisionMask(8192);
         if(manConfig.collisionGround == false)
         {
            rigidBody.removeCollisionMask(256);
         }
         if(manConfig.collisionWall == false || manConfig.id == 2042 || manConfig.id == 2043 || manConfig.id == 2052 || manConfig.id == 2053)
         {
            rigidBody.removeCollisionMask(1024);
            if(manConfig.id == 2042 || manConfig.id == 2043 || manConfig.id == 2043 || manConfig.id == 2052 || manConfig.id == 2033 || manConfig.id == 2053)
            {
               rigidBody.removeCollisionMask(8192);
            }
         }
         if(manConfig.collisonItemWall)
         {
            rigidBody.addCollisionMask(CollisionGroup.ITEM_WALL);
         }
         manConfig.fixedDirection = this.objectVo.properties["fixedDirection"];
         _loc29_ = new HBRigidBody("kc",this.gameObject.Position,this.gameObject,manres,manConfig.bodyRec);
         _loc29_.addBoxCollider(0,0,1,1);
         _loc29_.allowRotation = false;
         if(this.gameObject.campId == 2)
         {
            _loc29_.collisionGroup = 1048576;
            _loc29_.addCollisionMask(CollisionGroup.SKILL_ROLE);
            _loc29_.addCollisionMask(CollisionGroup.SKILL_3);
            _loc29_.addCollisionMask(CollisionGroup.SKILL_4);
            _loc29_.setSensor(true,1048576,_loc29_.collisionMask);
         }
         else if(this.gameObject.campId == 1)
         {
            _loc29_.collisionGroup = 2;
            _loc29_.addCollisionMask(CollisionGroup.SKILL_MONSTER);
            _loc29_.addCollisionMask(4194304);
            _loc29_.addCollisionMask(CollisionGroup.SKILL_4);
            _loc29_.setSensor(true,_loc29_.collisionGroup,_loc29_.collisionMask);
         }
         else if(this.gameObject.campId == 3)
         {
            _loc29_.collisionGroup = 16777216;
            _loc29_.addCollisionMask(CollisionGroup.SKILL_ROLE);
            _loc29_.addCollisionMask(CollisionGroup.SKILL_MONSTER);
            _loc29_.addCollisionMask(CollisionGroup.SKILL_4);
            if(manConfig.id == 2200013)
            {
               _loc29_.removeCollisionMask(CollisionGroup.SKILL_ROLE);
               _loc29_.removeCollisionMask(CollisionGroup.SKILL_MONSTER);
               _loc29_.removeCollisionMask(CollisionGroup.SKILL_4);
               _loc29_.addCollisionMask(0);
            }
            _loc29_.setSensor(true,_loc29_.collisionGroup,_loc29_.collisionMask);
         }
         else if(this.gameObject.campId == 4)
         {
            _loc29_.collisionGroup = 4;
            _loc29_.addCollisionMask(CollisionGroup.SKILL_ROLE);
            _loc29_.addCollisionMask(CollisionGroup.SKILL_MONSTER);
            _loc29_.addCollisionMask(CollisionGroup.SKILL_3);
            _loc29_.setSensor(true,_loc29_.collisionGroup,_loc29_.collisionMask);
         }
         this.gameObject.addComponent(_loc29_);
         if(_loc19_)
         {
         }
         _loc2_ = manres;
         if(_resvo.resourceType == 31)
         {
            _loc8_ = ManResourceManager.getIns().getResourceByURL(ModelManager.getManResVO(manConfig.id).getManBattleURL());
            if(!_loc8_)
            {
               _loc17_ = ModelManager.getManResVO(manConfig.id).getManBattle12URLs();
               if(_loc17_ && _loc17_.length > 0)
               {
                  _loc8_ = ManResourceManager.getIns().getResourceByURL(_loc17_[0]);
               }
            }
            _loc2_ = _loc8_;
         }
         else if(_resvo.resourceType == 12 || _resvo.resourceType == 120)
         {
            _loc2_ = manres;
            if(_resvo.id == 4044 || _resvo.id == 4209 || _resvo.id == 4543 || _resvo.id == 3777 || _resvo.id == 4961)
            {
               _loc8_ = ManResourceManager.getIns().getResourceByURL(ModelManager.getManResVO(manConfig.id).getManBattleURL());
               if(_loc8_)
               {
                  _loc2_ = _loc8_;
               }
            }
         }
         _loc26_ = MonsterEntity;
         if(manConfig.classType > 0)
         {
            E20806;
            E9003;
            E90901;
            E1700701;
            _loc24_ = "viewers.entitys.enemys.E" + manConfig.classType;
            _loc26_ = getDefinitionByName(_loc24_) as Class;
         }
         _loc7_ = [2031,2032,2042,2043,2052,2053,2054,2061];
         if(manConfig.id == 2034 || manConfig.id == 1700413 || manConfig.id == 1700415)
         {
            _loc26_ = YJDogEntity;
            uservo.configVo.superMan = true;
            uservo.configVo.addBuff = false;
            uservo.isHide = true;
            manConfig = uservo.configVo as RoleConfigVO;
            manConfig.walkSpeed = 1;
            _loc10_ = new Material(0,0,0,1,0);
            this.rigidBody.material = _loc10_;
            this.rigidBody.collisionGroup = 128;
            this.rigidBody.sensorGroup = this.rigidBody.collisionGroup;
            _loc29_.collisionGroup = 128;
            _loc29_.collisionMask = 0;
            _loc29_.setSensor(true,_loc29_.collisionGroup,_loc29_.collisionMask);
         }
         else if(manConfig.id == 2061 || manConfig.id == 1700602 || manConfig.id == 1700605)
         {
            _loc26_ = WJKuiLei;
            manConfig.showHP = true;
         }
         else if(manConfig.id == 2062 || manConfig.id == 1700603)
         {
            _loc26_ = WJzz;
            manConfig.showHP = true;
         }
         else if(manConfig.id == 2051 || manConfig.id == 1700103 || manConfig.id == 1700106)
         {
            _loc26_ = MoYuanEntity;
            uservo.configVo.superMan = true;
            uservo.configVo.addBuff = false;
            uservo.configVo.isHatredZero = true;
            uservo.isHide = true;
            manConfig = uservo.configVo as RoleConfigVO;
            this.rigidBody.collisionGroup = 128;
            this.rigidBody.collisionMask = 0;
            this.rigidBody.type = BodyType.STATIC;
            this.rigidBody.setSensor(true,128,0);
            _loc29_.collisionGroup = 128;
            _loc29_.collisionMask = 0;
            _loc29_.setSensor(true,_loc29_.collisionGroup,_loc29_.collisionMask);
         }
         else if(manConfig.id == 2035 || manConfig.id == 2036 || manConfig.id == 2037 || manConfig.id == 1700803 || manConfig.id == 1700804 || manConfig.id == 1700805 || manConfig.id == 1700813 || manConfig.id == 1700814 || manConfig.id == 1700815)
         {
            _loc26_ = YyDogEntity;
            uservo.configVo.superMan = true;
            uservo.configVo.addBuff = false;
            uservo.isHide = true;
            manConfig = uservo.configVo as RoleConfigVO;
            manConfig.walkSpeed = 1;
            _loc10_ = new Material(0,0,0,1,0);
            this.rigidBody.material = _loc10_;
            this.rigidBody.collisionGroup = 128;
            this.rigidBody.sensorGroup = this.rigidBody.collisionGroup;
            if(manConfig.id == 2037)
            {
               this.rigidBody.removeCollisionMask(8192);
            }
            _loc29_.collisionGroup = 128;
            _loc29_.collisionMask = 0;
            _loc29_.setSensor(true,_loc29_.collisionGroup,_loc29_.collisionMask);
         }
         if(manConfig && _loc7_.indexOf(manConfig.id) > -1)
         {
            manConfig.closeCheckPlatform = true;
         }
         if(manConfig && manConfig.closeCheckPlatform)
         {
            this.enabledCheckPlatform = false;
         }
         if(this.objectVo && this.objectVo.properties && objectVo.properties.hasOwnProperty("monster"))
         {
            for(_loc31_ in objectVo.properties.monster)
            {
               try
               {
                  manConfig[_loc31_] = this.objectVo.properties.monster[_loc31_];
               }
               catch(error:Error)
               {
                  error;
               }
            }
         }
         _loc16_ = new _loc26_(true,manConfig,_loc2_,true,this.enabledCheckPlatform,this.gameObject.campId);
         if(manConfig.id == 2034 || manConfig.id == 2051 || manConfig.id == 1700413 || manConfig.id == 1700415)
         {
            _loc16_.userVo = this.uservo;
         }
         else if(manConfig.id == 2035 || manConfig.id == 2036 || manConfig.id == 2037 || manConfig.id == 1700803 || manConfig.id == 1700804 || manConfig.id == 1700805 || manConfig.id == 1700813 || manConfig.id == 1700814 || manConfig.id == 1700815)
         {
            if(this.uservo)
            {
               _loc16_.userVo = this.uservo;
            }
            else
            {
               _loc16_.userVo = UserVO.buildFormConfigVo(manConfig);
            }
         }
         else
         {
            _loc16_.userVo = UserVO.buildFormConfigVo(manConfig);
         }
         if(this.uservo && this.uservo.otherData)
         {
            for(_loc21_ in this.uservo.otherData)
            {
               _loc16_.userVo[_loc21_] = this.uservo.otherData[_loc21_];
            }
         }
         if(manConfig.aoyiSkill > 0)
         {
            _loc16_.userVo.xpMax = CommonConfig.xpMax;
         }
         if(summonSkill)
         {
            if(summonSkill.summonSkillLevel > 0)
            {
               for each(_loc25_ in _loc16_.userVo.configVo.skills)
               {
                  _loc25_.level = summonSkill.summonSkillLevel;
               }
            }
            if(GameFrame.battleModelManager.levelInfo && (GameFrame.battleModelManager.levelInfo.Config.isPvP2() || GameFrame.battleModelManager.levelInfo.Config.isQc2()))
            {
               if(_loc7_.indexOf(manConfig.id) > -1)
               {
                  _loc12_ = this.summonSkill.pUserVo;
                  if(_loc12_)
                  {
                     if(_loc12_.isMe)
                     {
                        _loc16_.ShowSummon(true);
                     }
                     else if(_loc12_.isEnemy == false)
                     {
                        _loc16_.ShowSummon(false);
                     }
                  }
               }
            }
         }
         if(this.manConfig.inheritRole)
         {
            _loc12_ = this.summonSkill.pUserVo;
            if(_loc12_)
            {
               _loc14_ = MCardManager.getIns().getBossLevel(_loc12_.charId);
               if(_loc14_ == 0)
               {
                  _loc14_ = _loc12_.level;
               }
               _loc16_.userVo.level = _loc14_;
               _loc12_ = _loc12_.playerUserVo;
               if(!_loc12_)
               {
                  UserVO(_loc16_.userVo).CloneUvoAllProperty(this.summonSkill.pUserVo);
               }
            }
            if(_loc12_)
            {
               UserVO(_loc16_.userVo).CloneUvoAllPropertyByTrans(_loc12_);
               _loc16_.userVo.level = _loc12_.level;
            }
         }
         if(this.objectVo && this.objectVo.properties)
         {
            _loc16_.screen = this.objectVo.properties.screen;
            _loc16_.userVo.screen = _loc16_.screen;
            if(_loc16_.screen > 0)
            {
               gameObject.screenRangeConfigVo = BattleModelManager.getIns().levelInfo.Config.screenStart[_loc16_.screen - 1];
            }
         }
         if(this.manConfig.fightPower > 0 && BattleModelManager.getIns().levelInfo && BattleModelManager.getIns().levelInfo.Config.fightPowerRevised)
         {
            _loc18_ = TowerModelManager.getIns().currDungeonTowerConfig;
            TowerModelManager.curr(_loc16_.userVo as UserVO,_loc18_ ? _loc18_.dungeonCorrection : 1,TowerModelManager.getIns().getCurrCorrection(),TowerModelManager.getIns().getCurrMonsterLevel());
         }
         if(GameFrame.battleModelManager.levelInfo)
         {
            if(GameFrame.battleModelManager.levelInfo.Config.countdownMode == 1)
            {
               _loc11_ = GameFrame.battleModelManager.getEntityByUservoUId(GameFrame.battleModelManager.levelInfo.users[0].userId);
               if(_loc11_ && _loc11_.campId != this.gameObject.campId)
               {
                  GameFrame.battleModelManager.addHatredEntity(gameObject,_loc11_,10000);
               }
            }
            else if(GameFrame.battleModelManager.levelInfo.Config.countdownMode == 2)
            {
               _loc11_ = GameFrame.battleModelManager.getEntityByUservoUId(GameFrame.battleModelManager.levelInfo.users[0].userId);
               if(_loc11_ && _loc11_.campId != this.gameObject.campId)
               {
                  GameFrame.battleModelManager.addHatredEntity(gameObject,_loc11_,100);
               }
            }
         }
         if(_loc16_.userVo.level < 1)
         {
            _loc16_.userVo.level = 1;
         }
         _loc16_.userVo.type = "monster";
         _loc16_.userVo.campId = this.gameObject.campId;
         if(this.summonSkill && this.summonSkill.pUserVo)
         {
            if(this.summonSkill.pUserVo.isPvP || this.summonSkill.pUserVo.isPvP2 || this.summonSkill.pUserVo.isQc)
            {
               this.summonSkill.summonSurvivalTime = this.summonSkill.pvpSummonSurvivalTime || this.summonSkill.summonSurvivalTime;
            }
         }
         _loc16_.setSummon(summonSkill);
         _loc16_.setOther(this.otherData);
         _loc16_.userVo.isUnionBoss = objectVo.properties.isUnionBoss;
         _loc16_.userVo.isWorldBoss = objectVo.properties.isWorldBoss;
         _loc16_.userVo.isLhBoss = objectVo.properties.isLhBoss;
         _loc16_.userVo.isUnionWarBoss = objectVo.properties.isUnionWarBoss;
         _loc16_.userVo.Id = UserVOBase.getEID();
         if(_loc16_.userVo.isLhBoss)
         {
            NewBattleHander.getIns().setBoss(_loc16_.userVo);
         }
         if(summonSkill && summonSkill.summonInheritProperty_hp)
         {
            _loc16_.userVo.SetHp(summonSkill.summonInheritProperty_obj["hp"]);
         }
         if(summonSkill && summonSkill.summonInheritProperty && summonSkill.summonInheritProperty_obj)
         {
            for(_loc20_ in summonSkill.summonInheritProperty_obj)
            {
               if(isNaN(summonSkill.summonInheritProperty_obj[_loc20_]))
               {
                  summonSkill.summonInheritProperty_obj[_loc20_] = 0;
               }
               _loc16_.userVo[_loc20_] = summonSkill.summonInheritProperty_obj[_loc20_];
            }
         }
         if(summonSkill && summonSkill.summonInheritPlayerLv)
         {
            _loc12_ = this.summonSkill.pUserVo;
            if(_loc12_)
            {
               _loc16_.userVo.level = _loc12_.level;
            }
         }
         if(!_loc16_.userVo.isUnionBoss)
         {
            if(!_loc16_.userVo.isWorldBoss)
            {
               if(_loc16_.userVo.campId == 2)
               {
                  _loc5_ = GameFrame.battleModelManager.levelInfo as BattleLevelParam;
                  if(_loc5_.isMultiplayer == false)
                  {
                     if(_loc5_.Config.isSingleThree())
                     {
                        _loc16_.userVo.hpMax *= 0.6908;
                        _loc16_.userVo.hp = _loc16_.userVo.hpMax;
                        _loc16_.userVo.atk *= 0.8531;
                        _loc16_.userVo.reHP *= 0.75;
                        _loc16_.userVo.critical *= 0.6667;
                        _loc16_.userVo.toughness *= 0.6667;
                        _loc16_.userVo.lucky *= 0.6667;
                        _loc16_.userVo.guardian *= 0.6667;
                        _loc16_.userVo.hit *= 0.6667;
                        _loc16_.userVo.dodge *= 0.6667;
                        SimpleTextLog.getIns().log2(manConfig.name + ".allhit=" + _loc16_.userVo.allhit + "\n",manConfig.name + ".allatk=" + _loc16_.userVo.allatk + "\n",manConfig.name + ".allcritical=" + _loc16_.userVo.allcritical + "\n",manConfig.name + ".alldodge=" + _loc16_.userVo.alldodge + "\n",manConfig.name + ".allguardian=" + _loc16_.userVo.allguardian + "\n",manConfig.name + ".allhpMax=" + _loc16_.userVo.allhpMax + "\n",manConfig.name + ".alllucky=" + _loc16_.userVo.alllucky + "\n",manConfig.name + ".alltoughness=" + _loc16_.userVo.alltoughness + "\n",manConfig.name + ".allhit=" + _loc16_.userVo.allhit + "\n",manConfig.name + ".allreHP=" + _loc16_.userVo.allreHP + "\n",manConfig.name + ".allreMP=" + _loc16_.userVo.allreMP + "\n");
                     }
                     if(_loc5_.Pmode == 2)
                     {
                        _loc27_ = 0;
                        _loc22_ = 0;
                        while(_loc22_ < _loc5_.users.length)
                        {
                           if(_loc5_.users[_loc22_] && _loc5_.users[_loc22_].isNotJoinBattle == false)
                           {
                              _loc27_++;
                           }
                           _loc22_++;
                        }
                        SimpleTextLog.getIns().log2(_loc16_.userVo.configVo.name + ".hpMax 原来=" + _loc16_.userVo.hpMax);
                        if(_loc27_ == 2)
                        {
                           _loc1_ = CommonConfig.p2HpMaxRatio;
                           if(objectVo.properties.hasOwnProperty("p2HpMaxRatio"))
                           {
                              _loc1_ = Number(objectVo.properties.p2HpMaxRatio);
                           }
                           _loc16_.userVo.hpMax *= _loc1_;
                           _loc16_.userVo.hp = _loc16_.userVo.hpMax;
                           SimpleTextLog.getIns().log2(_loc16_.userVo.configVo.name + ".hpMax 双人=" + _loc16_.userVo.hpMax);
                        }
                     }
                  }
               }
            }
         }
         if(manConfig.id == 2061 || manConfig.id == 1700602 || manConfig.id == 1700605 || manConfig.id == 2062 || manConfig.id == 1700603)
         {
            _loc16_.userVo.noAddEnvBuff = true;
         }
         if(manConfig.moveType == 1)
         {
            _loc16_.walkDir.y = 0;
         }
         else if(manConfig.moveType == 2)
         {
            rigidBody.gravMass = 0;
         }
         this.gameObject.moveType = manConfig.moveType;
         gameObject.addComponent(_loc16_);
         _loc23_ = true;
         if(_loc16_.manConfig.id == 181401)
         {
            _loc23_ = false;
         }
         else if(_loc16_.manConfig.id == 1700101 || _loc16_.manConfig.id == 1700104)
         {
            _loc6_ = this.gameObject.Position.clone();
            this.createMoYuan(_loc16_.userVo as UserVO,_loc6_.x,_loc6_.y,_loc16_.GetDirection().x,this.gameObject);
         }
         else if(_loc16_.manConfig.id == 1700411 || _loc16_.manConfig.id == 1700412)
         {
            _loc6_ = this.gameObject.Position.clone();
            this.createDog(_loc16_.userVo as UserVO,_loc6_.x,_loc6_.y,_loc16_.GetDirection().x,this.gameObject,2);
         }
         _loc3_ = false;
         if(_loc16_.manConfig.id == 1700101 || _loc16_.manConfig.id == 1700103 || _loc16_.manConfig.id == 1700104 || _loc16_.manConfig.id == 1700106 || _loc16_.manConfig.id == 1700111 || _loc16_.manConfig.id == 1700113 || _loc16_.manConfig.id == 1700201 || _loc16_.manConfig.id == 1700204 || _loc16_.manConfig.id == 1700211 || _loc16_.manConfig.id == 1700214 || _loc16_.manConfig.id == 1700301 || _loc16_.manConfig.id == 1700302 || _loc16_.manConfig.id == 1700311 || _loc16_.manConfig.id == 1700312 || _loc16_.manConfig.id == 1700401 || _loc16_.manConfig.id == 1700402 || _loc16_.manConfig.id == 1700411 || _loc16_.manConfig.id == 1700412 || _loc16_.manConfig.id == 1700501 || _loc16_.manConfig.id == 1700502 || _loc16_.manConfig.id == 1700503 || _loc16_.manConfig.id == 1700504 || _loc16_.manConfig.id == 1700601 || _loc16_.manConfig.id == 1700604 || _loc16_.manConfig.id == 1700611 || _loc16_.manConfig.id == 1700612 || _loc16_.manConfig.id == 1700701 || _loc16_.manConfig.id == 1700702 || _loc16_.manConfig.id == 1700711 || _loc16_
         .manConfig.id == 1700712 || _loc16_.manConfig.id == 1700801 || _loc16_.manConfig.id == 1700802 || _loc16_.manConfig.id == 1700811 || _loc16_.manConfig.id == 1700812)
         {
            _loc16_.userVo.isRobot = true;
         }
         if(_loc16_.manConfig.id == 1700401 || _loc16_.manConfig.id == 1700402 || _loc16_.manConfig.id == 1700411 || _loc16_.manConfig.id == 1700412 || _loc16_.manConfig.id == 1700501 || _loc16_.manConfig.id == 1700502 || _loc16_.manConfig.id == 1700503 || _loc16_.manConfig.id == 1700504 || _loc16_.manConfig.id == 1700601 || _loc16_.manConfig.id == 1700604 || _loc16_.manConfig.id == 1700611 || _loc16_.manConfig.id == 1700612 || _loc16_.manConfig.id == 1700701 || _loc16_.manConfig.id == 1700702 || _loc16_.manConfig.id == 1700711 || _loc16_.manConfig.id == 1700712 || _loc16_.manConfig.id == 1700801 || _loc16_.manConfig.id == 1700802 || _loc16_.manConfig.id == 1700811 || _loc16_.manConfig.id == 1700812)
         {
            for each(_loc25_ in _loc16_.userVo.configVo.skills)
            {
               if(_loc25_.actionName && _loc25_.actionName.indexOf(ActionState.SkillPassive) > -1)
               {
                  UserVO(_loc16_.userVo).setTakeSkill(_loc25_.id,-1,ActionState.SkillPassive);
               }
            }
            gameObject.tags.push("playerFalse");
         }
         if(_loc23_ && manConfig.viewRangePatorl.width != 0)
         {
            gameObject.addComponent(new ViewRecControl(manConfig.viewRangePatorl,BattleMapBase.ShowViewRectangle));
         }
         if(_loc23_ && manConfig.viewRangeAtt && manConfig.viewRangeAtt.width != 0)
         {
            gameObject.addComponent(new AttackRecViewControl("attack1",manConfig.viewRangeAtt,BattleMapBase.ShowViewRectangle));
         }
         for(_loc4_ in manConfig.skills)
         {
            if(!(_loc4_ == "appear" || _loc4_ == "protect"))
            {
               _loc13_ = manConfig.skills[_loc4_];
               if(!_loc13_.atkRange)
               {
                  throw new NullError("sk.atkRange=null" + _loc13_.name + _loc13_.id + _loc16_.userVo.configVo.name);
               }
               if(_loc23_)
               {
                  gameObject.addComponent(new AttackRecViewControl(_loc4_,_loc13_.atkRange,BattleMapBase.ShowViewRectangle));
               }
            }
         }
         GameFrame.battleModelManager.levelInfo.addMonsterUvo(_loc16_.userVo);
         GameFrame.battleModelManager.addEntity(gameObject,this.gameObject.campId);
         if(_loc16_.userVo.isUnionBoss)
         {
            _loc16_.userVo.level = manConfig.level;
            SimpleTextLog.getIns().log("manConfig.name=" + manConfig.name,"c.userVo.level=" + _loc16_.userVo.level);
            if(HandUnionBossInfoCmd.BattleResponse.Boss)
            {
               _loc16_.userVo.SetHp(HandUnionBossInfoCmd.BattleResponse.Boss.hp);
               _loc16_.userVo.hpMax = manConfig.hpMax;
            }
         }
         else if(_loc16_.userVo.isWorldBoss)
         {
            if(HandWorldBossInfoCmd.BattleResponse.Boss)
            {
               _locWBhp_ = Number(HandWorldBossInfoCmd.BattleResponse.Boss.hp);
               _locWBmax_ = Math.max(1,Number(HandWorldBossInfoCmd.BattleResponse.Boss.hpMax));
               _locWBratio_ = Math.max(0,Math.min(1,_locWBhp_ / _locWBmax_));
               _loc16_.userVo.hpMax = manConfig.hpMax;
               _loc16_.userVo.SetHp(_locWBratio_ * manConfig.hpMax);
               _loc16_.userVo.level = UserModelManager.getIns().playerUserVo1.level;
            }
         }
         ApplicationFacade.getInstance().sendNotification(BattleConst.NF_ADD_MONSTER,_loc16_.userVo);
         if(_loc16_.userVo.isUnionBoss)
         {
            HandUnionBossInfoCmd.bossChar = _loc16_;
         }
         if(_loc16_.userVo.isWorldBoss)
         {
            HandWorldBossInfoCmd.bossChar = _loc16_;
         }
         if(_loc16_.userVo.isUnionBoss)
         {
            _loc28_ = GameFrame.battleModelManager.levelInfo.bossBuffIds;
            if(_loc28_)
            {
               _loc30_ = 0;
               while(_loc30_ < _loc28_.length)
               {
                  BuffManager.getIns().createBuffs(_loc28_[_loc30_],_loc16_,_loc16_);
                  _loc30_++;
               }
            }
         }
         _loc15_ = GameFrame.battleModelManager.levelInfo.hasAssa();
         if(manConfig.showAssa && _loc15_)
         {
            _loc16_.ShowAssa();
         }
         UserVO(_loc16_.userVo).traceProperty();
      }
      
      protected function createMoYuan(param1:UserVO, param2:Number, param3:Number, param4:int, param5:GameObject) : void
      {
         var _loc8_:int = 1700103;
         if(param1.configVo.id == 1700104)
         {
            _loc8_ = 1700106;
         }
         var _loc10_:UserVO = UserVO.buildFormConfigVo(ManModelManager.getIns().getManById(_loc8_,true));
         _loc10_.parent = param1;
         _loc10_.CloneUvoAllProperty(param1);
         _loc10_.configVo.isHatredZero = true;
         _loc10_.parent = param1;
         _loc10_.canAddHp = false;
         var _loc9_:GameObject = ManCreateManager.getIns().Create(_loc10_,param2,param3,param4,_loc8_,param1.campId == 1 ? 2 : 1048576,param1.campId,"monster",12,Monster1,false,"moyuan" + (_loc8_ + 1),param5.zSort - 2);
         _loc9_.addTags("man");
         _loc10_.addXpUservo = param1;
         _loc10_.addXiXueUservo = param1;
         _loc9_.parentGameObject = param5;
         param5.childrensGameObject.push(_loc9_);
         _loc9_.visible = false;
         for each(var _loc7_:SkillConfigVO in _loc10_.configVo.skills)
         {
            for each(var _loc6_:SkillConfigVO in param1.configVo.skills)
            {
               if(_loc6_.actionName == "skill10" && ActionState.isSkillKey(_loc7_.actionName))
               {
                  _loc7_.setLevel(_loc6_.level);
               }
            }
            SimpleTextLog.getIns().log2("跟随魔猿技能" + _loc7_.name,_loc7_.level);
            if(_loc7_.level == 0)
            {
               _loc7_.level = 1;
            }
         }
         SimpleTextLog.getIns().log2("跟随魔猿.allhit=" + _loc10_.allhit,"跟随魔猿.allatk=" + _loc10_.allatk,"跟随魔猿.allcritical=" + _loc10_.allcritical,"跟随魔猿.alldodge=" + _loc10_.alldodge,"跟随魔猿.allguardian=" + _loc10_.allguardian,"跟随魔猿.allhpMax=" + _loc10_.allhpMax,"跟随魔猿.alllucky=" + _loc10_.alllucky,"跟随魔猿.allmpMax=" + _loc10_.allmpMax,"跟随魔猿.allphyDef=" + _loc10_.allphyDef,"跟随魔猿.allreHP=" + _loc10_.allreHP,"跟随魔猿.allreMP=" + _loc10_.allreMP,"跟随魔猿.alltoughness=" + _loc10_.alltoughness);
      }
      
      protected function createDog(param1:UserVO, param2:Number, param3:Number, param4:int, param5:GameObject, param6:int) : void
      {
         var _loc7_:int = 1700413;
         if(param1.charId == 1700412)
         {
            _loc7_ = 1700415;
         }
         var _loc9_:UserVO = UserVO.buildFormConfigVo(ManModelManager.getIns().getManById(_loc7_,true));
         _loc9_.parent = param1;
         _loc9_.CloneUvoAllProperty(param1);
         _loc9_.configVo.isHatredZero = true;
         _loc9_.parent = param1;
         _loc9_.canAddHp = false;
         var _loc8_:GameObject = ManCreateManager.getIns().Create(_loc9_,param2,param3,param4,_loc7_,param1.campId == 1 ? 2 : 1048576,param1.campId,"monster",31,Monster1,false,"dog" + (param6 + 1),ZSort.getManStartZ() + 10000 - 2);
         _loc8_.addTags("man");
         _loc9_.addPowerUservo = param1;
         _loc9_.addXiXueUservo = param1;
         _loc9_.isPk = param1.isPk;
         _loc9_.isQc = param1.isQc;
         _loc9_.isPvP = param1.isPvP;
         _loc9_.isPvP2 = param1.isPvP2;
         _loc8_.addTags("dog");
         _loc8_.parentGameObject = param5;
         param5.childrensGameObject.push(_loc8_);
      }
   }
}

