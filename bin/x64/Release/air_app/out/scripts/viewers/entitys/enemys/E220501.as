package viewers.entitys.enemys
{
   import com.wdcgame.engine.actions.man.SkillEntity;
   import com.wdcgame.engine.animation.DragonBoneAnimator;
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.entitys.CharEntity;
   import com.wdcgame.engine.entitys.EntityBase;
   import com.wdcgame.engine.model.AttackInfoVO;
   import com.wdcgame.engine.model.ManConfigVO;
   import com.wdcgame.engine.model.ManResourceVO;
   import com.wdcgame.engine.model.SkillParam;
   import com.wdcgame.engine.model.buff.BuffManager;
   import com.wdcgame.tile.display.TMXLayer;
   import com.wdcgame.tile.model.ImageLayerVO;
   import com.wdcgame.utils.Vector2D;
   import dragonBones.factories.NativeFactory;
   import flash.display.MovieClip;
   import models.GameData;
   import prefabs.scripts.MonsterEntity;
   import viewers.container.BattleMapBase;
   
   public class E220501 extends MonsterEntity
   {
      
      private var line1Pos:Array;
      
      private var line2Pos:Array;
      
      private var endPos:Vector2D;
      
      private var line1:GameObject;
      
      private var line2:GameObject;
      
      private var skill1_1_2:GameObject;
      
      private var lineTime:Number = 1;
      
      private var curr_lineTime:Number;
      
      private var skill1Num:int = 2;
      
      private var skill1WaitTime:Number = 1;
      
      private var skill1CurrWaitTime:Number = 0;
      
      private var _mc:MovieClip;
      
      private var skill3ReleaseTime:Number;
      
      private var skill3CheckSpeed:int;
      
      private var skill3CheckTime:Number;
      
      private var curr_skill3Time:Number;
      
      private var skill1ShootTime:Number = 1;
      
      private var skill1ShootSpeed:Number = 600;
      
      private var skill1Buff1Ids:Array;
      
      private var skill1Buff2Ids:Array;
      
      private var currSkill3CheckTime:Number;
      
      private var currSkill3NextTime:Number;
      
      private var skill4MyBuffs:Array;
      
      private var skill4Buffs:Array;
      
      public function E220501(param1:Boolean, param2:ManConfigVO, param3:ManResourceVO, param4:Boolean, param5:Boolean, param6:int)
      {
         super(param1,param2,param3,param4,param5,param6);
      }
      
      override public function Awake() : void
      {
         var _loc1_:Object = null;
         super.Awake();
         if(this.manConfig.custom)
         {
            _loc1_ = this.manConfig.custom;
            line1Pos = this.manConfig.custom.line1Pos;
            line2Pos = this.manConfig.custom.line2Pos;
            lineTime = this.manConfig.custom.lineTime;
            skill1WaitTime = this.manConfig.custom.skill1WaitTime;
            skill1ShootTime = this.manConfig.custom.skill1ShootTime;
            skill1ShootSpeed = this.manConfig.custom.skill1ShootSpeed;
            skill1Buff1Ids = this.manConfig.custom.skill1Buff1Ids;
            skill1Buff2Ids = this.manConfig.custom.skill1Buff2Ids;
            skill3CheckTime = this.manConfig.custom.skill3CheckTime || 1;
            skill3CheckSpeed = this.manConfig.custom.skill3CheckSpeed || 100;
            skill3ReleaseTime = this.manConfig.custom.skill3ReleaseTime || 0.5;
            skill4MyBuffs = this.manConfig.custom.skill4MyBuffs || [];
            skill4Buffs = this.manConfig.custom.skill4Buffs || [];
         }
         else
         {
            line1Pos = [100,-100];
            line2Pos = [950,500];
         }
         if(GameData.isRelease == false && GameData.uid == 100)
         {
            ToAttack("skill5");
         }
      }
      
      override public function ToAttack(param1:String, param2:String = null) : void
      {
         var _loc4_:Array = null;
         var _loc8_:int = 0;
         var _loc3_:int = 0;
         var _loc6_:Vector.<GameObject> = undefined;
         var _loc7_:int = 0;
         var _loc5_:GameObject = null;
         super.ToAttack(param1,param2);
         if(CurrentState == "skill1")
         {
            skill1Num = 0;
            createSkill1();
            updateSkill1Pos();
         }
         else if(CurrentState == "skill3")
         {
            this.currSkill3CheckTime = skill3CheckTime;
         }
         else if(CurrentState == "skill4")
         {
            _loc4_ = this.skill4MyBuffs;
            _loc8_ = 0;
            _loc8_ = 0;
            while(_loc8_ < _loc4_.length)
            {
               _loc3_ = int(_loc4_[_loc8_]);
               BuffManager.getIns().createBuffs(_loc3_,this.gameObject,this);
               _loc8_++;
            }
            _loc4_ = this.skill4Buffs;
            _loc8_ = 0;
            while(_loc8_ < _loc4_.length)
            {
               _loc3_ = int(_loc4_[_loc8_]);
               _loc6_ = GameFrame.battleModelManager.getManNoMeCampPlayerPriority(this.gameObject);
               _loc7_ = 0;
               _loc7_ = 0;
               while(_loc7_ < _loc6_.length)
               {
                  _loc5_ = _loc6_[_loc7_];
                  if(_loc5_ && _loc5_.getComponent(CharEntity))
                  {
                     BuffManager.getIns().createBuffs(_loc3_,this.gameObject,_loc5_.getComponent(CharEntity) as CharEntity);
                  }
                  _loc7_++;
               }
               _loc8_++;
            }
         }
      }
      
      override protected function onAnimationPlayComplete() : void
      {
         var _loc4_:Array = null;
         var _loc3_:int = 0;
         var _loc2_:TMXLayer = null;
         var _loc1_:MovieClip = null;
         if(this.CurrentState == "skill4")
         {
            this._mc = null;
            _loc4_ = ["地板2","背景2"];
            _loc3_ = 0;
            while(_loc3_ < _loc4_.length)
            {
               _loc2_ = BattleMapBase.Ins.map.GetLayerByName(_loc4_[_loc3_]);
               if(_loc2_)
               {
                  _loc1_ = ImageLayerVO(_loc2_.layerVo).displayObject as MovieClip;
                  if(_loc1_)
                  {
                     _loc1_.gotoAndPlay(1);
                     _loc2_.visible = true;
                     if(!this._mc)
                     {
                        this._mc = _loc1_;
                     }
                  }
               }
               _loc3_++;
            }
         }
         super.onAnimationPlayComplete();
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         var _loc2_:Vector2D = null;
         var _loc3_:SkillEntity = null;
         super.doInAdvance(param1);
         if(curr_lineTime > 0)
         {
            updateSkill1Pos();
            curr_lineTime -= param1;
            if(curr_lineTime <= 0)
            {
               removeSkill1();
               if(skill1Num == 1)
               {
                  showDanYao("skill1_1",new Vector2D(line1Pos[0],line1Pos[1]),this.endPos,skill1Buff1Ids || []);
                  showDanYao("skill1_1",new Vector2D(line2Pos[0],line2Pos[1]),this.endPos,skill1Buff1Ids || []);
               }
               else if(skill1Num == 2)
               {
                  showDanYao("skill1_2",new Vector2D(line1Pos[0],line1Pos[1]),this.endPos,skill1Buff2Ids || []);
                  showDanYao("skill1_2",new Vector2D(line2Pos[0],line2Pos[1]),this.endPos,skill1Buff2Ids || []);
               }
               if(skill1Num < 2)
               {
                  skill1CurrWaitTime = skill1WaitTime;
               }
            }
         }
         if(skill1CurrWaitTime > 0)
         {
            skill1CurrWaitTime -= param1;
            if(skill1CurrWaitTime <= 0)
            {
               skill1CurrWaitTime = 0;
               createSkill1("skill1_2_1","skill1_2_2");
               updateSkill1Pos();
            }
         }
         if(currSkill3CheckTime > 0)
         {
            currSkill3CheckTime -= param1;
            if(currSkill3CheckTime <= 0)
            {
               currSkill3CheckTime = 0;
               _loc2_ = getTargetSpeed();
               if(_loc2_.length > this.skill3CheckSpeed)
               {
                  _loc3_ = SkillEntity.getByParentAndEffLink(this,"skill3_2");
                  if(_loc3_ && _loc3_.ga)
                  {
                     _loc3_.ga.Destroy();
                     SkillEntity.Del(_loc3_);
                     currSkill3NextTime = this.skill3ReleaseTime;
                  }
               }
            }
         }
         if(currSkill3NextTime > 0)
         {
            currSkill3NextTime -= param1;
            if(currSkill3NextTime <= 0)
            {
               currSkill3NextTime = 0;
               this.RelaseSkill(this.getSkillByAc("skill3"),this.GetPosition(),this.GetDirection());
            }
         }
         if(this._mc)
         {
            this.mcOnEnterFrame();
         }
      }
      
      private function removeSkill1() : void
      {
         line1.Destroy();
         line2.Destroy();
         skill1_1_2.Destroy();
      }
      
      private function createSkill1(param1:String = "skill1_1_1", param2:String = "skill1_1_2") : void
      {
         skill1Num = skill1Num + 1;
         curr_lineTime = this.lineTime;
         line1 = getAss(param1);
         line2 = getAss(param1);
         line1.scaleX = 5;
         line2.scaleX = 5;
         line1.setPosition(new Vector2D(line1Pos[0],line1Pos[1]));
         line2.setPosition(new Vector2D(line2Pos[0],line2Pos[1]));
         skill1_1_2 = getAss(param2);
      }
      
      private function updateSkill1Pos() : void
      {
         endPos = getTargetPos();
         endPos.y -= 50;
         var _loc2_:Vector2D = endPos.subtract(new Vector2D(line1Pos[0],line1Pos[1]));
         var _loc1_:Vector2D = endPos.subtract(new Vector2D(line2Pos[0],line2Pos[1]));
         skill1_1_2.setPosition(endPos.clone());
         line1.rotation = _loc2_.angle2;
         line2.rotation = _loc1_.angle2;
      }
      
      private function showDanYao(param1:String, param2:Vector2D, param3:Vector2D, param4:Array) : void
      {
         var _loc8_:SkillParam = new SkillParam();
         _loc8_.type = 2;
         _loc8_.shootAssetLink = param1;
         _loc8_.shootTime = skill1ShootTime;
         _loc8_.shootFrame = 0;
         _loc8_.shootSpeed = skill1ShootSpeed;
         _loc8_.skillConfig = getSkillByAc("skill1");
         _loc8_.x = _loc8_.y = 0;
         _loc8_.shootThrough = 1;
         _loc8_.rotationByVel = true;
         _loc8_.buffId = param4;
         _loc8_.atkMax = 1;
         var _loc7_:Vector2D = param2;
         var _loc5_:Vector2D = param3.subtract(param2);
         _loc8_.targetPostion = param3;
         var _loc6_:Vector2D = _loc5_.normalize();
         this.releaseSkillParam(_loc8_,_loc7_,_loc6_);
      }
      
      override public function onAttacked(param1:SkillParam, param2:EntityBase, param3:AttackInfoVO) : void
      {
         var _loc4_:int = 0;
         super.onAttacked(param1,param2,param3);
         if(param1.buffId)
         {
            _loc4_ = 0;
            while(_loc4_ < param1.buffId.length)
            {
               BuffManager.getIns().createBuffs(param1.buffId[_loc4_],this,param2);
               _loc4_++;
            }
         }
      }
      
      private function getTargetPos() : Vector2D
      {
         var _loc1_:GameObject = null;
         var _loc2_:Vector.<GameObject> = GameFrame.battleModelManager.getManNoMeCampPlayerPriority(this.gameObject);
         var _loc3_:int = 0;
         _loc3_ = 0;
         while(_loc3_ < _loc2_.length)
         {
            _loc1_ = _loc2_[_loc3_];
            if(_loc1_)
            {
               return _loc1_.Position.clone();
            }
            _loc3_++;
         }
         return Vector2D.zero;
      }
      
      private function getTargetSpeed() : Vector2D
      {
         var _loc1_:GameObject = null;
         var _loc2_:Vector.<GameObject> = GameFrame.battleModelManager.getManNoMeCampPlayerPriority(this.gameObject);
         var _loc3_:int = 0;
         _loc3_ = 0;
         while(_loc3_ < _loc2_.length)
         {
            _loc1_ = _loc2_[_loc3_];
            if(_loc1_)
            {
               return _loc1_.Velocity;
            }
            _loc3_++;
         }
         return Vector2D.zero;
      }
      
      private function getAss(param1:String) : GameObject
      {
         var _loc5_:int = 0;
         var _loc3_:DragonBoneAnimator = new DragonBoneAnimator();
         var _loc2_:NativeFactory = manRes.DragonFactorys[0];
         _loc5_ = 0;
         while(_loc5_ < manRes.ArmatureDragonArr.length)
         {
            if(manRes.ArmatureDragonArr[_loc5_].indexOf(param1) > -1)
            {
               _loc2_ = manRes.ArmatureDragonArr[_loc5_][0];
               break;
            }
            _loc5_++;
         }
         _loc3_.addArmature(_loc2_.buildArmature(param1));
         _loc3_.GodAndPlay(param1,1);
         var _loc4_:GameObject = new GameObject();
         _loc4_.zSort = 99999;
         _loc4_.addComponent(_loc3_);
         _loc4_.Awake();
         _loc4_.start();
         GameFrame.scene.addChild(_loc4_);
         return _loc4_;
      }
      
      protected function mcOnEnterFrame() : void
      {
         var _loc1_:TMXLayer = null;
         if(this._mc.currentFrame >= this._mc.totalFrames)
         {
            _loc1_ = BattleMapBase.Ins.map.GetLayerByName("地板2");
            if(_loc1_)
            {
               _loc1_.visible = false;
               this._mc.stop();
            }
            _loc1_ = BattleMapBase.Ins.map.GetLayerByName("背景2");
            if(_loc1_)
            {
               _loc1_.visible = false;
            }
            this._mc = null;
         }
      }
   }
}

