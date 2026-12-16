package viewers.entitys.enemys
{
   import com.wdcgame.engine.actions.man.SkillEntity;
   import com.wdcgame.engine.animation.DragonBoneAnimator;
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.model.ManConfigVO;
   import com.wdcgame.engine.model.ManResourceVO;
   import com.wdcgame.engine.model.SkillConfigVO;
   import com.wdcgame.engine.model.SkillParam;
   import com.wdcgame.engine.model.buff.BuffManager;
   import com.wdcgame.engine.phys.RigidBody;
   import com.wdcgame.utils.MathUtils;
   import com.wdcgame.utils.Vector2D;
   import dragonBones.factories.NativeFactory;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import models.GameEvent;
   import prefabs.scripts.MonsterEntity;
   
   public class E401101 extends MonsterEntity
   {
      
      private static const ball_yellow:int = 1;
      
      private static const ball_blue:int = 2;
      
      private static const ball_red:int = 3;
      
      private static const ball_orange:int = 4;
      
      private static const ball_white:int = 5;
      
      private var _balls:Array = [];
      
      private var _dtime:Number;
      
      private var _lineBalls:Array = [];
      
      private var currSkillConfig:SkillConfigVO;
      
      private var _skillTime:Number;
      
      private var _currChangeAc:String;
      
      public function E401101(param1:Boolean, param2:ManConfigVO, param3:ManResourceVO, param4:Boolean, param5:Boolean, param6:int)
      {
         super(param1,param2,param3,param4,param5,param6);
      }
      
      override public function ToAttack(param1:String, param2:String = null) : void
      {
         var _loc6_:Boolean = false;
         var _loc3_:Rectangle = null;
         var _loc5_:Rectangle = null;
         var _loc4_:Rectangle = null;
         var _loc17_:Rectangle = null;
         var _loc18_:Rectangle = null;
         var _loc13_:int = 0;
         var _loc16_:int = 0;
         var _loc15_:int = 0;
         var _loc14_:int = 0;
         var _loc7_:int = 0;
         var _loc9_:int = 0;
         var _loc8_:int = 0;
         var _loc11_:int = 0;
         var _loc10_:int = 0;
         var _loc12_:int = 0;
         _loc3_ = null;
         _loc5_ = null;
         _loc13_ = 0;
         _loc16_ = 0;
         _loc15_ = 0;
         _loc14_ = 0;
         _currChangeAc = null;
         if(this.isFull())
         {
            if(param1 == "attack1")
            {
               param1 = "skill1";
               _currChangeAc = param1;
            }
            else if(param1 == "attack2")
            {
               param1 = "skill2";
               _currChangeAc = param1;
            }
            if(param1 == "attack3")
            {
               param1 = "skill3";
               _currChangeAc = param1;
            }
            if(param1 == "attack4")
            {
               param1 = "skill4";
               _currChangeAc = param1;
            }
            _loc6_ = false;
            if(param1 == "protect")
            {
               _loc6_ = true;
            }
            super.ToAttack(param1,param2);
            if(CurrentState == "skill3" || _loc6_)
            {
               this.currSkillConfig = getSkillByAc("skill3");
               if(this.currSkillConfig)
               {
                  if(!this.currSkillConfig.custom)
                  {
                     this.currSkillConfig.custom = {};
                  }
                  if(!this.currSkillConfig.custom.recttans && this.currSkillConfig.custom.rect1)
                  {
                     this.currSkillConfig.custom.rect1 = MathUtils.fromStringToRectange(this.currSkillConfig.custom.rect1);
                     this.currSkillConfig.custom.rect2 = MathUtils.fromStringToRectange(this.currSkillConfig.custom.rect2);
                     this.currSkillConfig.custom.rect3 = MathUtils.fromStringToRectange(this.currSkillConfig.custom.rect3);
                     this.currSkillConfig.custom.rect4 = MathUtils.fromStringToRectange(this.currSkillConfig.custom.rect4);
                     this.currSkillConfig.custom.rect5 = MathUtils.fromStringToRectange(this.currSkillConfig.custom.rect5);
                     this.currSkillConfig.custom.recttans = true;
                  }
                  this._skillTime = this.currSkillConfig.custom.duration;
                  _loc3_ = this.currSkillConfig.custom.rect1 || new Rectangle(40,400,0,100);
                  _loc5_ = this.currSkillConfig.custom.rect2 || new Rectangle(40,40,200,0);
                  _loc4_ = this.currSkillConfig.custom.rect3 || new Rectangle(960,40,200,0);
                  _loc17_ = this.currSkillConfig.custom.rect4 || new Rectangle(1160,400,0,100);
                  _loc18_ = this.currSkillConfig.custom.rect5 || new Rectangle(300,350,500,150);
                  _loc13_ = _loc3_.x + _loc3_.width * GameFrame.battleModelManager.getRandom("e4011101");
                  _loc16_ = _loc3_.y + _loc3_.height * GameFrame.battleModelManager.getRandom("e4011101");
                  _loc15_ = _loc5_.x + _loc5_.width * GameFrame.battleModelManager.getRandom("e4011101");
                  _loc14_ = _loc5_.y + _loc5_.height * GameFrame.battleModelManager.getRandom("e4011101");
                  _loc7_ = _loc4_.x + _loc4_.width * GameFrame.battleModelManager.getRandom("e4011101");
                  _loc9_ = _loc4_.y + _loc4_.height * GameFrame.battleModelManager.getRandom("e4011101");
                  _loc8_ = _loc17_.x + _loc17_.width * GameFrame.battleModelManager.getRandom("e4011101");
                  _loc11_ = _loc17_.y + _loc17_.height * GameFrame.battleModelManager.getRandom("e4011101");
                  _loc10_ = _loc18_.x + _loc18_.width * GameFrame.battleModelManager.getRandom("e4011101");
                  _loc12_ = _loc18_.y + _loc18_.height * GameFrame.battleModelManager.getRandom("e4011101");
                  this.show5(new Vector2D(_loc13_,_loc16_),new Vector2D(_loc15_,_loc14_),new Vector2D(_loc7_,_loc9_),new Vector2D(_loc8_,_loc11_),new Vector2D(_loc10_,_loc12_));
               }
            }
         }
         else
         {
            super.ToAttack(param1,param2);
            if(CurrentState == "attack3" || CurrentState == "protect")
            {
               this.currSkillConfig = getSkillByAc(CurrentState);
               if(this.currSkillConfig)
               {
                  if(!this.currSkillConfig.custom)
                  {
                     this.currSkillConfig.custom = {};
                  }
                  if(!this.currSkillConfig.custom.recttans && this.currSkillConfig.custom.rect1)
                  {
                     this.currSkillConfig.custom.rect1 = MathUtils.fromStringToRectange(this.currSkillConfig.custom.rect1);
                     this.currSkillConfig.custom.rect2 = MathUtils.fromStringToRectange(this.currSkillConfig.custom.rect2);
                     this.currSkillConfig.custom.recttans = true;
                  }
                  this._skillTime = this.currSkillConfig.custom.duration;
                  _loc3_ = this.currSkillConfig.custom.rect1 || new Rectangle(0,0,500,500);
                  _loc5_ = this.currSkillConfig.custom.rect2 || new Rectangle(600,0,500,500);
                  _loc13_ = _loc3_.x + _loc3_.width * GameFrame.battleModelManager.getRandom("e4011101");
                  _loc16_ = _loc3_.y + _loc3_.height * GameFrame.battleModelManager.getRandom("e4011101");
                  _loc15_ = _loc5_.x + _loc5_.width * GameFrame.battleModelManager.getRandom("e4011101");
                  _loc14_ = _loc5_.y + _loc5_.height * GameFrame.battleModelManager.getRandom("e4011101");
                  this.show2(new Vector2D(_loc13_,_loc16_),new Vector2D(_loc15_,_loc14_));
               }
            }
         }
         if(CurrentState != "skill5")
         {
            if(this.isFull() && this.GetIsInAttackIng())
            {
               if(this._balls.length > 5)
               {
                  this._balls.length = 5;
               }
               this.addBuff();
               this._balls.length = 0;
               GameFrame.stage.dispatchEvent(new GameEvent("event_chiguo_addBall",this._balls));
            }
            else
            {
               this.addBallByAc(param1);
            }
         }
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         var _loc2_:int = 0;
         super.doInAdvance(param1);
         if(this.isDie)
         {
            this._dtime = 0.01;
         }
         if(this._dtime > 0)
         {
            this._dtime -= param1;
            if(this._dtime <= 0)
            {
               _loc2_ = 0;
               while(_loc2_ < this._lineBalls.length)
               {
                  this._lineBalls[_loc2_].Destroy();
                  _loc2_++;
               }
               this._lineBalls.length = 0;
            }
         }
      }
      
      private function show2(param1:Vector2D, param2:Vector2D) : void
      {
         var _loc3_:int = this.gameObject.zSort - 1;
         GameFrame.juggler.delayCall(this.create2,0,"attack3_3","attack3_4",param1,_loc3_ - 1);
         GameFrame.juggler.delayCall(this.lineTo,0.3,param1,param2,_loc3_ - 2);
         GameFrame.juggler.delayCall(this.create2,0.6,"attack3_9","attack3_10",param2,_loc3_ - 1);
         GameFrame.juggler.delayCall(this.setTime,0.7);
      }
      
      private function setTime() : void
      {
         this._dtime = this._skillTime || 5;
      }
      
      private function show5(param1:Vector2D, param2:Vector2D, param3:Vector2D, param4:Vector2D, param5:Vector2D) : void
      {
         var _loc7_:int = this.gameObject.zSort - 1;
         var _loc6_:Number = 0;
         GameFrame.juggler.delayCall(this.create2,_loc6_,"attack3_1","attack3_2",param1,_loc7_ - 1);
         _loc6_ += 0.3;
         GameFrame.juggler.delayCall(this.lineTo,_loc6_,param1,param2,_loc7_ - 2);
         _loc6_ += 0.3;
         GameFrame.juggler.delayCall(this.create2,_loc6_,"attack3_3","attack3_4",param2,_loc7_ - 1);
         _loc6_ += 0.3;
         GameFrame.juggler.delayCall(this.lineTo,_loc6_,param2,param3,_loc7_ - 2);
         _loc6_ += 0.3;
         GameFrame.juggler.delayCall(this.create2,_loc6_,"attack3_5","attack3_6",param3,_loc7_ - 1);
         _loc6_ += 0.3;
         GameFrame.juggler.delayCall(this.lineTo,_loc6_,param3,param4,_loc7_ - 2);
         _loc6_ += 0.3;
         GameFrame.juggler.delayCall(this.create2,_loc6_,"attack3_7","attack3_8",param4,_loc7_ - 1);
         _loc6_ += 0.3;
         GameFrame.juggler.delayCall(this.lineTo,_loc6_,param4,param1,_loc7_ - 2);
         _loc6_ += 0.3;
         GameFrame.juggler.delayCall(this.create2,_loc6_,"attack3_9","attack3_10",param5,_loc7_ - 1);
         _loc6_ += 0.1;
         GameFrame.juggler.delayCall(this.lineTo,_loc6_,param3,param5,_loc7_ - 2);
         _loc6_ += 0.1;
         GameFrame.juggler.delayCall(this.lineTo,_loc6_,param4,param5,_loc7_ - 2);
         _loc6_ += 0.1;
         GameFrame.juggler.delayCall(this.lineTo,_loc6_,param1,param5,_loc7_ - 2);
         _loc6_ += 0.1;
         GameFrame.juggler.delayCall(this.lineTo,_loc6_,param2,param5,_loc7_ - 2);
         _loc6_ += 0.1;
         GameFrame.juggler.delayCall(this.setTime,_loc6_);
      }
      
      private function lineTo(param1:Vector2D, param2:Vector2D, param3:int) : void
      {
         var _loc10_:Array = null;
         var _loc5_:RigidBody = null;
         var _loc9_:Vector2D = param2.subtract(param1);
         var _loc7_:int = _loc9_.length;
         var _loc11_:Number = _loc9_.angle;
         var _loc4_:int = _loc9_.angle2;
         _loc9_.x = param1.x + _loc9_.x / 2;
         _loc9_.y = param1.y + _loc9_.y / 2;
         var _loc12_:Object = this.currSkillConfig.custom || {};
         if(_loc12_.targetMove && typeof _loc12_.targetMove == "string")
         {
            _loc10_ = _loc12_.targetMove.split(";");
            _loc12_.targetMove = new Point(_loc10_[0],_loc10_[1]);
         }
         var _loc6_:SkillParam = new SkillParam();
         _loc6_.type = 2;
         _loc6_.shootAssetLink = "attack3_11";
         _loc6_.shootTime = 15;
         _loc6_.shootFrame = 0;
         _loc6_.skillConfig = currSkillConfig;
         _loc6_.followParent = false;
         _loc6_.followParentPostion = false;
         _loc6_.x = _loc6_.y = 0;
         _loc6_.shootThrough = 1;
         _loc6_.scaleX = _loc7_ / 420;
         _loc6_.stiff = _loc12_.stiff || 1;
         _loc6_.atkInterval = _loc12_.atkInterval || 1;
         _loc6_.atkMax = _loc12_.atkMax || 1;
         _loc6_.targetMove = _loc12_.targetMove || new Point(55,100);
         _loc6_.attackedMoveDir = _loc12_.attackedMoveDir || 1;
         this.releaseSkillParam(_loc6_,_loc9_.clone(),_loc9_.clone());
         var _loc13_:SkillEntity = SkillEntity.getByParentAndEffLink(this,_loc6_.shootAssetLink);
         var _loc8_:GameObject = _loc13_.ga;
         if(_loc8_)
         {
            _loc8_.rotation = _loc4_;
            _loc8_.zSort = param3;
            this._lineBalls.push(_loc8_);
            _loc5_ = _loc8_.getComponent(RigidBody) as RigidBody;
            if(_loc5_)
            {
               _loc5_.allowRotation = true;
               _loc5_.rotation = _loc11_;
            }
            SkillEntity.Del(_loc13_);
         }
         GameObject.Sort();
      }
      
      private function create2(param1:String, param2:String, param3:Vector2D, param4:int, param5:Boolean = false) : void
      {
         var da:DragonBoneAnimator;
         var g2:GameObject;
         var effLink1:String = param1;
         var effLink2:String = param2;
         var v1:Vector2D = param3;
         var zSort:int = param4;
         var time:Boolean = param5;
         var g1:GameObject = this.createDot(effLink1,0,v1);
         g1.zSort = zSort;
         da = g1.getComponent(DragonBoneAnimator) as DragonBoneAnimator;
         da.armature.addEventListener("complete",function(param1:*):void
         {
            g1.Destroy();
            g2.visible = true;
         });
         g2 = this.createDot(effLink2,1,v1);
         g2.zSort = zSort;
         g2.visible = false;
         this._lineBalls.push(g2);
      }
      
      private function createDot(param1:String, param2:int, param3:Vector2D) : GameObject
      {
         var _loc7_:int = 0;
         var _loc5_:DragonBoneAnimator = new DragonBoneAnimator();
         var _loc4_:NativeFactory = this.manRes.DragonFactorys[0];
         _loc7_ = 0;
         while(_loc7_ < this.manRes.ArmatureDragonArr.length)
         {
            if(this.manRes.ArmatureDragonArr[_loc7_].indexOf(param1) > -1)
            {
               _loc4_ = this.manRes.ArmatureDragonArr[_loc7_][0];
               break;
            }
            _loc7_++;
         }
         _loc5_.addArmature(_loc4_.buildArmature(param1));
         _loc5_.GodAndPlay(param1,param2);
         var _loc6_:GameObject = new GameObject();
         _loc6_.addComponent(_loc5_);
         _loc6_.setPosition(param3);
         _loc6_.Awake();
         _loc6_.start();
         GameFrame.scene.addChild(_loc6_);
         return _loc6_;
      }
      
      private function addBuff() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Array = [0,5000701,5000701,5000701,5000701,5000701];
         if(this.manConfig.custom && this.manConfig.custom.buffs)
         {
            _loc1_ = this.manConfig.custom.buffs;
         }
         _loc2_ = 0;
         while(_loc2_ < this._balls.length)
         {
            BuffManager.getIns().createBuffs(_loc1_[this._balls[_loc2_]],this,this);
            _loc2_++;
         }
      }
      
      private function addBallByAc(param1:String) : void
      {
         switch(param1)
         {
            case "attack1":
               this._balls.push(1);
               break;
            case "attack2":
               this._balls.push(2);
               break;
            case "attack3":
            case "protect":
               this._balls.push(3);
               this._balls.push(4);
               break;
            case "attack4":
               this._balls.push(5);
         }
         if(this._balls.length > 5)
         {
            this._balls.length = 5;
         }
         GameFrame.stage.dispatchEvent(new GameEvent("event_chiguo_addBall",this._balls));
      }
      
      private function isFull() : Boolean
      {
         trace("this._balls=" + this._balls);
         return this._balls.length >= 5;
      }
      
      override public function isChangeActionState() : String
      {
         return this._currChangeAc;
      }
   }
}

