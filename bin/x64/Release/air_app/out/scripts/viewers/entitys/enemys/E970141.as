package viewers.entitys.enemys
{
   import com.wdcgame.engine.animation.DragonBoneAnimator;
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.entitys.CharEntity;
   import com.wdcgame.engine.model.ManConfigVO;
   import com.wdcgame.engine.model.ManResourceVO;
   import com.wdcgame.engine.model.buff.BuffManager;
   import com.wdcgame.engine.model.buff.BuffVO;
   import com.wdcgame.utils.SimpleTextLog;
   import com.wdcgame.utils.Vector2D;
   import dragonBones.factories.NativeFactory;
   import flash.geom.Rectangle;
   import models.managers.CommandModelManager;
   import models.vo.UserVO;
   import prefabs.scripts.MonsterEntity;
   
   public class E970141 extends MonsterEntity
   {
      
      private var smokeGameObject:GameObject;
      
      private var _time:Number;
      
      private var _skill3DamageHPTime:Number;
      
      private var _frame:int;
      
      private var _targets:Array;
      
      private var _skill5Time:Number;
      
      private var _skill5_1s:Array;
      
      private var skill3DamageHP:Array = [];
      
      public function E970141(param1:Boolean, param2:ManConfigVO, param3:ManResourceVO, param4:Boolean, param5:Boolean, param6:int)
      {
         super(param1,param2,param3,param4,param5,param6);
      }
      
      override public function Awake() : void
      {
         var _loc3_:int = 0;
         var _loc1_:Array = null;
         super.Awake();
         this.clearSmoke();
         var _loc2_:Array = this.manConfig.custom.skill3DamageHP.split(";");
         _loc3_ = 0;
         while(_loc3_ < _loc2_.length)
         {
            _loc1_ = _loc2_[_loc3_].split("-");
            skill3DamageHP.push(_loc1_);
            _loc3_++;
         }
         this.smokeGameObject = GameObject.FindGameObjectByName("烟尘");
      }
      
      override public function ToAttack(param1:String, param2:String = null) : void
      {
         super.ToAttack(param1,param2);
         SimpleTextLog.getIns().log2("ac=" + param1);
         if(CurrentState == "skill3")
         {
            this._time = 0;
            this._frame = 0;
            this._skill3DamageHPTime = 0;
            this.smokeGameObject.active = true;
            this.smokeGameObject.alpha = 0;
         }
      }
      
      private function clearSmoke() : void
      {
         this._time = 0;
         this._frame = 0;
         this._skill3DamageHPTime = 0;
         var _loc1_:Array = this.manConfig.custom.skill3RemoveBuffId.split(";");
         BuffManager.getIns().removeEntityBuffByBuffId(this,_loc1_);
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         var _loc16_:Number = NaN;
         var _loc18_:int = 0;
         var _loc15_:Number = NaN;
         var _loc9_:Number = NaN;
         var _loc14_:GameObject = null;
         var _loc7_:Vector.<GameObject> = undefined;
         var _loc12_:int = 0;
         var _loc6_:CharEntity = null;
         var _loc13_:Number = NaN;
         var _loc19_:Number = NaN;
         var _loc3_:BuffVO = null;
         var _loc11_:int = 0;
         var _loc5_:String = null;
         var _loc10_:DragonBoneAnimator = null;
         var _loc2_:NativeFactory = null;
         var _loc17_:int = 0;
         var _loc4_:GameObject = null;
         var _loc8_:int = 0;
         _loc11_ = 0;
         super.doInAdvance(param1);
         this._time += param1;
         this._skill3DamageHPTime += param1;
         this._frame++;
         if(this.CurrentState == "skill3" && this.smokeGameObject && this._frame > 10)
         {
            this._frame = 0;
            _loc16_ = this._time / 11 + 0.1;
            if(_loc16_ > 1)
            {
               _loc16_ = 1;
            }
            this.smokeGameObject.alpha = _loc16_;
         }
         if(this._time > 20 && this.smokeGameObject)
         {
            this.clearSmoke();
            this.smokeGameObject.active = false;
         }
         else if(this.smokeGameObject && this.smokeGameObject.active)
         {
            if(this._skill3DamageHPTime > 1)
            {
               this._skill3DamageHPTime -= 1;
               _loc18_ = 0;
               while(_loc18_ < this.skill3DamageHP.length)
               {
                  _loc15_ = Number(this.skill3DamageHP[_loc18_][0]);
                  _loc9_ = Number(this.skill3DamageHP[_loc18_][1]);
                  if(_loc15_ > this.smokeGameObject.alpha)
                  {
                     _loc7_ = GameFrame.battleModelManager.getManNoMeCamp(this.userVo.campId,hasNoHideEffect());
                     _loc12_ = 0;
                     while(_loc12_ < _loc7_.length)
                     {
                        _loc14_ = _loc7_[_loc12_];
                        if(_loc14_)
                        {
                           _loc6_ = _loc14_.getComponent(CharEntity) as CharEntity;
                           if(_loc6_)
                           {
                              _loc13_ = _loc6_.userVo.allhpMax * _loc9_;
                              _loc6_.onDamage(-_loc13_);
                              CommandModelManager.showAddHpNumber(_loc6_,-_loc13_,_loc6_.userVo.configVo.bleedOffset);
                           }
                        }
                        _loc12_++;
                     }
                     break;
                  }
                  _loc18_++;
               }
            }
         }
         if(CurrentState == "skill3")
         {
            if(this._animator.currentFrame >= 5)
            {
               _loc19_ = Number(this.manConfig.custom.skill3BuffId);
               _loc3_ = BuffManager.getIns().getEntityBuffByBuffConfigId(this,_loc19_);
               if(!_loc3_)
               {
                  this.ToIdle();
                  this.ToAttack("attack2");
               }
            }
         }
         if(!this._targets && CurrentState == "skill5")
         {
            this._targets = [];
            this._skill5_1s = [];
            this.getTarget();
            _loc11_ = 0;
            this._skill5Time = 2;
            while(_loc11_ < this._targets.length)
            {
               BuffManager.getIns().createBuffs(5024601,this.gameObject,this._targets[_loc11_].getComponent(CharEntity) as CharEntity);
               _loc5_ = "skill5_1";
               if(this._manRes.ArmatureNames.indexOf(_loc5_) > -1)
               {
                  _loc10_ = new DragonBoneAnimator();
                  _loc2_ = this._manRes.DragonFactorys[0];
                  _loc17_ = 0;
                  while(_loc17_ < this._manRes.ArmatureDragonArr.length)
                  {
                     if(this._manRes.ArmatureDragonArr[_loc17_].indexOf(_loc5_) > -1)
                     {
                        _loc2_ = _manRes.ArmatureDragonArr[_loc17_][0];
                        break;
                     }
                     _loc17_++;
                  }
                  _loc10_.addArmature(_loc2_.buildArmature(_loc5_));
                  _loc10_.GodAndPlay(_loc5_,1);
                  _loc4_ = new GameObject();
                  _loc4_.addComponent(_loc10_);
                  _loc4_.Position = new Vector2D(this._targets[_loc11_].Position.clone());
                  _loc4_.Awake();
                  _loc4_.start();
                  GameFrame.scene.addChild(_loc4_);
                  this._skill5_1s.push(_loc4_);
               }
               _loc11_++;
            }
         }
         if(isNaN(this._skill5Time) == false)
         {
            this._skill5Time -= param1;
            if(this._skill5_1s && this._targets && this._skill5_1s.length == this._targets.length)
            {
               _loc8_ = 0;
               while(_loc8_ < this._skill5_1s.length)
               {
                  this._skill5_1s[_loc8_].setPosition(this._targets[_loc8_].Position.clone());
                  _loc8_++;
               }
            }
            if(this._skill5Time <= 0)
            {
               _loc11_ = 0;
               while(_loc11_ < this._targets.length)
               {
                  BuffManager.getIns().createBuffs(5024701,this.gameObject,this._targets[_loc11_].getComponent(CharEntity) as CharEntity);
                  this.checkDamageOtherPlayer(this._targets[_loc11_],this._targets[_loc11_].Position.clone());
                  GameObject(this._skill5_1s[_loc11_]).FlagDelete();
                  _loc11_++;
               }
               this._skill5Time = NaN;
               this._targets = null;
            }
         }
      }
      
      private function checkDamageOtherPlayer(param1:GameObject, param2:Vector2D) : void
      {
         var _loc4_:GameObject = null;
         var _loc8_:int = 0;
         var _loc6_:Rectangle = null;
         var _loc5_:CharEntity = null;
         var _loc3_:Rectangle = new Rectangle(-260,-800,520,1600);
         var _loc7_:Vector.<GameObject> = GameFrame.battleModelManager.getManNoMeCamp(this.userVo.campId,hasNoHideEffect());
         _loc8_ = 0;
         while(_loc8_ < _loc7_.length)
         {
            _loc4_ = _loc7_[_loc8_];
            if(_loc4_ != param1)
            {
               if(_loc4_.tags.indexOf("man") > -1)
               {
                  _loc6_ = new Rectangle(param2.x + _loc3_.x,param2.y + _loc3_.y,_loc3_.width,_loc3_.height);
                  if(_loc6_.contains(_loc4_.Position.x,_loc4_.Position.y))
                  {
                     SimpleTextLog.getIns().log2("碰到其它人他");
                     _loc5_ = _loc4_.getComponent(CharEntity) as CharEntity;
                     if(_loc5_ && _loc5_.isWudi() == false)
                     {
                        BuffManager.getIns().createBuffs(5024801,this.gameObject,_loc5_);
                     }
                  }
               }
            }
            _loc8_++;
         }
      }
      
      private function getTarget() : void
      {
         var _loc1_:GameObject = null;
         var _loc4_:int = 0;
         var _loc2_:UserVO = null;
         var _loc3_:BuffVO = null;
         if(GameFrame.battleModelManager.levelInfo)
         {
            _loc4_ = 0;
            while(_loc4_ < GameFrame.battleModelManager.levelInfo.users.length)
            {
               _loc2_ = UserVO(GameFrame.battleModelManager.levelInfo.users[_loc4_]);
               if(_loc2_ && _loc2_.isDie == false && _loc2_.isNotJoinBattle == false)
               {
                  _loc1_ = GameFrame.battleModelManager.getEntityByUserVo(_loc2_);
                  if(_loc1_)
                  {
                     _loc3_ = BuffManager.getIns().getEntityBuffByBuffConfigId(_loc1_.getComponent(CharEntity) as CharEntity,99002701);
                     if(_loc3_ && _loc3_.childrens && _loc3_.childrens.length >= 3)
                     {
                        this._targets.push(_loc1_);
                     }
                     BuffManager.getIns().removeEntityBuffByBuffId(_loc1_.getComponent(CharEntity) as CharEntity,[99002701]);
                  }
               }
               _loc4_++;
            }
         }
      }
   }
}

