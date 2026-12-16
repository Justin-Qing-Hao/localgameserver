package prefabs.scripts.roles
{
   import com.wdcgame.engine.actions.man.SkillEntity;
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.entitys.EntityBase;
   import com.wdcgame.engine.entitys.controls.skill.SkillControl;
   import com.wdcgame.engine.model.AttackInfoVO;
   import com.wdcgame.engine.model.DamageInfoParam;
   import com.wdcgame.engine.model.ManConfigVO;
   import com.wdcgame.engine.model.ManResourceVO;
   import com.wdcgame.engine.model.RoleConfigVO;
   import com.wdcgame.engine.model.SkillConfigVO;
   import com.wdcgame.engine.model.SkillParam;
   import com.wdcgame.engine.model.buff.BuffManager;
   import com.wdcgame.engine.model.buff.BuffVO;
   import com.wdcgame.engine.model.proxy.SkillProxy;
   import com.wdcgame.engine.phys.RigidBody;
   import com.wdcgame.engine.textures.Texture;
   import com.wdcgame.engine.ui.Camera2;
   import com.wdcgame.utils.MathUtils;
   import com.wdcgame.utils.SimpleTextLog;
   import com.wdcgame.utils.Vector2D;
   import flash.geom.Matrix;
   import flash.geom.Rectangle;
   import models.CheatVO;
   import models.configs.CommonConfig;
   import models.managers.BattleModelManager;
   import models.proxys.SecretSkillConfigProxy;
   import prefabs.controls.DamageControl;
   import prefabs.controls.ManFrameControl;
   import prefabs.scripts.ManEntity;
   
   public class Lv extends ManEntity
   {
      
      private var _skillParam2:SkillParam;
      
      private var _D:Boolean = false;
      
      private var _skill12PressKey:String;
      
      private var _manFrameControl:ManFrameControl;
      
      private var _skill12Rotation:int;
      
      private var _prevSkill:SkillParam;
      
      private var _using12:Boolean;
      
      private var _skc12:SkillConfigVO;
      
      private var _delayFrame:int;
      
      private var _using10:Boolean;
      
      private var _skill12CurrTime:Number;
      
      private var _skill12Scale:Number = 0;
      
      private var _skill9Custom:Object;
      
      private var _jinLongCount:int;
      
      private var _isXP1:Boolean;
      
      private var _delBuffs:Array = [];
      
      public function Lv(param1:Boolean, param2:ManConfigVO, param3:ManResourceVO, param4:Boolean, param5:Boolean, param6:int)
      {
         super(param1,param2,param3,param4,param5,param6);
      }
      
      override public function Awake() : void
      {
         super.Awake();
         _manFrameControl = this.gameObject.getComponent(ManFrameControl) as ManFrameControl;
         var _loc1_:SkillConfigVO = getSkillConfigVoByAnimationName("skill10");
         if(_loc1_)
         {
            this.userVo.getSkillConfigByID(_loc1_.id).enabled = true;
         }
         _loc1_ = getSkillConfigVoByAnimationName("skill12");
         if(_loc1_)
         {
            this.userVo.getSkillConfigByID(_loc1_.id).enabled = true;
         }
      }
      
      override public function ToAttack(param1:String, param2:String = null) : void
      {
         var _loc6_:String = null;
         var _loc3_:Vector2D = null;
         var _loc4_:String = null;
         var _loc5_:GameObject = null;
         _loc6_ = getRealSkillAc(param1);
         if(_loc6_ == "skill2")
         {
            _loc3_ = isInSkill2;
            if(_loc3_)
            {
               _loc3_.y += 40;
               if(this.GetPosition().x < _loc3_.x)
               {
                  _loc3_.x -= 2;
               }
               this.gameObject.setPosition(_loc3_);
               removeHide(true);
               return;
            }
         }
         if(_loc6_ == "skill7")
         {
            if(buff_hide)
            {
               return;
            }
         }
         if(_loc6_ == "skill12")
         {
            _skill12PressKey = param1;
         }
         if(param1 == "skillXp")
         {
            _loc4_ = this.userVo.Id + "_" + "5_+skillid=" + getSkillByAc("skill3").id + "_null";
            _loc5_ = GameObject.FindGameObjectByName(_loc4_);
            if(_loc5_)
            {
               _loc5_.Destroy();
            }
         }
         super.ToAttack(param1,param2);
      }
      
      override public function toAttack(param1:String, param2:SkillConfigVO) : void
      {
         var _loc8_:String = null;
         var _loc10_:Vector.<BuffVO> = undefined;
         var _loc4_:Array = null;
         var _loc11_:int = 0;
         var _loc7_:Object = null;
         var _loc3_:int = 0;
         var _loc9_:Object = null;
         var _loc5_:CheatVO = null;
         _skill12CurrTime = 0;
         super.toAttack(param1,param2);
         if(CurrentState == "skill9")
         {
            this._skill9Custom = JSON.parse(JSON.stringify(param2.custom));
         }
         else if(CurrentState == "skill10")
         {
            this._using10 = true;
            this._delayFrame = 5;
            this.userVo.getSkillConfigByID(getSkillConfigVoByAnimationName("skill10").id).enabled = false;
         }
         if(CurrentState == "skillXp1" || CurrentState == "skillXp2")
         {
            param2 = this.getSkillByAc("skill7");
            if(param2)
            {
               param2 = this.userVo.getSkillConfigByID(param2.id);
               _loc8_ = param2.level + "";
               if(_loc8_.length < 2)
               {
                  _loc8_ = "0" + _loc8_;
               }
               _loc10_ = BuffManager.getIns().getEntityBuffs(this);
               for each(var _loc6_:BuffVO in _loc10_)
               {
                  if(_loc6_.config.id == int("80005" + _loc8_))
                  {
                     _loc6_.Destroy();
                  }
                  else if(_loc6_.config.id == 21000501)
                  {
                     _loc6_.Destroy();
                  }
                  else if(_loc6_.config.id == 6001601)
                  {
                     _loc6_.Destroy();
                  }
               }
            }
            _isXP1 = true;
         }
         else if(CurrentState == "skill12")
         {
            _loc4_ = this.userVo.getSecretSkillBySkillId(param2.id);
            if(_loc4_)
            {
               _loc11_ = 0;
               while(_loc11_ < _loc4_.length)
               {
                  _loc7_ = _loc4_[_loc11_];
                  _loc3_ = int(_loc7_.id);
                  _loc9_ = SecretSkillConfigProxy.getConfigById(_loc3_,false);
                  if(_loc9_)
                  {
                     _loc5_ = new CheatVO();
                     _loc5_.build(_loc9_,_loc7_.level,param2.getRealLevel());
                     if(_loc5_.custom && _loc5_.custom.timeScale > 0)
                     {
                        _skill12Scale = _loc5_.custom.timeScale;
                        this._animator.timeScale = 1 + _skill12Scale;
                        break;
                     }
                  }
                  _loc11_++;
               }
            }
         }
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         var _loc4_:Boolean = false;
         var _loc15_:Matrix = null;
         var _loc13_:Texture = null;
         var _loc7_:Boolean = false;
         var _loc5_:Boolean = false;
         var _loc11_:Boolean = false;
         var _loc14_:Boolean = false;
         var _loc2_:SkillConfigVO = null;
         var _loc16_:String = null;
         var _loc8_:GameObject = null;
         var _loc3_:int = 0;
         var _loc12_:Vector.<SkillEntity> = undefined;
         var _loc9_:int = 0;
         var _loc10_:GameObject = null;
         super.doInAdvance(param1);
         if(buff_hide)
         {
            _loc4_ = GameFrame.battleModelManager.getManInDist(this.gameObject,100,this.hasNoHideEffect()).length > 0;
            if(_loc4_)
            {
               buff_hide.advanceTime(param1);
            }
         }
         if(CurrentState == "skillXp2" && _D == false)
         {
            _D = true;
            _loc15_ = new Matrix();
            _loc15_.ty = 200;
            _loc15_.tx = 100;
            _loc13_ = manRes.getTextureByName("effect_Xp_2_20000");
            _loc13_.bd.fillRect(_loc13_.bd.rect,0);
            _loc13_.bd.draw(this.gameObject.Display,_loc15_);
         }
         if(this._isXP1 && CurrentState != "skillXp1")
         {
            this._isXP1 = false;
            this._jinLongCount = 0;
            for each(var _loc6_:BuffVO in _delBuffs)
            {
               _loc6_.Destroy();
            }
            _delBuffs.length = 0;
         }
         if(this.isInSkill12())
         {
            if(_manFrameControl)
            {
               _loc7_ = _manFrameControl.getKeyW();
               _loc5_ = _manFrameControl.getKeyS();
               _loc11_ = _manFrameControl.getKeyA();
               _loc14_ = _manFrameControl.getKeyD();
            }
            _loc2_ = getSkillConfigVoByAnimationName("skill12");
            _loc16_ = this.userVo.Id + "_" + 2 + "_+skillid=" + _loc2_.id.toString() + "_skill12_8";
            _loc8_ = GameObject.FindGameObjectByName(_loc16_);
            _loc3_ = getAng(_loc7_,_loc5_,_loc11_,_loc14_);
            _loc8_.rotation = _loc3_;
            switchDir(_loc3_);
            if(this.isHide && this.gameObject.visible == false)
            {
               _loc12_ = SkillEntity.getByParents(this);
               _loc9_ = 0;
               while(_loc9_ < _loc12_.length)
               {
                  _loc10_ = _loc12_[_loc9_].ga;
                  if(_loc10_ && _loc10_.deleted == false)
                  {
                     _loc10_.visible = false;
                  }
                  _loc9_++;
               }
               _loc12_.length = 0;
            }
         }
         else
         {
            this._skill12Scale = 0;
            this._animator.timeScale = 1;
         }
         if(this._delayFrame > 0)
         {
            _delayFrame = _delayFrame - 1;
         }
         if(this._using12 && this._delayFrame <= 0 && (this._onGround || this.isFly || 1))
         {
            this._using12 = false;
            this._skc12.enabled = true;
            this.userVo.getSkillConfigByID(_skc12.id).enabled = true;
         }
         if(this._using10 && this._delayFrame <= 0 && (this._onGround || this.isFly || 1))
         {
            this._using10 = false;
            this.userVo.getSkillConfigByID(getSkillConfigVoByAnimationName("skill10").id).enabled = true;
         }
      }
      
      private function switchDir(param1:int) : void
      {
         var _loc2_:Vector2D = this.GetDirection();
         if(param1 < 270 && param1 > 90)
         {
            if(_loc2_.x == 1)
            {
               _loc2_.x = -1;
               this.SetDirection(_loc2_);
            }
         }
         else if(!(param1 == 270 || param1 == 90))
         {
            if(_loc2_.x == -1)
            {
               _loc2_.x = 1;
               this.SetDirection(_loc2_);
            }
         }
      }
      
      private function getAng(param1:Boolean, param2:Boolean, param3:Boolean, param4:Boolean) : int
      {
         var _loc5_:int = this.GetDirection().x;
         var _loc6_:int = 0;
         if(param4 && param1)
         {
            _loc6_ = 315;
         }
         else if(param4 && param2)
         {
            _loc6_ = 45;
         }
         else if(param3 && param1)
         {
            _loc6_ = 225;
         }
         else if(param3 && param2)
         {
            _loc6_ = 135;
         }
         else if(param3)
         {
            _loc6_ = 180;
         }
         else if(param4)
         {
            _loc6_ = 0;
         }
         else if(param1)
         {
            _loc6_ = 270;
         }
         else if(param2)
         {
            _loc6_ = 90;
         }
         else if(!param3 && !param4 && !param2 && !param1)
         {
            if(_loc5_ == -1)
            {
               _loc6_ = 180;
            }
         }
         return _loc6_;
      }
      
      override public function onAttacked(param1:SkillParam, param2:EntityBase, param3:AttackInfoVO) : void
      {
         var _loc5_:Vector2D = null;
         var _loc4_:Vector2D = null;
         super.onAttacked(param1,param2,param3);
         if(this.userVo.isRobot)
         {
            isInSkill2;
            if(param1.skillConfig == _skillParam2.skillConfig)
            {
               if(param2.userVo)
               {
                  if(RoleConfigVO(param2.userVo.configVo))
                  {
                     if(RoleConfigVO(param2.userVo.configVo).actType)
                     {
                        if(RoleConfigVO(param2.userVo.configVo).actType.indexOf(param1.skillConfig.actType) != -1)
                        {
                           return;
                        }
                     }
                  }
               }
               _loc5_ = param2.GetPosition().clone();
               if(_loc5_)
               {
                  _loc4_ = this.gameObject.Direction.clone();
                  _loc4_ = _loc4_.multiply(-1);
                  this.gameObject.SetDirection(_loc4_);
                  this.gameObject.setPosition(_loc5_);
               }
            }
         }
      }
      
      public function get isInSkill2() : Vector2D
      {
         var _loc5_:String = null;
         var _loc6_:SkillConfigVO = null;
         var _loc3_:Vector.<SkillParam> = undefined;
         var _loc7_:SkillParam = null;
         var _loc2_:DamageControl = null;
         var _loc4_:Vector2D = null;
         var _loc1_:Rectangle = null;
         if(!_skillParam2)
         {
            _loc6_ = getSkillConfigVoByAnimationName("skill2");
            _loc3_ = SkillProxy.BuildSKillParam(_loc6_);
            _skillParam2 = _loc7_ = _loc3_[1];
         }
         _loc7_ = _skillParam2;
         _loc5_ = this.userVo.Id + "_" + _loc7_.type + "_+skillid=" + _loc7_.skillConfig.id.toString() + "_effect_2_0";
         var _loc8_:GameObject = GameObject.FindGameObjectByName(_loc5_);
         if(_loc8_ && _loc8_.parentGameObject == this.gameObject)
         {
            _loc2_ = _loc8_.getComponent(DamageControl) as DamageControl;
            if(_loc2_)
            {
               _skillParam2 = _loc2_.getSkillParam();
               _loc8_.Destroy();
               _loc4_ = _loc8_.Position.clone();
               if(_loc8_.DirectionX > 0)
               {
                  _loc4_.x -= 30;
               }
               else if(_loc8_.DirectionX < 0)
               {
                  _loc4_.x += 30;
               }
               if(_loc4_.x >= this.GetPosition().x)
               {
                  _loc4_.x > this.GetPosition().x;
               }
               if(_loc4_.x < 40)
               {
                  _loc4_.x = 46;
               }
               _loc5_ = this.userVo.Id + "_" + _loc7_.type + "_+skillid=" + _loc7_.skillConfig.id.toString() + "_effect_2_1";
               _loc8_ = GameObject.FindGameObjectByName(_loc5_);
               if(_loc8_)
               {
                  _loc8_.Destroy();
               }
               if(!(this.userVo.isPk || this.userVo.isQc || this.userVo.isPvP || GameFrame.battleModelManager.getLvNoLimitPosition()))
               {
                  SimpleTextLog.getIns().log2("p1=" + _loc4_,Camera2.Ins.viewPort);
                  _loc1_ = Camera2.Ins.viewPort.clone();
                  _loc1_.x = Math.abs(_loc1_.x);
                  _loc1_.y = Math.abs(_loc1_.y);
                  if(_loc1_.contains(_loc4_.x,_loc4_.y))
                  {
                     return _loc4_;
                  }
                  _loc4_ = null;
                  SimpleTextLog.getIns().log2("p2=" + _loc4_,Camera2.Ins.viewPort);
               }
               return _loc4_;
            }
         }
         return null;
      }
      
      override public function HandKeyDown(param1:Vector2D, param2:Boolean, param3:Boolean, param4:Boolean, param5:Boolean, param6:Boolean, param7:Boolean, param8:Boolean, param9:Boolean, param10:Boolean, param11:Boolean, param12:Boolean, param13:Boolean) : void
      {
         if(buff_hide)
         {
            param2 = false;
         }
         super.HandKeyDown(param1,param2,param3,param4,param5,param6,param7,param8,param9,param10,param11,param12,param13);
      }
      
      override protected function AnimatorPlay(param1:String) : void
      {
         var _loc2_:Boolean = false;
         if(isHide)
         {
            _loc2_ = _buff_hides.length == 0;
            if(param1 != "runNormal")
            {
               if(param1 != "walk" && param1 != "idle" && param1 != "hurtStand" && param1 != "jumpNormal" && param1 != "jumpDown" && param1 != "skill11" && param1 != "skill12")
               {
                  removeHide();
               }
            }
            else if(_loc2_)
            {
               removeHide();
            }
            if(param1 == "walk" || param1 == "idle")
            {
               param1 += "_1";
            }
            else if(param1 == "hurtStand")
            {
               if(buff_hide)
               {
                  buff_hide.nowTime += 2;
               }
            }
         }
         super.AnimatorPlay(param1);
      }
      
      override protected function onRobatToWalk(param1:Boolean) : Boolean
      {
         super.onRobatToWalk(param1);
         if(buff_hide)
         {
            param1 = false;
         }
         return param1;
      }
      
      override public function delBuffVo(param1:BuffVO) : void
      {
         var _loc4_:Array = null;
         var _loc3_:String = null;
         var _loc5_:Vector.<BuffVO> = undefined;
         super.delBuffVo(param1);
         if(this.deleted)
         {
            return;
         }
         if(param1.type == 51)
         {
            _loc4_ = String(param1.config.id).split("");
            _loc3_ = _loc4_[_loc4_.length - 2] + "" + _loc4_[_loc4_.length - 1];
            _loc5_ = BuffManager.getIns().getEntityBuffs(this);
            for each(var _loc2_:BuffVO in _loc5_)
            {
               if(_loc2_.config.id == int("80005" + _loc3_))
               {
                  _loc2_.Destroy();
               }
               else if(_loc2_.config.id == 21000501)
               {
                  _loc2_.Destroy();
               }
               else if(_loc2_.config.id == 6001601)
               {
                  _loc2_.Destroy();
               }
               else if(_loc2_.config.id == int("210099" + _loc3_))
               {
                  _loc2_.Destroy();
               }
            }
            _loc5_ = null;
            if(CurrentState == "idle")
            {
               ToPlayWalk();
               ToPlayIdle();
            }
            else if(CurrentState == "walk")
            {
               ToPlayIdle();
               ToPlayWalk();
            }
         }
      }
      
      override public function HandSkillKeyUp(param1:Boolean, param2:Boolean, param3:Boolean, param4:Boolean, param5:Boolean) : void
      {
         super.HandSkillKeyUp(param1,param2,param3,param4,param5);
         var _loc6_:String = _skill12PressKey;
         if(_loc6_ == "skill1" && param1 || _loc6_ == "skill2" && param2 || _loc6_ == "skill3" && param3 || _loc6_ == "skill4" && param4 || _loc6_ == "skill5" && param5)
         {
            if(CurrentState == "skill12")
            {
               toSkill12(this._animator.currentFrame);
            }
         }
      }
      
      private function toSkill12(param1:int) : void
      {
         var _loc12_:int = 0;
         var _loc13_:GameObject = null;
         var _loc7_:SkillControl = null;
         var _loc8_:Boolean = false;
         var _loc4_:Boolean = false;
         var _loc15_:Boolean = false;
         var _loc19_:Boolean = false;
         var _loc3_:SkillConfigVO = null;
         var _loc22_:int = 0;
         var _loc14_:int = 0;
         var _loc6_:Number = NaN;
         addAddDamage();
         var _loc17_:Vector.<SkillEntity> = SkillEntity.getByParents(this);
         _loc12_ = 0;
         while(_loc12_ < _loc17_.length)
         {
            _loc13_ = _loc17_[_loc12_].ga;
            if(_loc13_ && _loc13_.name.indexOf("skill12_") > -1)
            {
               _loc7_ = _loc13_.getComponent(SkillControl) as SkillControl;
               if(_loc7_)
               {
                  _loc7_.ToTimeUp();
                  _loc13_.advanceTime(0);
               }
            }
            _loc12_++;
         }
         _loc17_.length = 0;
         this.body.enableGrav(false);
         if(_manFrameControl)
         {
            _loc8_ = _manFrameControl.getKeyW();
            _loc4_ = _manFrameControl.getKeyS();
            _loc15_ = _manFrameControl.getKeyA();
            _loc19_ = _manFrameControl.getKeyD();
         }
         var _loc2_:int = getAng(_loc8_,_loc4_,_loc15_,_loc19_);
         var _loc5_:String = "skill12_1";
         if(_loc2_ == 270)
         {
            _loc5_ = "skill12_2";
         }
         else if(_loc2_ == 90)
         {
            _loc5_ = "skill12_5";
         }
         else if(_loc2_ == 225 || _loc2_ == 315)
         {
            _loc5_ = "skill12_3";
         }
         else if(_loc2_ == 135 || _loc2_ == 45)
         {
            _loc5_ = "skill12_4";
         }
         var _loc21_:SkillConfigVO = getSkillConfigVo(_skill12PressKey);
         _loc22_ = 0;
         while(_loc22_ < _loc21_.subs.length)
         {
            if(_loc21_.subs[_loc22_].actionName == _loc5_)
            {
               _loc3_ = _loc21_.subs[_loc22_];
               break;
            }
            _loc22_++;
         }
         if(!_skc12)
         {
            _skc12 = getSkillConfigVoByAnimationName("skill12");
         }
         var _loc20_:String = this.userVo.Id + "_" + 2 + "_+skillid=" + _skc12.id.toString() + "_skill12_8";
         var _loc10_:GameObject = GameObject.FindGameObjectByName(_loc20_);
         if(_loc10_)
         {
            _loc10_.rotation = _loc2_;
         }
         this._skill12Rotation = _loc2_;
         switchDir(_loc2_);
         var _loc18_:int = 0;
         var _loc16_:Array = _skc12.custom.upSkillTime.split(";");
         _loc14_ = 0;
         while(_loc14_ < _loc16_.length)
         {
            if(param1 > int(_loc16_[_loc14_]))
            {
               _loc18_ = _loc14_ + 1;
            }
            _loc14_++;
         }
         var _loc11_:Number = _skc12.skillDefault + _skc12.custom.upSkillDefault * _loc18_;
         var _loc9_:Number = this.getSkill12Secret_add(13121001);
         if(_loc9_ > 0)
         {
            _loc6_ = _loc9_ * (param1 / 60);
            if(_loc6_ < 0)
            {
               _loc6_ = 0;
            }
            if(_loc6_ > _loc9_)
            {
               _loc6_ = _loc9_;
            }
            _loc11_ = _skc12.skillDefault + _loc6_;
         }
         _loc3_.skillDefault = _loc11_;
         _loc3_.parent = _loc21_;
         SimpleTextLog.getIns().log2("sub.skillDefault=",_loc3_.skillDefault);
         this.toAttack(_loc5_,_loc3_);
         this._using12 = true;
         this._delayFrame = 13;
         this._skc12.enabled = false;
         this.userVo.getSkillConfigByID(_skc12.id).enabled = false;
      }
      
      private function isInSkill12() : Boolean
      {
         return CurrentState == "skill12";
      }
      
      override public function releaseSkillParam(param1:SkillParam, param2:Vector2D, param3:Vector2D) : void
      {
         if(param1.shootAssetLink == "skill12_5")
         {
         }
         super.releaseSkillParam(param1,param2,param3);
      }
      
      override public function OnCreateSkill(param1:GameObject, param2:RigidBody, param3:SkillParam) : void
      {
         var _loc4_:Vector2D = null;
         if(param3.shootAssetLink == "effect_Xp_2")
         {
            playSound("effect_Xp_2");
         }
         if(this._prevSkill && this._prevSkill.shootAssetLink == "skill12_5" && param3.type == 5)
         {
            _loc4_ = param1.maxVelocity;
            _loc4_.angle = MathUtils.jiaoDu2Hudu(this._skill12Rotation);
            _loc4_.x = int(_loc4_.x);
            _loc4_.y = int(_loc4_.y);
            param1.setMaxVelocity(_loc4_);
         }
         if(this.isHide && this.gameObject.visible == false)
         {
            param1.visible = false;
         }
         this._prevSkill = param3;
         super.OnCreateSkill(param1,param2,param3);
      }
      
      override protected function onAnimationPlayCompleteAfter() : void
      {
         var _loc2_:String = CurrentState;
         var _loc1_:int = 0;
         if(_loc2_ == "skill12")
         {
            _loc1_ = this._animator.currentFrame;
         }
         super.onAnimationPlayCompleteAfter();
         if(_loc2_ == "skill12")
         {
            this.toSkill12(_loc1_);
         }
      }
      
      override public function breakAction(param1:Object, param2:SkillConfigVO, param3:String) : void
      {
         var _loc7_:Boolean = false;
         var _loc4_:Vector.<SkillEntity> = undefined;
         var _loc6_:int = 0;
         var _loc8_:GameObject = null;
         var _loc5_:SkillControl = null;
         if(param2)
         {
            _loc7_ = param2.enabled;
            if(_loc7_)
            {
               _loc7_ = getMpEnough(param2);
            }
            if(_loc7_)
            {
               _loc7_ = getCdEnough(param2);
            }
            if(_loc7_)
            {
               _loc7_ = param2.getHasClosed(BattleModelManager.getIns().levelInfo.Config.closeSkills) == false;
            }
            if(_loc7_)
            {
               _loc7_ = this.getHPEnough(param2);
               if(!_loc7_)
               {
                  SimpleTextLog.getIns().log2(this.gameObject.name + "血量不足");
               }
            }
            if(!_loc7_)
            {
               SimpleTextLog.getIns().log2(this.gameObject.name + "canUse=false");
               return;
            }
         }
         super.breakAction(param1,param2,param3);
         if(param1 == "skill12_1" || param1 == "skill12_2" || param1 == "skill12_3" || param1 == "skill12_4" || param1 == "skill12_5")
         {
            _loc4_ = SkillEntity.getByParents(this);
            _loc6_ = 0;
            while(_loc6_ < _loc4_.length)
            {
               _loc8_ = _loc4_[_loc6_].ga;
               if(_loc8_)
               {
                  _loc5_ = _loc8_.getComponent(SkillControl) as SkillControl;
                  if(!(_loc5_ && _loc5_.skill && _loc5_.skill.skillConfig && _loc5_.skill.skillConfig.isWing))
                  {
                     if(_loc5_)
                     {
                        _loc5_.ToTimeUp();
                        _loc8_.advanceTime(0);
                     }
                  }
               }
               _loc6_++;
            }
            _loc4_.length = 0;
            this.body.enableGrav(true);
         }
      }
      
      private function getSkill12Secret_add(param1:Number) : Number
      {
         var _loc9_:int = 0;
         var _loc6_:Object = null;
         var _loc2_:int = 0;
         var _loc7_:Object = null;
         var _loc5_:Object = null;
         var _loc4_:Object = null;
         var _loc8_:int = this.getSkillByAc("skill12").id;
         var _loc3_:Array = this.userVo.getSecretSkillBySkillId(_loc8_) || [];
         _loc9_ = 0;
         while(_loc9_ < _loc3_.length)
         {
            _loc6_ = _loc3_[_loc9_];
            _loc2_ = int(_loc6_.id);
            if(_loc2_ == param1)
            {
               _loc7_ = SecretSkillConfigProxy.getConfigById(_loc2_,false);
               if(_loc7_)
               {
                  if(_loc7_.custom && _loc7_.custom != "")
                  {
                     _loc5_ = JSON.parse(_loc7_.custom);
                     _loc4_ = _loc5_.s;
                     if(_loc4_.hasOwnProperty("m"))
                     {
                        return _loc4_.m;
                     }
                  }
               }
            }
            _loc9_++;
         }
         return 0;
      }
      
      override public function onSanBi(param1:EntityBase) : void
      {
         var _loc7_:int = 0;
         var _loc6_:int = 0;
         var _loc4_:int = 0;
         var _loc3_:BuffVO = null;
         super.onSanBi(param1);
         var _loc2_:SkillConfigVO = this.getSkillByAc("skill9");
         if(!_loc2_)
         {
            return;
         }
         _loc2_ = this.userVo.getSkillConfigByID(_loc2_.id);
         if(!this._skill9Custom)
         {
            this._skill9Custom = JSON.parse(JSON.stringify(_loc2_.custom));
         }
         var _loc5_:Boolean = Boolean(BuffManager.getIns().getEntityBuffByBuffConfigId(this,_skill9Custom.sbBuff));
         if(_loc5_)
         {
            if(this._skill9Custom.addBuffMax > 0)
            {
               this._skill9Custom.addBuffMax--;
               _loc7_ = _loc2_.getRealLevel();
               if(_loc7_ >= CommonConfig.maxSkillLevel)
               {
                  _loc7_ = CommonConfig.maxSkillLevel;
               }
               _loc6_ = 0;
               while(_loc6_ < this._skill9Custom.addBuffs.length)
               {
                  _loc4_ = this._skill9Custom.addBuffs[_loc6_] * 100 + int((_loc7_ - 1) / this._skill9Custom.buffInter[_loc6_]) + 1;
                  BuffManager.getIns().createBuffs(_loc4_,this,this);
                  _loc3_ = BuffManager.getIns().getEntityBuffByBuffConfigId(this,_loc4_);
                  _delBuffs.push(_loc3_);
                  _loc6_++;
               }
               this._jinLongCount++;
            }
         }
      }
      
      override public function OnCalDamageAfterBySelf(param1:DamageInfoParam, param2:SkillParam) : void
      {
         var _loc3_:Number = NaN;
         var _loc4_:Number = NaN;
         var _loc5_:Number = NaN;
         var _loc6_:Number = NaN;
         super.OnCalDamageAfterBySelf(param1,param2);
         if(param2.skillConfig.id == 1203110 && this._skill9Custom)
         {
            _loc3_ = Number(this._skill9Custom.A || 1);
            _loc4_ = Number(this._skill9Custom.S || 1);
            _loc5_ = this._jinLongCount;
            _loc5_ = Math.min(99,_loc5_);
            _loc6_ = _loc3_ * (_loc5_ / (1 + _loc5_ / _loc4_));
            SimpleTextLog.getIns().log2("独立乘区：A=" + _loc3_ + ",S=" + _loc4_ + ",N=" + _loc5_ + ",add=" + _loc6_);
            param1.value *= 1 + _loc6_;
         }
      }
   }
}

