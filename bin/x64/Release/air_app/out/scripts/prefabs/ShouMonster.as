package prefabs
{
   import com.wdcgame.engine.animation.MovieClipAdvance;
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.managers.ManResourceManager;
   import com.wdcgame.engine.model.ManResourceVO;
   import com.wdcgame.engine.model.SkillConfigVO;
   import com.wdcgame.engine.model.SkillParam;
   import com.wdcgame.engine.nape.utils.CBTypes;
   import com.wdcgame.engine.nape.utils.CollisionGroup;
   import com.wdcgame.engine.phys.HBRigidBody;
   import com.wdcgame.frame.ApplicationFacade;
   import com.wdcgame.prefabs.PrefabBasic;
   import com.wdcgame.tile.model.ObjectVO;
   import com.wdcgame.utils.SimpleTextLog;
   import controllers.battle.qc.QCOnServerFrame;
   import controllers.battle.union.HandUnionBossInfoCmd;
   import flash.display.MovieClip;
   import flash.geom.Rectangle;
   import flash.utils.getDefinitionByName;
   import models.GameData;
   import models.constants.BattleConst;
   import models.managers.BattleModelManager;
   import models.managers.ModelManager;
   import models.vo.UserVO;
   import nape.phys.Material;
   import prefabs.scripts.ManEntity;
   import prefabs.scripts.MonsterEntity;
   import viewers.entitys.enemys.E10001;
   import viewers.entitys.enemys.E100501;
   import viewers.entitys.enemys.E100901;
   import viewers.entitys.enemys.E101001;
   import viewers.entitys.enemys.E110701;
   import viewers.entitys.enemys.E1111601;
   import viewers.entitys.enemys.E20003;
   import viewers.entitys.enemys.E20806;
   import viewers.entitys.enemys.E300101;
   import viewers.entitys.enemys.E30809;
   import viewers.entitys.enemys.E500101;
   import viewers.entitys.enemys.E500201;
   import viewers.entitys.enemys.E500204;
   import viewers.entitys.enemys.E500205;
   import viewers.entitys.enemys.E50715;
   import viewers.entitys.enemys.E600503;
   import viewers.entitys.enemys.E60617;
   import viewers.entitys.enemys.E60718;
   import viewers.entitys.enemys.E60817;
   import viewers.entitys.enemys.E800301;
   import viewers.entitys.enemys.E800701;
   import viewers.entitys.enemys.E800901;
   import viewers.entitys.enemys.E9003;
   import viewers.entitys.enemys.E904001;
   import viewers.entitys.enemys.E90701;
   import viewers.entitys.enemys.E90901;
   
   public class ShouMonster extends PrefabBasic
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
      
      private var uservo:UserVO;
      
      private var summonSkill:SkillParam;
      
      private var otherData:Object;
      
      private var enabledCheckPlatform:Boolean;
      
      public function ShouMonster(param1:ObjectVO, param2:UserVO, param3:SkillParam, param4:Object, param5:Boolean = true)
      {
         this.summonSkill = param3;
         this.otherData = param4;
         this.enabledCheckPlatform = param5;
         if(GameData.isDebug)
         {
            if(param1.properties.manId == 80601)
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
         var _loc3_:Class = ModelManager.getMissionClass("appear" + param1);
         var _loc2_:MovieClip = new _loc3_();
         GameFrame.scene.addChild(_loc2_);
         _loc2_.x = getPositon().x;
         _loc2_.y = getPositon().y;
         new MovieClipAdvance(_loc2_,false,onAppearComplete);
      }
      
      private function onAppearComplete(param1:MovieClipAdvance) : void
      {
         if(param1.mc)
         {
            param1.mc.parent.removeChild(param1.mc);
         }
         if(this.gameObject.deleted)
         {
            return;
         }
         super.start();
      }
      
      override protected function inInit() : void
      {
         var _loc8_:* = undefined;
         var _loc7_:HBRigidBody = null;
         var _loc2_:ManResourceVO = null;
         var _loc3_:String = null;
         super.inInit();
         if(manConfig.moveType == 0)
         {
            manConfig.moveType = 1;
         }
         if(!BattleModelManager.getIns().levelInfo)
         {
            return;
         }
         gameObject.screenRangeConfigVo = BattleModelManager.getIns().levelInfo.Config.screenStart[BattleModelManager.getIns().levelInfo.nowScreen - 1];
         gameObject.tag = "monster";
         rigidBody.allowRotation = false;
         this.rigidBody.material = Material.ice();
         if(manConfig.bodySize <= 0)
         {
            manConfig.bodySize = 20;
         }
         if(manConfig.bodyRec == null)
         {
            manConfig.bodyRec = new Rectangle(0,-60,40,60);
         }
         this.rigidBody.addCbTypes(CBTypes.manCbType);
         rigidBody.addCircleCollider(manConfig.bodySize,0,-manConfig.bodySize);
         rigidBody.addCollisionMask(256);
         rigidBody.addCollisionMask(65536);
         rigidBody.addCollisionMask(CollisionGroup.CEILING);
         rigidBody.addCollisionMask(CollisionGroup.SKILL_ROLE);
         if(manConfig.id == 2032)
         {
            rigidBody.addCollisionMask(16384);
         }
         if(manConfig.id == 2032 || manConfig.id == 2042 || manConfig.id == 2043 || manConfig.id == 2052 || manConfig.id == 2053)
         {
            rigidBody.addCollisionMask(CollisionGroup.groundNoMonster);
         }
         if(manConfig.moveType != 2)
         {
            rigidBody.addCollisionMask(512);
         }
         rigidBody.addCollisionMask(1024);
         rigidBody.addCollisionMask(8192);
         if(manConfig.collisionWall == false || manConfig.id == 2042 || manConfig.id == 2043 || manConfig.id == 2052 || manConfig.id == 2053)
         {
            rigidBody.removeCollisionMask(1024);
            if(manConfig.id == 2042 || manConfig.id == 2043 || manConfig.id == 2052 || manConfig.id == 2053)
            {
               rigidBody.removeCollisionMask(8192);
            }
         }
         if(manConfig.collisonItemWall)
         {
            rigidBody.addCollisionMask(CollisionGroup.ITEM_WALL);
         }
         manConfig.fixedDirection = this.objectVo.properties["fixedDirection"];
         _loc7_ = new HBRigidBody("kc",this.gameObject.Position.clone(),this.gameObject,null,null);
         _loc7_.addCircleCollider(this.manConfig.bodySize,0,-this.manConfig.bodySize);
         _loc7_.allowRotation = false;
         if(this.gameObject.campId == 2)
         {
            _loc7_.collisionGroup = 1048576;
            _loc7_.addCollisionMask(CollisionGroup.SKILL_ROLE);
            _loc7_.setSensor(true,1048576,_loc7_.collisionMask);
         }
         this.gameObject.addComponent(_loc7_);
         var _loc1_:ManResourceVO = manres;
         if(_resvo.resourceType == 31)
         {
            _loc2_ = ManResourceManager.getIns().getResourceByURL(ModelManager.getManResVO(manConfig.id).getManBattleURL());
            _loc1_ = _loc2_;
         }
         var _loc6_:Class = MonsterEntity;
         if(manConfig.classType > 0)
         {
            E20806;
            E9003;
            E90901;
            _loc3_ = "viewers.entitys.enemys.E" + manConfig.classType;
            _loc6_ = getDefinitionByName(_loc3_) as Class;
         }
         var _loc4_:ManEntity = new _loc6_(true,manConfig,_loc1_,true,this.enabledCheckPlatform,this.gameObject.campId);
         if(manConfig.id == 2034)
         {
            _loc4_.userVo = this.uservo;
         }
         else
         {
            _loc4_.userVo = UserVO.buildFormConfigVo(manConfig);
         }
         if(summonSkill)
         {
            if(summonSkill.summonSkillLevel > 0)
            {
               for each(var _loc5_:SkillConfigVO in _loc4_.userVo.configVo.skills)
               {
                  _loc5_.level = summonSkill.summonSkillLevel;
               }
            }
         }
         if(_loc4_.userVo.level < 1)
         {
            _loc4_.userVo.level = 1;
         }
         _loc4_.userVo.type = "monster";
         _loc4_.userVo.campId = this.gameObject.campId;
         _loc4_.setSummon(summonSkill);
         _loc4_.setOther(this.otherData);
         _loc4_.userVo.useHurtNum = 0;
         if(_loc4_.userVo.isUnionBoss)
         {
            if(HandUnionBossInfoCmd.BattleResponse.Boss)
            {
               _loc4_.userVo.SetHp(HandUnionBossInfoCmd.BattleResponse.Boss.hp);
            }
         }
         if(manConfig.id == 2061 || manConfig.id == 2062)
         {
            _loc4_.userVo.noAddEnvBuff = true;
         }
         if(manConfig.moveType == 1)
         {
            _loc4_.walkDir.y = 0;
         }
         else if(manConfig.moveType == 2)
         {
            rigidBody.gravMass = 0;
         }
         this.gameObject.moveType = manConfig.moveType;
         gameObject.addComponent(_loc4_);
         GameFrame.battleModelManager.levelInfo.addMonsterUvo(_loc4_.userVo);
         GameFrame.battleModelManager.addEntity(gameObject,this.gameObject.campId);
         ApplicationFacade.getInstance().sendNotification(BattleConst.NF_ADD_MONSTER,_loc4_.userVo);
         if(_loc4_.userVo.isUnionBoss)
         {
            HandUnionBossInfoCmd.bossChar = _loc4_;
         }
      }
   }
}

