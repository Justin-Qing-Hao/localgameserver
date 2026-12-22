package prefabs
{
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.entitys.AttackRecViewControl;
   import com.wdcgame.engine.entitys.ViewRecControl;
   import com.wdcgame.engine.error.NullError;
   import com.wdcgame.engine.managers.ManResourceManager;
   import com.wdcgame.engine.managers.ResourceManager;
   import com.wdcgame.engine.model.ManResourceVO;
   import com.wdcgame.engine.model.ResourceVO;
   import com.wdcgame.engine.model.SkillConfigVO;
   import com.wdcgame.engine.model.SkillParam;
   import com.wdcgame.engine.model.buff.BuffManager;
   import com.wdcgame.engine.nape.utils.CBTypes;
   import com.wdcgame.engine.nape.utils.CollisionGroup;
   import com.wdcgame.net.AssetManager;
   import com.wdcgame.prefabs.BattleOnOffItem;
   import com.wdcgame.prefabs.PrefabBasic;
   import com.wdcgame.tile.model.ObjectVO;
   import flash.display.MovieClip;
   import models.configs.CommonConfig;
   import models.managers.BattleModelManager;
   import models.managers.ModelManager;
   import models.vo.UserVO;
   import org.moon.TextManager;
   import prefabs.controls.ManFrameControl;
   import prefabs.controls.WKFrameControl;
   import prefabs.scripts.BattleItemEntity;
   import prefabs.scripts.ManEntity;
   import prefabs.scripts.PlatformLev6_2Entity;
   import prefabs.scripts.PlatformMagicLev8_4Entity;
   import prefabs.scripts.RecTriggerCount;
   import prefabs.scripts.TriggerGala_05Entity;
   import prefabs.scripts.TriggerLev12_3Entity;
   import prefabs.scripts.TriggerLev15_2Entity;
   import prefabs.scripts.TriggerLev15_2_2Entity;
   import prefabs.scripts.TriggerLev26_2Entity;
   import prefabs.scripts.TriggerLev26_2aEntity;
   import prefabs.scripts.TriggerLev2_1Entity;
   import prefabs.scripts.TriggerLev4_3Entity;
   import prefabs.scripts.TriggerLev7_3Entity;
   import prefabs.scripts.TriggerLevWorldBoss109;
   import prefabs.scripts.roles.Bj;
   import prefabs.scripts.roles.JTian;
   import prefabs.scripts.roles.Lv;
   import prefabs.scripts.roles.Ts;
   import prefabs.scripts.roles.Wk;
   import prefabs.scripts.roles.YJ;
   import prefabs.scripts.roles.Yy;
   import prefabs.scripts.roles.bls.Bl;
   import prefabs.scripts.roles.wjs.WJ;
   import viewers.container.BattleMapBase;
   import localfix.EntranceBurst;
   
   public class Role extends PrefabBasic
   {
      
      BattleOnOffItem;
      TriggerLev2_1Entity;
      BattleItemEntity;
      TriggerLev4_3Entity;
      PlatformLev6_2Entity;
      RecTriggerCount;
      TriggerLev7_3Entity;
      TriggerLev12_3Entity;
      TriggerGala_05Entity;
      TriggerLev15_2Entity;
      TriggerLev15_2_2Entity;
      PlatformMagicLev8_4Entity;
      TriggerLevWorldBoss109;
      TriggerLev26_2Entity;
      TriggerLev26_2aEntity;
      
      private var char:ManEntity;
      
      private var uservo:UserVO;
      
      private var summonSkill:SkillParam;
      
      public function Role(param1:ObjectVO, param2:UserVO, param3:SkillParam, param4:Object, param5:Boolean = true)
      {
         this.summonSkill = param3;
         this.uservo = param2;
         param1.properties.elasticity = 0.3;
         if(BattleModelManager.getIns().levelInfo && BattleModelManager.getIns().levelInfo.Config)
         {
            if(BattleModelManager.getIns().levelInfo.Config.isPk() || BattleModelManager.getIns().levelInfo.Config.isUnionBoss() || BattleModelManager.getIns().levelInfo.Config.isWorldBoss() || BattleModelManager.getIns().levelInfo.Config.isTongTian() || BattleModelManager.getIns().levelInfo.Config.countdownMode == 3)
            {
               if(param2.isRobot)
               {
                  delete param1.properties["aiId"];
               }
            }
            if(BattleModelManager.getIns().levelInfo.Config.isPvP())
            {
               if(param2.isRobot)
               {
                  param1.properties["aiId"] = param2.configVo.pvpAiId;
               }
            }
         }
         super(param1);
      }
      
      override protected function inInit() : void
      {
         var _loc8_:Class = null;
         var _loc4_:MovieClip = null;
         var _loc12_:Boolean = false;
         var _loc6_:Array = null;
         var _loc11_:UserVO = null;
         var _loc5_:String = null;
         var _loc9_:ResourceVO = null;
         var _loc2_:SkillConfigVO = null;
         var _loc1_:Boolean = false;
         super.inInit();
         this.rigidBody.addCbTypes(CBTypes.manCbType);
         this.rigidBody.body.isBullet = true;
         this.rigidBody.addCircleCollider(20,0,-20);
         this.rigidBody.addBoxCollider(0,-50,40,70);
         this.rigidBody.addCollisionMask(16384);
         this.rigidBody.addCollisionMask(256);
         this.rigidBody.addCollisionMask(65536);
         this.rigidBody.addCollisionMask(1024);
         this.rigidBody.addCollisionMask(512);
         this.rigidBody.addCollisionMask(CollisionGroup.CEILING);
         this.rigidBody.addCollisionMask(CollisionGroup.groundNoMonster);
         this.rigidBody.addCollisionMask(2147483648);
         if(this.gameObject.campId == 1)
         {
            this.rigidBody.addCollisionMask(CollisionGroup.SKILL_MONSTER);
         }
         else if(this.gameObject.campId == 2)
         {
            this.rigidBody.addCollisionMask(CollisionGroup.SKILL_ROLE);
         }
         this.rigidBody.addCollisionMask(4096);
         var _loc3_:ManResourceVO = ManResourceManager.getIns().getResourceByURL(ModelManager.getManResVO(manConfig.id).getManBattleURL());
         if(!_loc3_)
         {
         }
         if(manConfig.id == 2001 || manConfig.id == 2021 || manConfig.id == 2031 || manConfig.id == 2011 || manConfig.id == 2081 || manConfig.id == 2091)
         {
            char = new Wk(true,this.uservo.configVo,_loc3_,true,true,this.uservo.campId);
         }
         else if(manConfig.id == 2003 || manConfig.id == 2013 || manConfig.id == 2023 || manConfig.id == 2083 || manConfig.id == 2093)
         {
            char = new Lv(true,this.manConfig,_loc3_,true,true,this.uservo.campId);
         }
         else if(manConfig.id == 2002 || manConfig.id == 2012 || manConfig.id == 2022 || manConfig.id == 2082 || manConfig.id == 2092)
         {
            char = new Ts(true,this.manConfig,_loc3_,true,true,this.uservo.campId);
         }
         else if(manConfig.id == 2004 || manConfig.id == 2014 || manConfig.id == 2024 || manConfig.id == 2084 || manConfig.id == 2094)
         {
            char = new YJ(true,this.manConfig,_loc3_,true,true,this.uservo.campId);
         }
         else if(manConfig.id == 2005 || manConfig.id == 2015 || manConfig.id == 2025 || manConfig.id == 2085 || manConfig.id == 2095)
         {
            char = new Bj(true,this.uservo.configVo,_loc3_,true,true,this.uservo.campId);
         }
         else if(manConfig.id == 2006 || manConfig.id == 2016 || manConfig.id == 2026 || manConfig.id == 2086 || manConfig.id == 2096)
         {
            char = new WJ(true,this.uservo.configVo,_loc3_,true,true,this.uservo.campId);
         }
         else if(manConfig.id == 2007 || manConfig.id == 2017 || manConfig.id == 2027 || manConfig.id == 2087 || manConfig.id == 2097)
         {
            char = new Bl(true,this.uservo.configVo,_loc3_,true,true,this.uservo.campId);
         }
         else if(manConfig.id == 2008 || manConfig.id == 2018 || manConfig.id == 2028 || manConfig.id == 2088 || manConfig.id == 2098)
         {
            char = new Yy(true,this.uservo.configVo,_loc3_,true,true,this.uservo.campId);
         }
         else if(manConfig.id == 209000001)
         {
            this.uservo.calHitcomboxAddUserVo = this.uservo;
            char = new JTian(true,this.uservo.configVo,manres,true,true,this.uservo.campId);
         }
         else
         {
            char = new ManEntity(true,this.manConfig,_loc3_,true,true,this.uservo.campId);
         }
         char.setSummon(summonSkill);
         char.userVo = this.uservo;
         this.uservo.xpMax = CommonConfig.xpMax;
         char.jumpForce = this.manConfig.jumpSpeed1;
         this.gameObject.addComponent(char);
         var _loc10_:Boolean = false;
         if(this.uservo && this.uservo.isPKSelf)
         {
            _loc10_ = true;
            _loc8_ = AssetManager.getIns().getClass("petpk","petArrow");
         }
         if(this.uservo.isMe && GameFrame.battleModelManager.levelInfo)
         {
            if(GameFrame.battleModelManager.levelInfo.Config.isTongTian())
            {
               _loc8_ = AssetManager.getIns().getClass("petpk","petArrow");
            }
            else if(GameFrame.battleModelManager.levelInfo.Config.isPvP2() || GameFrame.battleModelManager.levelInfo.Config.isQc2())
            {
               _loc8_ = AssetManager.getIns().getClass("qc","roleArrow");
            }
            else if(GameFrame.battleModelManager.levelInfo.Config.showRoleArrow)
            {
               _loc8_ = AssetManager.getIns().getClass("qc","roleArrow");
            }
         }
         if(_loc8_)
         {
            _loc4_ = new _loc8_();
            _loc4_.mouseChildren = _loc4_.mouseEnabled = false;
            _loc4_.y = -170;
            char.Display.addChild(_loc4_);
         }
         if(uservo.isRobot == false)
         {
            if(summonSkill && (manConfig.id == 2001 || manConfig.id == 2021 || manConfig.id == 2031))
            {
               char.setCanJump(false);
               this.gameObject.addComponent(new WKFrameControl());
            }
            else
            {
               this.gameObject.addComponent(new ManFrameControl("role"));
            }
         }
         else
         {
            if(BattleModelManager.getIns().levelInfo.Config.countdownMode == 3)
            {
               BuffManager.getIns().createBuffs(99001201,char,char);
            }
            if(uservo.otherData && uservo.otherData.id == 111)
            {
               BuffManager.getIns().createBuffs(99001201,char,char);
            }
         }
         if(uservo.isMe == false && uservo.isTeam)
         {
            _loc12_ = true;
         }
         if(uservo.isPvP2)
         {
            _loc12_ = true;
         }
         if(_loc12_)
         {
            char.ShowName(16774656,TextManager.fonts[TextManager.fontName],-140);
            char.ShowBleedBar();
         }
         if(BattleModelManager.getIns().levelInfo.isVideo && BattleModelManager.getIns().levelInfo.Config.islh())
         {
            char.ShowName(16774656,TextManager.fonts[TextManager.fontName],-140);
         }
         if(summonSkill)
         {
            if(GameFrame.battleModelManager.levelInfo && (GameFrame.battleModelManager.levelInfo.Config.isPvP2() || GameFrame.battleModelManager.levelInfo.Config.isQc2()))
            {
               _loc6_ = [2031,2032,2052,2053,2054,2061,2062];
               if(_loc6_.indexOf(manConfig.id) > -1)
               {
                  _loc11_ = this.summonSkill.pUserVo;
                  if(_loc11_)
                  {
                     if(_loc11_.isMe)
                     {
                        char.ShowSummon(true);
                     }
                     else if(_loc11_.isEnemy == false)
                     {
                        char.ShowSummon(false);
                     }
                  }
               }
            }
         }
         if(!summonSkill && uservo.equipments.title != null)
         {
            _loc9_ = ResourceManager.getIns().getTitleResourceByUserVo(uservo);
            if(_loc9_)
            {
               _loc5_ = _loc9_.getIcon1Url();
               if(uservo.isNotShowTitle == false)
               {
                  char.showManTitle(_loc5_);
               }
            }
         }
         this.gameObject.moveType = 1;
         if(uservo.isRobot)
         {
            if(uservo.isNotShowName == false)
            {
               char.ShowName(16774656,TextManager.fonts[TextManager.fontName],-140);
            }
            if(manConfig.viewRangePatorl.width != 0)
            {
               gameObject.addComponent(new ViewRecControl(manConfig.viewRangePatorl,BattleMapBase.ShowViewRectangle));
            }
            if(manConfig.viewRangeAtt && manConfig.viewRangeAtt.width != 0)
            {
               gameObject.addComponent(new AttackRecViewControl("attack1",manConfig.viewRangeAtt,BattleMapBase.ShowViewRectangle));
            }
            for(var _loc7_:String in manConfig.skills)
            {
               if(!(_loc7_ == "appear" || _loc7_ == "protect"))
               {
                  _loc2_ = manConfig.skills[_loc7_];
                  if(!_loc2_.atkRange)
                  {
                     throw new NullError("sk.atkRange=null" + _loc2_.name + _loc2_.id + char.userVo.configVo.name);
                  }
                  _loc1_ = BattleMapBase.ShowViewRectangle;
                  if(_loc7_ == "skill4")
                  {
                  }
                  gameObject.addComponent(new AttackRecViewControl(_loc7_,_loc2_.atkRange,_loc1_));
               }
            }
            char.CanAI = false;
            if(uservo.isUnionBossFriend)
            {
               char.CanAI = true;
            }
            if(uservo.otherData && uservo.otherData.id == 111)
            {
               char.CanAI = true;
            }
         }
         BattleModelManager.getIns().addEntity(this.gameObject,this.gameObject.campId);
      }
      
      override protected function endInit() : void
      {
         super.endInit();
         if(!summonSkill && uservo && uservo.isMe && uservo.equipments && uservo.equipments.wardRobeEntranceEffect > 0)
         {
            EntranceBurst.play(gameObject.Display,uservo.equipments.wardRobeEntranceEffect);
         }
      }
   }
}

