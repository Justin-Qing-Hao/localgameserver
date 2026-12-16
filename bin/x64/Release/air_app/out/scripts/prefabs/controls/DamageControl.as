package prefabs.controls
{
   import com.wdcgame.engine.actions.man.ActionState;
   import com.wdcgame.engine.animation.DelayedCall;
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.ComponentBase;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.entitys.CharEntity;
   import com.wdcgame.engine.entitys.EntityBase;
   import com.wdcgame.engine.error.NullError;
   import com.wdcgame.engine.managers.ResourceManager;
   import com.wdcgame.engine.managers.SkillModelManager;
   import com.wdcgame.engine.model.AttackInfoVO;
   import com.wdcgame.engine.model.Collision2D;
   import com.wdcgame.engine.model.DamageInfoParam;
   import com.wdcgame.engine.model.ManConfigVO;
   import com.wdcgame.engine.model.SkillParam;
   import com.wdcgame.engine.model.UserVOBase;
   import com.wdcgame.engine.model.buff.BuffConfigVO;
   import com.wdcgame.engine.model.buff.BuffManager;
   import com.wdcgame.engine.model.buff.BuffVO;
   import com.wdcgame.engine.phys.RigidBody;
   import com.wdcgame.engine.ui.Camera2;
   import com.wdcgame.frame.ApplicationFacade;
   import com.wdcgame.utils.SimpleTextLog;
   import com.wdcgame.utils.Vector2D;
   import controllers.battle.qc.QCOnServerFrame;
   import flash.geom.Point;
   import localdiag.DamageTrace;
   import models.GameData;
   import models.configs.CommonConfig;
   import models.managers.BattleModelManager;
   import models.managers.CommandModelManager;
   import models.managers.MusicManager;
   import models.managers.UserModelManager;
   import models.vo.BattleLevelParam;
   import models.vo.FairyUserVO;
   import models.vo.PetUserVO;
   import models.vo.UserVO;
   import models.vo.WeaponSpiritUserVO;
   import prefabs.scripts.DamageControlItemHander;
   import prefabs.scripts.MagicWeaponEntity;
   import prefabs.scripts.ManEntity;
   import prefabs.scripts.WeaponSpiritEntity;
   import prefabs.scripts.YJDogEntity;
   import prefabs.scripts.roles.YJ;
   import prefabs.scripts.roles.Yy;
   import prefabs.scripts.roles.bjs.JianRuoPanShi;
   import prefabs.scripts.roles.wjs.WJ;
   import prefabs.scripts.roles.wjs.WJKuiLei;
   import prefabs.scripts.roles.wjs.WJzz;
   import prefabs.scripts.roles.yys.YyDogEntity;
   import viewers.container.BScene;
   import viewers.container.BattleMapBase;
   
   public class DamageControl extends ComponentBase
   {
      
      public static var _tempDamage:Number = 0;
      
      public static var kkkkk:int = 0;
      
      private var rigidbody:RigidBody;
      
      private var damage:Number;
      
      private var damageLittleReal:Number;
      
      private var skill:SkillParam;
      
      private var _attinfos:Vector.<AttackInfoVO> = new Vector.<AttackInfoVO>();
      
      private var _lastGetAddDamageTime:Number;
      
      private var _switchActionDelay:DelayedCall;
      
      private var _cbs:Array = [];
      
      public function DamageControl(param1:SkillParam, param2:Number)
      {
         super();
         this.skill = param1;
         this.damage = param2;
      }
      
      public function getSkillParam() : SkillParam
      {
         return skill;
      }
      
      public function get attinfos() : Vector.<AttackInfoVO>
      {
         return _attinfos;
      }
      
      override public function Awake() : void
      {
         super.Awake();
         this.updateEnabled = false;
         rigidbody = gameObject.getComponent(RigidBody) as RigidBody;
      }
      
      override public function OnCollisionEnter(param1:Collision2D) : void
      {
         super.OnCollisionEnter(param1);
         if(param1.body == this.rigidbody)
         {
            onHurt(param1,false);
         }
      }
      
      override public function OnSensorOnGoing(param1:Collision2D) : void
      {
         var at:EntityBase;
         var i:int;
         var cb2:Collision2D;
         var cb:Collision2D = param1;
         super.OnSensorOnGoing(cb);
         if(cb.body == this.rigidbody)
         {
            if(this._cbs.length > 0)
            {
               SimpleTextLog.getIns().log2("OnSensorOnGoing",QCOnServerFrame.cliCurrFrame);
            }
            at = cb.gameObject.parentGameObject.getComponent(EntityBase) as EntityBase;
            this._cbs.sort(function(param1:*, param2:*):int
            {
               var _loc4_:GameObject = param1.otherGameObject;
               var _loc3_:GameObject = param2.otherGameObject;
               return _loc4_.Id - _loc3_.Id;
            });
            i = 0;
            while(i < this._cbs.length)
            {
               cb2 = this._cbs[i];
               onHurt(cb2,false);
               i = i + 1;
            }
            this._cbs.length = 0;
            onHurt(cb,false);
         }
      }
      
      override public function OnSensorEnter(param1:Collision2D) : void
      {
         super.OnSensorEnter(param1);
         if(param1.body == this.rigidbody)
         {
            onHurt(param1,false);
         }
      }
      
      private function onHurt(param1:Collision2D, param2:Boolean) : void
      {
         var _loc20_:Array = null;
         var _loc41_:AttackInfoVO = null;
         var _loc97_:Boolean = false;
         var _loc38_:ManConfigVO = null;
         var _loc65_:CharEntity = null;
         var _loc8_:Boolean = false;
         var _loc116_:DamageInfoParam = null;
         var _loc21_:Number = NaN;
         var _loc95_:Number = NaN;
         var _loc75_:int = 0;
         var _loc14_:Number = NaN;
         var _loc105_:Number = NaN;
         var _loc55_:Number = NaN;
         var _loc135_:Array = null;
         var _loc59_:Array = null;
         var _loc25_:Number = NaN;
         var _loc22_:Number = NaN;
         _loc116_ = null;
         var _loc93_:Array = null;
         var _loc58_:int = 0;
         var _loc48_:Boolean = false;
         var _loc100_:Object = null;
         var _loc73_:Boolean = false;
         var _loc44_:Boolean = false;
         var _loc57_:Array = null;
         var _loc7_:Boolean = false;
         var _loc131_:Boolean = false;
         var _loc13_:Boolean = false;
         var _loc148_:Boolean = false;
         var _loc124_:GameObject = null;
         var _loc139_:CharEntity = null;
         var _loc60_:int = 0;
         var _loc101_:JianRuoPanShi = null;
         var _loc91_:Boolean = false;
         var _loc119_:Number = NaN;
         var _loc103_:Number = NaN;
         var _loc92_:Number = NaN;
         var _loc146_:Array = null;
         var _loc69_:int = 0;
         var _loc4_:CharEntity = null;
         var _loc88_:UserVOBase = null;
         var _loc11_:Boolean = false;
         var _loc149_:* = null;
         var _loc141_:Array = null;
         var _loc49_:GameObject = null;
         var _loc24_:CharEntity = null;
         var _loc110_:Vector.<BuffVO> = undefined;
         var _loc16_:int = 0;
         var _loc104_:BuffVO = null;
         var _loc121_:Boolean = false;
         var _loc26_:int = 0;
         var _loc17_:BuffVO = null;
         var _loc61_:Vector.<BuffVO> = undefined;
         var _loc128_:BuffVO = null;
         var _loc72_:int = 0;
         var _loc94_:Number = NaN;
         var _loc64_:Number = NaN;
         var _loc132_:BuffVO = null;
         var _loc5_:Boolean = false;
         _loc55_ = NaN;
         var _loc76_:Number = NaN;
         var _loc118_:Number = NaN;
         var _loc90_:AttackInfoVO = null;
         var _loc129_:GameObject = null;
         _loc90_ = null;
         _loc55_ = NaN;
         _loc76_ = NaN;
         _loc118_ = NaN;
         var _loc125_:CharEntity = null;
         _loc90_ = null;
         var _loc143_:PetUserVO = null;
         _loc55_ = NaN;
         _loc76_ = NaN;
         _loc118_ = NaN;
         _loc90_ = null;
         _loc129_ = null;
         _loc90_ = null;
         _loc76_ = NaN;
         _loc118_ = NaN;
         _loc90_ = null;
         _loc76_ = NaN;
         _loc118_ = NaN;
         _loc90_ = null;
         var _loc133_:BuffVO = null;
         _loc5_ = false;
         _loc76_ = NaN;
         _loc129_ = null;
         var _loc12_:Number = NaN;
         var _loc144_:Number = NaN;
         var _loc102_:Number = NaN;
         var _loc33_:int = 0;
         var _loc81_:Number = NaN;
         var _loc71_:Number = NaN;
         var _loc145_:Number = NaN;
         var _loc46_:Number = NaN;
         var _loc37_:int = 0;
         _loc102_ = NaN;
         var _loc130_:ManEntity = null;
         var _loc47_:Number = NaN;
         var _loc66_:Number = NaN;
         _loc66_ = NaN;
         var _loc137_:Number = NaN;
         var _loc136_:Number = NaN;
         var _loc29_:int = 0;
         var _loc115_:Array = null;
         var _loc127_:Vector.<GameObject> = undefined;
         var _loc28_:int = 0;
         var _loc27_:int = 0;
         var _loc67_:CharEntity = null;
         var _loc10_:Boolean = false;
         var _loc63_:Number = NaN;
         var _loc78_:Array = null;
         _loc76_ = NaN;
         _loc118_ = NaN;
         var _loc30_:int = 0;
         var _loc40_:String = null;
         var _loc108_:Boolean = false;
         var _loc138_:Array = null;
         var _loc106_:int = 0;
         _loc90_ = null;
         _loc66_ = NaN;
         _loc133_ = null;
         _loc5_ = false;
         _loc76_ = NaN;
         _loc129_ = null;
         var _loc35_:Number = NaN;
         var _loc53_:Array = null;
         var _loc99_:Number = NaN;
         var _loc84_:Number = NaN;
         var _loc117_:Number = NaN;
         _loc66_ = NaN;
         var _loc23_:CharEntity = null;
         var _loc34_:Number = NaN;
         _loc66_ = NaN;
         var _loc140_:int = 0;
         var _loc113_:int = 0;
         var _loc112_:Array = null;
         _loc101_ = null;
         var _loc147_:Boolean = false;
         var _loc6_:Boolean = false;
         var _loc87_:Number = NaN;
         var _loc82_:Number = NaN;
         var _loc39_:Number = NaN;
         var _loc18_:Number = NaN;
         var _loc80_:int = 0;
         var _loc77_:Number = NaN;
         var _loc56_:int = 0;
         var _loc70_:int = 0;
         var _loc19_:Array = null;
         var _loc62_:int = 0;
         var _loc123_:int = 0;
         var _loc51_:MagicWeaponEntity = null;
         var _loc96_:GameObject = null;
         var _loc83_:CharEntity = null;
         var _loc142_:Boolean = false;
         var _loc122_:Boolean = false;
         _loc108_ = false;
         _loc40_ = null;
         _loc138_ = null;
         var _loc32_:int = 0;
         _loc108_ = false;
         _loc40_ = null;
         _loc138_ = null;
         _loc32_ = 0;
         var _loc111_:BuffVO = null;
         var _loc109_:CharEntity = null;
         var _loc120_:GameObject = null;
         var _loc43_:DamageControlItemHander = null;
         var _loc68_:Boolean = false;
         _loc68_ = false;
         var _loc98_:String = null;
         var _loc36_:String = null;
         var _loc45_:Number = NaN;
         var _loc3_:Boolean = false;
         var _loc79_:YJ = null;
         var _loc42_:WJ = null;
         var _loc85_:Yy = null;
         var _loc126_:ManEntity = null;
         var _loc54_:Boolean = false;
         var _loc15_:Array = null;
         var _loc86_:Array = null;
         var _loc31_:int = 0;
         var _loc52_:EntityBase = param1.otherGameObject.getComponent(EntityBase) as EntityBase;
         var _loc134_:EntityBase = param1.gameObject.parentGameObject.getComponent(EntityBase) as EntityBase;
         if(!_loc134_)
         {
            return;
         }
         if(!_loc52_)
         {
            return;
         }
         if(_loc52_.isDie)
         {
            return;
         }
         if(_loc52_.isWudi())
         {
            return;
         }
         skill.collision2d = param1;
         if(_loc52_.isCanHurtBy(skill,_loc134_,_loc52_) == false)
         {
            return;
         }
         if(isNaN(_lastGetAddDamageTime) == false)
         {
            if(GameFrame.time - _lastGetAddDamageTime >= 0.03333333333333333)
            {
               _loc134_.SetAddDamage(0);
            }
         }
         var _loc107_:int = GameFrame.battleModelManager.getAttackedTotalNum(this.gameObject.Id,skill.skillConfig.id,_loc52_.userVo.Id);
         if(skill.attackedNumShare)
         {
         }
         if(_loc107_ >= skill.atkMax && param2 == false)
         {
            return;
         }
         var _loc89_:Boolean = false;
         if(_loc52_)
         {
            _loc89_ = _loc52_.userVo.isDie;
         }
         var _loc9_:Number = GameFrame.battleModelManager.getAttackedTime(this.gameObject.Id,skill.skillConfig.id,_loc52_.userVo.Id);
         if(skill.attackedNumShare)
         {
         }
         var _loc74_:Number = GameFrame.time - _loc9_;
         _loc74_ = Math.round(_loc74_ * 10000) / 10000;
         if(_loc74_ < skill.atkInterval && param2 == false)
         {
            return;
         }
         kkkkk = kkkkk + 1;
         if(skill.onHurtBackToBirth > 0)
         {
            if(_loc52_)
            {
               _loc52_.onHurtBackToBirth(skill.onHurtBackToBirth,BattleMapBase.Ins.playerBirthObjectVo.getCenter().clone());
            }
         }
         var _loc114_:Boolean = skill.hasDamage;
         if(_loc52_)
         {
            if(skill.useAttFaceToHurt)
            {
               if(_loc134_.GetDirection().x == 1)
               {
                  if(_loc134_.GetPosition().x > _loc52_.GetPosition().x || _loc52_.GetDirection().x == 1)
                  {
                     return;
                  }
               }
               else if(_loc134_.GetDirection().x == -1)
               {
                  if(_loc134_.GetPosition().x < _loc52_.GetPosition().x || _loc52_.GetDirection().x == -1)
                  {
                     return;
                  }
               }
            }
            GameFrame.battleModelManager.setAttackedTotalNum(this.gameObject.Id,skill.skillConfig.id,_loc52_.userVo.Id,1);
            GameFrame.battleModelManager.setAttackedTime(this.gameObject.Id,skill.skillConfig.id,_loc52_.userVo.Id,GameFrame.time);
            if(skill.attackedNumShare)
            {
            }
            if(!(_loc134_.userVo && _loc134_.userVo.configVo.isHatredZero))
            {
               GameFrame.battleModelManager.addHatredEntity(_loc52_.gameObject,_loc134_.gameObject,1);
            }
            if(_loc52_ && _loc52_.userVo.isPetPk && _loc52_.isBati() && GameFrame.battleModelManager.levelInfo && GameFrame.battleModelManager.levelInfo.Config.isPetTower())
            {
               skill.hurtDelay = 0;
            }
            if(skill.hurtDelay > 0)
            {
               _loc97_ = true;
               try
               {
                  _loc38_ = _loc52_.userVo.configVo;
                  _loc97_ = getNeedIdle(_loc38_,_loc52_);
               }
               catch(error:Error)
               {
                  throw NullError("--skill.hurtDelay--_--");
               }
               _loc52_.HurtDelay(skill.hurtDelay,_loc97_);
               GameFrame.juggler.delayCall(onHurtDelay,skill.hurtDelay,skill,param1,_loc52_);
               return;
            }
            skill.attDir = 1;
            if(this.gameObject.DirectionX != 1)
            {
               this.gameObject.Direction.angle2;
               if(skill.rotationByVel)
               {
                  if(int(this.gameObject.Direction.angle2) > 90 && int(this.gameObject.Direction.angle2) < 270)
                  {
                     skill.attDir = -1;
                  }
                  if(skill.attDirUsePlayerX)
                  {
                     skill.attDir = skill.playerDirectionX;
                  }
               }
               else
               {
                  skill.attDir = -1;
               }
            }
            if(skill.attDirUsePar)
            {
               if(_loc134_.gameObject)
               {
                  skill.attDir = _loc134_.gameObject.DirectionX;
               }
            }
            if(this.skill.lockAttDirection != 0)
            {
               this.skill.attDir = this.skill.lockAttDirection;
            }
            skill.attPos = this.gameObject.Position;
            this.skill.attSkillPos = param1.gameObject.Position.clone();
            if(skill.attackCenterOffset != null)
            {
               this.skill.attSkillPos.x += param1.gameObject.DirectionX * this.skill.attackCenterOffset.x;
               this.skill.attSkillPos.y += this.skill.attackCenterOffset.y;
            }
            _loc134_.OnCalDamageBefore(_loc52_);
            _loc65_ = _loc52_ as CharEntity;
            _loc8_ = false;
            if(_loc65_ && _loc65_.buff_can_not_dodgeNum > 0)
            {
               _loc8_ = true;
            }
            _loc116_ = GameFrame.battleModelManager.calDamage(EntityBase(_loc134_).userVo,_loc52_.userVo,this.skill,_loc114_,_loc8_);
            _loc134_.OnCalDamageAfter(_loc52_);
            _loc134_.OnCalDamageAfterBySelf(_loc116_,this.skill);
            _loc134_.OnCalDamageAfterBy(_loc116_,this.skill,_loc52_);
            this.damageLittleReal = 0;
            _loc21_ = skill.getRealDamagePercent();
            if(_loc134_.userVo && _loc134_.userVo.buffs)
            {
               _loc95_ = 0;
               _loc75_ = 0;
               while(_loc75_ < _loc134_.userVo.buffs.length)
               {
                  if(_loc134_.userVo.buffs[_loc75_].config.type == 138)
                  {
                     _loc95_ += _loc134_.userVo.buffs[_loc75_].config.attributeV1;
                     if(!SimpleTextLog.Close)
                     {
                        SimpleTextLog.getIns().log2("BuffType.SET_REAL_DAMAGE_PERCENT",_loc95_);
                     }
                  }
                  _loc75_++;
               }
               if(isNaN(_loc21_) && _loc95_ != 0)
               {
                  _loc21_ = 0;
               }
               _loc21_ += _loc95_;
            }
            _loc14_ = skill.getSkillCountAdd();
            if(isNaN(_loc21_) == false && _loc21_ != 0)
            {
               _loc116_.value *= 1 - _loc21_;
               _loc105_ = skill.skillConfig.getRealLevel() - 1;
               if(skill.skillConfig.skillType == 3)
               {
                  _loc105_ = _loc134_.userVo.level - 1;
                  if(_loc134_.userVo.isQc || _loc134_.userVo.isPvP)
                  {
                     _loc105_ = 0;
                  }
               }
               if(skill.skillConfig.skillAddLevelMax > 0)
               {
                  _loc105_ = Math.min(skill.skillConfig.skillAddLevelMax,_loc105_);
               }
               _loc55_ = skill.skillConfig.GetSkillDefault() + skill.skillConfig.skillAdd * _loc105_ + skill.skillConfig.skillAdd * _loc134_.userVo.getBuffProperty("skillAdd");
               if(_loc116_.type == 1)
               {
                  this.damageLittleReal = _loc21_ * (_loc134_.userVo.allatk * _loc55_ + _loc14_) * (GameFrame.battleModelManager.calBaoJiDamageAdd(EntityBase(_loc134_).userVo as UserVO,_loc52_.userVo as UserVO,this.skill) + 1) * skill.skillConfig.realDamageRatio * (1 + skill.skillConfig.skillDefaultRatio);
               }
               else
               {
                  this.damageLittleReal = _loc21_ * (_loc134_.userVo.allatk * _loc55_ + _loc14_) * skill.skillConfig.realDamageRatio * (1 + skill.skillConfig.skillDefaultRatio);
               }
            }
            SimpleTextLog.getIns().log2("damageLittleReal=",this.damageLittleReal);
            if(BattleModelManager.test10000)
            {
               _loc135_ = [];
               _loc59_ = [];
               _loc25_ = 0;
               _loc22_ = 0;
               while(_loc135_.length < 10000 || _loc59_.length < 10000)
               {
                  _loc116_ = GameFrame.battleModelManager.calDamage(EntityBase(_loc134_).userVo,_loc52_.userVo,this.skill,_loc114_);
                  if(_loc116_.type == 1)
                  {
                     _loc135_.push(_loc116_.value);
                     _loc25_ += _loc116_.value;
                  }
                  else if(_loc116_.type == 0)
                  {
                     _loc59_.push(_loc116_.value);
                     _loc22_ += _loc116_.value;
                  }
               }
               SimpleTextLog.getIns().log("暴击=" + _loc25_,"普通=" + _loc22_);
            }
            if(_loc116_.type == 2)
            {
               _loc41_ = new AttackInfoVO(_loc134_.GetPosition().clone(),_loc52_.GetPosition().clone(),1,_loc116_.type,_loc134_.userVo,_loc52_.userVo);
               _loc41_.bleedPos = new Point(_loc41_.hurtPos.x + Math.random() * 20,_loc41_.hurtPos.y - 60 - Math.random() * 20);
               _loc41_.bleedPos = BScene(GameFrame.scene).localToGlobal(_loc41_.bleedPos);
               _loc41_.damage_double = _loc116_.damage_double;
               if(!_loc52_.userVo.configVo.bleedOffset)
               {
                  _loc52_.userVo.configVo.bleedOffset = new Point(0,-60);
               }
               _loc41_.bleedPos = _loc41_.bleedPos.add(new Point(_loc52_.GetDirection().x * _loc52_.userVo.configVo.bleedOffset.x,_loc52_.userVo.configVo.bleedOffset.y));
               if(_loc52_.userVo.isMe || _loc52_.userVo.isMe == false && _loc52_.isHide == false)
               {
                  ApplicationFacade.getInstance().sendNotification("NF_ENTITY_HURT",_loc41_);
               }
               _loc20_ = CharEntity(_loc52_).buff_dodge_after;
               _loc56_ = 0;
               while(_loc56_ < _loc20_.length)
               {
                  _loc93_ = _loc20_[_loc56_].config.attributeT.split(";");
                  _loc58_ = 0;
                  while(_loc58_ < _loc20_.length)
                  {
                     BuffManager.getIns().createBuffs(Number(_loc93_[_loc58_]),_loc52_,null);
                     _loc58_++;
                  }
                  _loc56_++;
               }
               _loc52_.onSanBi(_loc134_);
               return;
            }
            _loc52_.OnCalDamageAfterByAt(_loc116_,this.skill,_loc52_);
            _loc134_.OnCalDamageAfterSanBi(_loc116_,this.skill,_loc52_);
            _loc48_ = false;
            _loc100_ = _loc52_.GetIsInBlockIng();
            _loc73_ = false;
            if(_loc100_)
            {
               _loc44_ = false;
               _loc57_ = _loc100_.noBlockMids || [];
               if(_loc57_.indexOf(_loc134_.userVo.charId) > -1)
               {
                  _loc44_ = true;
               }
               _loc7_ = Boolean(_loc100_.noBlockPet);
               if(_loc7_ && _loc134_.userVo.type == "pet")
               {
                  _loc44_ = true;
               }
               _loc131_ = Boolean(_loc100_.noBlockFairy);
               if(_loc131_ && _loc134_.userVo is FairyUserVO)
               {
                  _loc44_ = true;
               }
               _loc13_ = Boolean(_loc100_.noBlockPetelf);
               if(_loc13_ && _loc134_.userVo.isPetelf)
               {
                  _loc44_ = true;
               }
               if(skill.skillConfig.owner == "weaponSpirit")
               {
                  _loc44_ = true;
               }
               if(_loc44_)
               {
                  _loc100_ = null;
               }
            }
            if(_loc100_)
            {
               if(_loc100_["scaleX"] == 1)
               {
                  if(_loc52_.GetDirection().x == 1)
                  {
                     if(_loc52_.GetPosition().x < _loc134_.GetPosition().x)
                     {
                        _loc48_ = true;
                        _loc73_ = true;
                     }
                  }
                  else if(_loc52_.GetDirection().x == -1)
                  {
                     if(_loc52_.GetPosition().x > _loc134_.GetPosition().x)
                     {
                        _loc48_ = true;
                        _loc73_ = true;
                     }
                  }
               }
               else if(_loc100_["scaleX"] == -1)
               {
                  if(_loc52_.GetDirection().x == 1)
                  {
                     if(_loc52_.GetPosition().x > _loc134_.GetPosition().x)
                     {
                        _loc48_ = true;
                        _loc73_ = true;
                     }
                  }
                  else if(_loc52_.GetDirection().x == -1)
                  {
                     if(_loc52_.GetPosition().x < _loc134_.GetPosition().x)
                     {
                        _loc48_ = true;
                        _loc73_ = true;
                     }
                  }
               }
               else if(_loc100_["scaleX"] == 0)
               {
                  _loc48_ = true;
                  _loc73_ = false;
               }
            }
            if(skill.mustStiff)
            {
               _loc48_ = false;
            }
            if(_loc48_)
            {
               _loc148_ = _loc114_;
               _loc114_ = false;
               if(_loc73_ && _loc100_.subDamage > 0)
               {
                  if(_loc148_)
                  {
                     _loc114_ = true;
                  }
               }
               if(_loc100_.atkAddBuff)
               {
                  _loc124_ = GameFrame.battleModelManager.getEntityByUserVo(_loc134_.userVo);
                  if(_loc124_)
                  {
                     _loc139_ = _loc124_.getComponent(CharEntity) as CharEntity;
                  }
                  if(_loc139_)
                  {
                     _loc60_ = 0;
                     while(_loc60_ < _loc100_.atkAddBuff.length)
                     {
                        BuffManager.getIns().createBuffs(_loc100_.atkAddBuff[_loc60_],_loc52_,_loc139_);
                        _loc60_++;
                     }
                  }
               }
               if(_loc100_.nextAction)
               {
                  if(_loc52_.GetCurrentActionState() == _loc100_.nextAction)
                  {
                     return;
                  }
                  _loc52_.PauseCurrentAI();
                  _loc52_.ToIdle();
                  _loc52_.ToAttack(_loc100_.nextAction);
                  _loc101_ = _loc52_.gameObject.getComponent(JianRuoPanShi) as JianRuoPanShi;
                  if(_loc101_)
                  {
                     _loc101_.AddPowerByPerfectBlock();
                  }
                  return;
               }
            }
            _loc91_ = false;
            _loc119_ = _loc52_.GetDirection().x;
            if(_loc119_ < 0)
            {
               _loc119_ = -1;
            }
            else if(_loc119_ > 0)
            {
               _loc119_ = 1;
            }
            if(_loc134_.GetDirection().x == 1 && _loc119_ == 1)
            {
               if(_loc134_.GetPosition().x < _loc52_.GetPosition().x)
               {
                  _loc91_ = true;
               }
            }
            else if(_loc134_.GetDirection().x == -1 && _loc119_ == -1)
            {
               if(_loc134_.GetPosition().x > _loc52_.GetPosition().x)
               {
                  _loc91_ = true;
               }
            }
            if(skill.skillConfig.id == 1103080 || skill.skillConfig.id == 3103202)
            {
               _loc91_ = true;
            }
            if(_loc91_)
            {
               if(_loc134_.userVo.takeSkills[ActionState.SkillPassive] && _loc134_.userVo.takeSkills[ActionState.SkillPassive].skid == 1303010)
               {
                  _loc116_.value *= 1.2;
               }
               else if(_loc134_.userVo.takeSkills[ActionState.SkillPassive] && _loc134_.userVo.takeSkills[ActionState.SkillPassive].skid == 1303210)
               {
                  if(_loc116_.value2 > 0)
                  {
                     _loc116_.value = _loc116_.value2;
                     _loc116_.type = 3;
                  }
               }
            }
            if(_loc134_.userVo.charId == 2001)
            {
            }
            _loc103_ = Number(EntityBase(_loc134_).userVo.getBuffProperty("atkDmgRate"));
            _loc92_ = Number(EntityBase(_loc52_).userVo.getBuffProperty("dmgRate"));
            if(CharEntity(_loc52_))
            {
               _loc146_ = CharEntity(_loc52_).getBuffBy192V1_V2();
               if(_loc146_)
               {
                  _loc69_ = 0;
                  while(_loc69_ < _loc146_.length)
                  {
                     _loc4_ = _loc146_[_loc69_][0];
                     _loc88_ = _loc4_.userVo;
                     if(_loc4_.gameObject.parentUserVo && !_loc11_)
                     {
                        _loc88_ = _loc4_.gameObject.parentUserVo;
                     }
                     _loc11_ = _loc4_.userVo.Id == _loc134_.userVo.Id;
                     if(!_loc11_)
                     {
                        _loc11_ = _loc134_.userVo.Id == _loc88_.Id;
                     }
                     if(!_loc11_)
                     {
                        _loc11_ = _loc134_.gameObject.tag == "pet";
                        if(_loc11_)
                        {
                           _loc11_ = UserVO(_loc134_.userVo).playerUserVo.Id == _loc88_.Id;
                        }
                        if(!_loc11_)
                        {
                           _loc11_ = _loc134_.gameObject.tag == "fairy";
                           if(_loc11_)
                           {
                              _loc11_ = UserVO(_loc134_.userVo).addXpUservo.Id == _loc88_.Id;
                           }
                        }
                        if(!_loc11_)
                        {
                           if(_loc134_ is YJDogEntity && _loc134_.userVo)
                           {
                              _loc11_ = _loc134_.userVo.parent.Id == _loc88_.Id;
                           }
                           if(!_loc11_)
                           {
                              if(_loc134_ is YyDogEntity && _loc134_.userVo)
                              {
                                 _loc11_ = _loc134_.userVo.parent.Id == _loc88_.Id;
                              }
                           }
                           if(!_loc11_)
                           {
                              _loc11_ = _loc134_.gameObject.parentUserVo && _loc134_.gameObject.parentUserVo.Id == _loc88_.Id;
                           }
                        }
                        if(!_loc11_)
                        {
                           if(_loc134_ is WeaponSpiritEntity && _loc134_.userVo)
                           {
                              _loc11_ = UserVO(_loc134_.userVo).addXpUservo.Id == _loc88_.Id;
                           }
                        }
                     }
                     if(_loc11_)
                     {
                        _loc92_ -= _loc146_[_loc69_][1];
                     }
                     else
                     {
                        _loc92_ -= _loc146_[_loc69_][2];
                     }
                     SimpleTextLog.getIns().log3("isme=" + _loc11_,"hurDmgRate=" + _loc92_,_loc4_.manConfig.name);
                     _loc69_++;
                  }
               }
            }
            _loc149_ = _loc134_ as CharEntity;
            _loc141_ = [];
            if(_loc134_.userVo.charId == 2062 || _loc134_.userVo.charId == 1700603 || _loc134_.userVo.charId == 2034 || _loc134_.userVo.charId == 2033 || _loc134_.userVo.charId == 2054 || _loc134_.userVo is WeaponSpiritUserVO)
            {
               if(_loc134_.gameObject && _loc134_.gameObject.parentUserVo)
               {
                  _loc103_ = _loc134_.gameObject.parentUserVo.getBuffProperty("atkDmgRate");
                  _loc49_ = GameFrame.battleModelManager.getEntityByUservoId(_loc134_.gameObject.parentUserVo.Id);
                  if(_loc49_)
                  {
                     _loc149_ = _loc49_.getComponent(CharEntity) as CharEntity || _loc149_;
                  }
               }
               else if(_loc134_.gameObject && _loc134_.gameObject.parentGameObject)
               {
                  _loc24_ = _loc134_.gameObject.parentGameObject.getComponent(CharEntity) as CharEntity;
                  if(_loc24_)
                  {
                     _loc103_ = _loc24_.userVo.getBuffProperty("atkDmgRate");
                  }
                  _loc149_ = _loc24_ || _loc149_;
               }
            }
            if(CharEntity(_loc149_) && CharEntity(_loc149_).buff_atk_damges.length > 0)
            {
               _loc141_ = CharEntity(_loc149_).buff_atk_damges;
            }
            if(_loc141_)
            {
               _loc110_ = BuffManager.getIns().getEntityBuffs(_loc52_);
               _loc16_ = 0;
               while(_loc16_ < _loc110_.length)
               {
                  _loc104_ = _loc110_[_loc16_];
                  _loc121_ = _loc104_.config.isDebuff == 1;
                  if(_loc104_.config.id == 74000401 || _loc104_.config.id == 74005701)
                  {
                     _loc121_ = true;
                  }
                  if(_loc121_ && (_loc104_.config.type == 5 || _loc104_.config.type == 74 || _loc104_.config.type == 133 || _loc104_.config.type == 105))
                  {
                     _loc26_ = 0;
                     while(_loc26_ < _loc149_.buff_atk_damges.length)
                     {
                        _loc17_ = _loc149_.buff_atk_damges[_loc26_];
                        _loc103_ += _loc17_.attributeV3;
                        _loc26_++;
                     }
                     break;
                  }
                  _loc16_++;
               }
            }
            if(CharEntity(_loc149_) && CharEntity(_loc149_).buff_atk_damges129.length > 0)
            {
               _loc61_ = CharEntity(_loc149_).buff_atk_damges129;
            }
            if(_loc61_)
            {
               _loc128_ = _loc149_.buffs_mian_yi8;
               if(_loc128_)
               {
                  _loc72_ = 0;
                  while(_loc72_ < _loc61_.length)
                  {
                     _loc103_ += _loc61_[_loc72_].attributeV3;
                     SimpleTextLog.getIns().log2("身上有129，加atkDamageRate",_loc61_[_loc72_].attributeV3,_loc103_);
                     _loc72_++;
                  }
                  SimpleTextLog.getIns().log2("身上有129，atkDamageRate=",_loc103_);
               }
            }
            _loc103_ = _loc134_.addOtherAtkDmgRate(_loc103_,skill,_loc52_);
            _loc94_ = GameFrame.battleModelManager.GetAtkDmgRate(_loc103_,_loc92_);
            SimpleTextLog.getIns().log2("dmgRate=" + _loc94_,"atkDmgRate=" + _loc103_,_loc92_);
            _loc116_.value *= _loc94_;
            _loc64_ = _loc94_;
            if(_loc64_ < 1)
            {
               _loc64_ = 1;
            }
            this.damageLittleReal *= _loc64_;
            _loc132_ = BuffManager.getIns().getBuffByType(_loc134_,81);
            _loc5_ = true;
            if(ManEntity(_loc52_) && ManEntity(_loc52_).summonSkill)
            {
               _loc5_ = false;
               if(_loc52_.userVo && _loc52_.userVo.configVo && _loc52_.userVo.configVo.boss == 1 || _loc52_.userVo && _loc52_.userVo.configVo && _loc52_.userVo.configVo.bySuckBleed)
               {
                  _loc5_ = true;
               }
            }
            if(_loc132_ && _loc132_.config.validSkills && _loc5_)
            {
               _loc5_ = _loc132_.config.validSkills.indexOf(String(this.skill.skillConfig.id)) > -1;
            }
            if(_loc132_ && _loc5_ && _loc114_)
            {
               if(_loc132_.config.triggerNum > 0 && skill.addBuff81 < _loc132_.config.triggerNum * skill.atkMax || _loc132_.config.triggerNum < 1)
               {
                  skill.addBuff81++;
                  _loc55_ = this.skill.skillConfig.GetSkillDefault() + this.skill.skillConfig.skillAdd * (this.skill.skillConfig.getRealLevel() - 1);
                  _loc76_ = _loc132_.config.attributeV1 * (_loc116_.value + this.damageLittleReal);
                  _loc118_ = _loc55_ * _loc132_.config.attributeV2;
                  if(_loc132_.config.isMulPVPreHp)
                  {
                     if(_loc134_.userVo.isQc || _loc134_.userVo.isPk || _loc134_.userVo.isPvP)
                     {
                        if(_loc134_.userVo.isPetPk)
                        {
                           _loc76_ *= CommonConfig.petpkHpMaxQualificationIndex;
                           _loc118_ *= CommonConfig.petpkHpMaxQualificationIndex;
                        }
                        else if(_loc134_.userVo.isPetBrawl)
                        {
                           _loc76_ *= CommonConfig.petBattleHpMaxQualificationIndex;
                           _loc118_ *= CommonConfig.petBattleHpMaxQualificationIndex;
                        }
                        else if(_loc134_.userVo.isPvP2)
                        {
                           _loc76_ *= CommonConfig.PVP2reHpQualificationIndex;
                           _loc118_ *= CommonConfig.PVP2HpMaxQualificationIndex;
                        }
                        else if(_loc134_.userVo.isPvP || _loc134_.userVo.isQc)
                        {
                           _loc76_ *= CommonConfig.PVPreHpQualificationIndex;
                           _loc118_ *= CommonConfig.pkHpMaxQualificationIndex;
                        }
                        else
                        {
                           _loc76_ *= CommonConfig.pkHpMaxQualificationIndex;
                           _loc118_ *= CommonConfig.pkHpMaxQualificationIndex;
                        }
                     }
                  }
                  if(_loc76_ > _loc118_)
                  {
                     _loc76_ = _loc118_;
                  }
                  if(_loc134_.userVo.getCanAddHp())
                  {
                     if(_loc76_ > 0)
                     {
                        _loc76_ = _loc134_.userVo.getHpValue(_loc76_);
                     }
                     _loc134_.userVo.updateHP(_loc76_,false,"xixue" + _loc132_.config.id);
                     if(_loc132_.config.showValueOnHead && _loc76_ > 0)
                     {
                        _loc90_ = new AttackInfoVO(null,_loc134_.GetPosition(),_loc76_,0,null,_loc134_.userVo);
                        _loc90_.bleedPos = new Point(_loc134_.GetPosition().x,_loc134_.GetPosition().y - 60);
                        _loc90_.bleedPos = BScene(GameFrame.scene).localToGlobal(_loc90_.bleedPos);
                        if(!_loc134_.userVo.configVo.bleedOffset)
                        {
                           _loc134_.userVo.configVo.bleedOffset = new Point(0,-60);
                        }
                        _loc90_.bleedPos = _loc90_.bleedPos.add(new Point(_loc134_.GetDirection().x * _loc134_.userVo.configVo.bleedOffset.x,_loc134_.userVo.configVo.bleedOffset.y));
                        ApplicationFacade.getInstance().sendNotification("NF_ENTITY_ADD_HP",_loc90_);
                     }
                  }
                  if(_loc134_.userVo.addXiXueUservo && _loc134_.userVo.addXiXueUservo.getCanAddHp())
                  {
                     if(_loc76_ > 0)
                     {
                        _loc76_ = _loc134_.userVo.addXiXueUservo.getHpValue(_loc76_);
                     }
                     _loc134_.userVo.addXiXueUservo.updateHP(_loc76_,false,"addXiXueUservo");
                     if(_loc132_.config.showValueOnHead && _loc76_ > 0)
                     {
                        _loc129_ = _loc134_.gameObject.parentGameObject;
                        if(_loc129_ && (_loc129_.tags.indexOf("player") > -1 || _loc129_.tags.indexOf("playerFalse") > -1))
                        {
                           _loc90_ = new AttackInfoVO(null,_loc129_.Position,_loc76_,0,null,_loc134_.userVo);
                           _loc90_.bleedPos = new Point(_loc129_.Position.x,_loc129_.Position.y - 60);
                           _loc90_.bleedPos = BScene(GameFrame.scene).localToGlobal(_loc90_.bleedPos);
                           if(!_loc134_.userVo.addXiXueUservo.configVo.bleedOffset)
                           {
                              _loc134_.userVo.addXiXueUservo.configVo.bleedOffset = new Point(0,-60);
                           }
                           _loc90_.bleedPos = _loc90_.bleedPos.add(new Point(_loc134_.GetDirection().x * _loc134_.userVo.addXiXueUservo.configVo.bleedOffset.x,_loc134_.userVo.addXiXueUservo.configVo.bleedOffset.y));
                           ApplicationFacade.getInstance().sendNotification("NF_ENTITY_ADD_HP",_loc90_);
                        }
                     }
                  }
               }
            }
            _loc132_ = BuffManager.getIns().getBuffByType(_loc134_,86);
            _loc5_ = true;
            if(_loc132_ && _loc132_.config.validSkills)
            {
               _loc5_ = _loc132_.config.validSkills.indexOf(String(this.skill.skillConfig.id)) > -1;
            }
            if(ManEntity(_loc52_) && ManEntity(_loc52_).summonSkill)
            {
               _loc5_ = false;
               if(_loc52_.userVo && _loc52_.userVo.configVo && _loc52_.userVo.configVo.boss == 1 || _loc52_.userVo && _loc52_.userVo.configVo && _loc52_.userVo.configVo.bySuckBleed)
               {
                  _loc5_ = true;
               }
            }
            if(ManEntity(_loc52_) && ManEntity(_loc52_).userVo && ManEntity(_loc52_).userVo.type == "pet")
            {
               _loc5_ = false;
            }
            if(_loc132_ && _loc5_)
            {
               if(_loc132_.config.triggerNum > 0 && skill.addBuff83 < _loc132_.config.triggerNum * skill.atkMax || _loc132_.config.triggerNum < 1)
               {
                  skill.addBuff83++;
                  _loc55_ = this.skill.skillConfig.GetSkillDefault() + this.skill.skillConfig.skillAdd * (this.skill.skillConfig.getRealLevel() - 1);
                  _loc76_ = _loc132_.config.attributeV1 * (_loc116_.value + this.damageLittleReal);
                  _loc118_ = _loc55_ * _loc132_.config.attributeV2;
                  if(_loc134_.userVo.isQc || _loc134_.userVo.isPk || _loc134_.userVo.isPvP)
                  {
                     if(_loc134_.userVo.isPetPk)
                     {
                        _loc76_ *= CommonConfig.petpkHpMaxQualificationIndex;
                        _loc118_ *= CommonConfig.petpkHpMaxQualificationIndex;
                     }
                     else if(_loc134_.userVo.isPetBrawl)
                     {
                        _loc76_ *= CommonConfig.petBattleHpMaxQualificationIndex;
                        _loc118_ *= CommonConfig.petBattleHpMaxQualificationIndex;
                     }
                     else if(_loc134_.userVo.isPvP2)
                     {
                        _loc76_ *= CommonConfig.PVP2reHpQualificationIndex;
                        _loc118_ *= CommonConfig.PVP2HpMaxQualificationIndex;
                     }
                     else if(_loc134_.userVo.isPvP || _loc134_.userVo.isQc)
                     {
                        _loc76_ *= CommonConfig.PVPreHpQualificationIndex;
                        _loc118_ *= CommonConfig.pkHpMaxQualificationIndex;
                     }
                     else
                     {
                        _loc76_ *= CommonConfig.pkHpMaxQualificationIndex;
                        _loc118_ *= CommonConfig.pkHpMaxQualificationIndex;
                     }
                  }
                  if(_loc76_ > _loc118_)
                  {
                     _loc76_ = _loc118_;
                  }
                  if(_loc134_.gameObject.parentGameObject)
                  {
                     _loc125_ = _loc134_.gameObject.parentGameObject.getComponent(CharEntity) as CharEntity;
                  }
                  if(_loc125_ && _loc125_.userVo.getCanAddHp())
                  {
                     if(_loc76_ > 0)
                     {
                        _loc76_ = _loc125_.userVo.getHpValue(_loc76_);
                     }
                     _loc125_.userVo.updateHP(_loc76_,false,"addBuff81");
                     if(_loc132_.config.showValueOnHead && _loc76_ > 0)
                     {
                        _loc90_ = new AttackInfoVO(null,_loc125_.GetPosition(),_loc76_,0,null,_loc125_.userVo);
                        _loc90_.bleedPos = new Point(_loc125_.GetPosition().x,_loc125_.GetPosition().y - 60);
                        _loc90_.bleedPos = BScene(GameFrame.scene).localToGlobal(_loc90_.bleedPos);
                        if(!_loc125_.userVo.configVo.bleedOffset)
                        {
                           _loc125_.userVo.configVo.bleedOffset = new Point(0,-60);
                        }
                        _loc90_.bleedPos = _loc90_.bleedPos.add(new Point(_loc125_.GetDirection().x * _loc125_.userVo.configVo.bleedOffset.x + _loc132_.config.numOffset.x,_loc125_.userVo.configVo.bleedOffset.y + _loc132_.config.numOffset.y));
                        ApplicationFacade.getInstance().sendNotification("NF_ENTITY_ADD_HP",_loc90_);
                     }
                  }
               }
            }
            _loc132_ = BuffManager.getIns().getBuffByType(_loc134_,89);
            _loc5_ = true;
            if(ManEntity(_loc52_) && ManEntity(_loc52_).summonSkill)
            {
               _loc5_ = false;
               if(_loc52_.userVo && _loc52_.userVo.configVo && _loc52_.userVo.configVo.boss == 1 || _loc52_.userVo && _loc52_.userVo.configVo && _loc52_.userVo.configVo.bySuckBleed)
               {
                  _loc5_ = true;
               }
            }
            if(_loc132_ && _loc132_.config.validSkills && _loc5_)
            {
               _loc5_ = _loc132_.config.validSkills.indexOf(String(this.skill.skillConfig.id)) > -1;
            }
            if(ManEntity(_loc52_) && ManEntity(_loc52_).userVo && ManEntity(_loc52_).userVo.type == "pet")
            {
               _loc143_ = ManEntity(_loc52_).userVo as PetUserVO;
               if(_loc143_)
               {
                  if(_loc143_.petUserVo == null)
                  {
                     _loc5_ = false;
                  }
               }
            }
            if(_loc132_ && _loc5_)
            {
               if(_loc132_.config.triggerNum > 0 && skill.addBuff84 < _loc132_.config.triggerNum * skill.atkMax || _loc132_.config.triggerNum < 1)
               {
                  skill.addBuff84++;
                  _loc55_ = this.skill.skillConfig.GetSkillDefault() + this.skill.skillConfig.skillAdd * (this.skill.skillConfig.getRealLevel() - 1);
                  _loc76_ = _loc132_.config.attributeV1 * (_loc116_.value + this.damageLittleReal);
                  _loc118_ = _loc55_ * _loc132_.config.attributeV2;
                  if(_loc134_.userVo.isQc || _loc134_.userVo.isPk || _loc134_.userVo.isPvP)
                  {
                     if(_loc134_.userVo.isPetPk)
                     {
                        _loc76_ *= CommonConfig.petpkHpMaxQualificationIndex;
                        _loc118_ *= CommonConfig.petpkHpMaxQualificationIndex;
                     }
                     else if(_loc134_.userVo.isPetBrawl)
                     {
                        _loc76_ *= CommonConfig.petBattleHpMaxQualificationIndex;
                        _loc118_ *= CommonConfig.petBattleHpMaxQualificationIndex;
                     }
                     else if(_loc134_.userVo.isPvP2)
                     {
                        _loc76_ *= CommonConfig.PVP2reHpQualificationIndex;
                        _loc118_ *= CommonConfig.PVP2HpMaxQualificationIndex;
                     }
                     else if(_loc134_.userVo.isPvP || _loc134_.userVo.isQc)
                     {
                        _loc76_ *= CommonConfig.PVPreHpQualificationIndex;
                        _loc118_ *= CommonConfig.pkHpMaxQualificationIndex;
                     }
                     else
                     {
                        _loc76_ *= CommonConfig.pkHpMaxQualificationIndex;
                        _loc118_ *= CommonConfig.pkHpMaxQualificationIndex;
                     }
                  }
                  if(_loc76_ > _loc118_)
                  {
                     _loc76_ = _loc118_;
                  }
                  if(_loc134_.userVo.getCanAddHp())
                  {
                     if(_loc76_ > 0)
                     {
                        _loc76_ = _loc134_.userVo.getHpValue(_loc76_);
                     }
                     _loc134_.userVo.updateHP(_loc76_,false,"addBuff811");
                     if(_loc132_.config.showValueOnHead && _loc76_ > 0)
                     {
                        _loc90_ = new AttackInfoVO(null,_loc134_.GetPosition(),_loc76_,0,null,_loc134_.userVo);
                        _loc90_.bleedPos = new Point(_loc134_.GetPosition().x,_loc134_.GetPosition().y - 60);
                        _loc90_.bleedPos = BScene(GameFrame.scene).localToGlobal(_loc90_.bleedPos);
                        if(!_loc134_.userVo.configVo.bleedOffset)
                        {
                           _loc134_.userVo.configVo.bleedOffset = new Point(0,-60);
                        }
                        _loc90_.bleedPos = _loc90_.bleedPos.add(new Point(_loc134_.GetDirection().x * _loc134_.userVo.configVo.bleedOffset.x,_loc134_.userVo.configVo.bleedOffset.y));
                        ApplicationFacade.getInstance().sendNotification("NF_ENTITY_ADD_HP",_loc90_);
                     }
                  }
                  if(_loc134_.userVo.addXiXueUservo && _loc134_.userVo.addXiXueUservo.getCanAddHp())
                  {
                     if(_loc76_ > 0)
                     {
                        _loc76_ = _loc134_.userVo.addXiXueUservo.getHpValue(_loc76_);
                     }
                     _loc134_.userVo.addXiXueUservo.updateHP(_loc76_,false,"addBuff812");
                     if(_loc132_.config.showValueOnHead && _loc76_ > 0)
                     {
                        _loc129_ = _loc134_.gameObject.parentGameObject;
                        if(_loc129_ && _loc129_.tags.indexOf("player") > -1)
                        {
                           _loc90_ = new AttackInfoVO(null,_loc129_.Position,_loc76_,0,null,_loc134_.userVo);
                           _loc90_.bleedPos = new Point(_loc129_.Position.x,_loc129_.Position.y - 60);
                           _loc90_.bleedPos = BScene(GameFrame.scene).localToGlobal(_loc90_.bleedPos);
                           if(!_loc134_.userVo.addXiXueUservo.configVo.bleedOffset)
                           {
                              _loc134_.userVo.addXiXueUservo.configVo.bleedOffset = new Point(0,-60);
                           }
                           _loc90_.bleedPos = _loc90_.bleedPos.add(new Point(_loc134_.GetDirection().x * _loc134_.userVo.addXiXueUservo.configVo.bleedOffset.x,_loc134_.userVo.addXiXueUservo.configVo.bleedOffset.y));
                           ApplicationFacade.getInstance().sendNotification("NF_ENTITY_ADD_HP",_loc90_);
                        }
                     }
                  }
               }
            }
            _loc132_ = BuffManager.getIns().getBuffByType(_loc134_,113);
            _loc5_ = true;
            if(ManEntity(_loc52_) && ManEntity(_loc52_).summonSkill)
            {
               _loc5_ = false;
               if(_loc52_.userVo && _loc52_.userVo.configVo && _loc52_.userVo.configVo.boss == 1 || _loc52_.userVo && _loc52_.userVo.configVo && _loc52_.userVo.configVo.bySuckBleed)
               {
                  _loc5_ = true;
               }
            }
            if(_loc132_ && _loc132_.config.validSkills)
            {
               _loc5_ = _loc132_.config.validSkills.indexOf(String(this.skill.skillConfig.id)) > -1;
            }
            if(_loc132_ && _loc5_ && _loc114_)
            {
               if(_loc132_.config.triggerNum > 0 && skill.addBuff85 < _loc132_.config.triggerNum * skill.atkMax || _loc132_.config.triggerNum < 1)
               {
                  skill.addBuff85++;
                  _loc76_ = _loc132_.config.attributeV1 * _loc134_.userVo.atk;
                  SimpleTextLog.getIns().log2("111111111111111tv=" + _loc76_,"skillAdd=" + _loc55_,"atk=" + _loc134_.userVo.atk);
                  _loc118_ = _loc132_.config.attributeV2;
                  if(_loc132_.config.isMulPVPreHp)
                  {
                     if(_loc134_.userVo.isQc || _loc134_.userVo.isPk || _loc134_.userVo.isPvP)
                     {
                        if(_loc134_.userVo.isPetPk)
                        {
                           _loc76_ *= CommonConfig.petpkHpMaxQualificationIndex;
                           _loc118_ *= CommonConfig.petpkHpMaxQualificationIndex;
                        }
                        else if(_loc134_.userVo.isPetBrawl)
                        {
                           _loc76_ *= CommonConfig.petBattleHpMaxQualificationIndex;
                           _loc118_ *= CommonConfig.petBattleHpMaxQualificationIndex;
                        }
                        else if(_loc134_.userVo.isPvP2)
                        {
                           _loc76_ *= CommonConfig.PVP2reHpQualificationIndex;
                           _loc118_ *= CommonConfig.PVP2HpMaxQualificationIndex;
                        }
                        else if(_loc134_.userVo.isPvP || _loc134_.userVo.isQc)
                        {
                           _loc76_ *= CommonConfig.PVPreHpQualificationIndex;
                           _loc118_ *= CommonConfig.pkHpMaxQualificationIndex;
                        }
                        else
                        {
                           _loc76_ *= CommonConfig.pkHpMaxQualificationIndex;
                           _loc118_ *= CommonConfig.pkHpMaxQualificationIndex;
                        }
                     }
                  }
                  if(_loc76_ > _loc118_)
                  {
                     _loc76_ = _loc118_;
                  }
                  if(_loc134_.userVo.getCanAddHp())
                  {
                     if(_loc76_ > 0)
                     {
                        _loc76_ = _loc134_.userVo.getHpValue(_loc76_);
                     }
                     _loc134_.userVo.updateHP(_loc76_,false,"xixue" + _loc132_.config.id);
                     if(_loc132_.config.showValueOnHead && _loc76_ > 0)
                     {
                        _loc90_ = new AttackInfoVO(null,_loc134_.GetPosition(),_loc76_,0,null,_loc134_.userVo);
                        _loc90_.bleedPos = new Point(_loc134_.GetPosition().x + Math.random() * 20,_loc134_.GetPosition().y - 60 - Math.random() * 20);
                        _loc90_.bleedPos = BScene(GameFrame.scene).localToGlobal(_loc90_.bleedPos);
                        if(!_loc134_.userVo.configVo.bleedOffset)
                        {
                           _loc134_.userVo.configVo.bleedOffset = new Point(0,-60);
                        }
                        _loc90_.bleedPos = _loc90_.bleedPos.add(new Point(_loc134_.GetDirection().x * _loc134_.userVo.configVo.bleedOffset.x,_loc134_.userVo.configVo.bleedOffset.y));
                        ApplicationFacade.getInstance().sendNotification("NF_ENTITY_ADD_HP",_loc90_);
                     }
                  }
               }
            }
            _loc132_ = BuffManager.getIns().getBuffByType(_loc134_,118);
            _loc5_ = true;
            if(ManEntity(_loc52_) && ManEntity(_loc52_).summonSkill)
            {
               _loc5_ = false;
               if(_loc52_.userVo && _loc52_.userVo.configVo && _loc52_.userVo.configVo.boss == 1 || _loc52_.userVo && _loc52_.userVo.configVo && _loc52_.userVo.configVo.bySuckBleed)
               {
                  _loc5_ = true;
               }
            }
            if(_loc132_ && _loc132_.config.validSkills)
            {
               _loc5_ = _loc132_.config.validSkills.indexOf(String(this.skill.skillConfig.id)) > -1;
            }
            if(_loc132_ && _loc5_ && _loc114_)
            {
               if(_loc132_.config.triggerNum > 0 && skill.addBuff85 < _loc132_.config.triggerNum * skill.atkMax || _loc132_.config.triggerNum < 1)
               {
                  skill.addBuff85++;
                  _loc76_ = _loc132_.config.attributeV1 * _loc134_.userVo.allatk;
                  SimpleTextLog.getIns().log2("111111111111111tv=" + _loc76_,"skillAdd=" + _loc55_,"allatk=" + _loc134_.userVo.allatk);
                  _loc118_ = _loc132_.config.attributeV2;
                  if(_loc132_.config.isMulPVPreHp)
                  {
                     if(_loc134_.userVo.isQc || _loc134_.userVo.isPk || _loc134_.userVo.isPvP)
                     {
                        if(_loc134_.userVo.isPetPk)
                        {
                           _loc76_ *= CommonConfig.petpkHpMaxQualificationIndex;
                           _loc118_ *= CommonConfig.petpkHpMaxQualificationIndex;
                        }
                        else if(_loc134_.userVo.isPetBrawl)
                        {
                           _loc76_ *= CommonConfig.petBattleHpMaxQualificationIndex;
                           _loc118_ *= CommonConfig.petBattleHpMaxQualificationIndex;
                        }
                        else if(_loc134_.userVo.isPvP2)
                        {
                           _loc76_ *= CommonConfig.PVP2reHpQualificationIndex;
                           _loc118_ *= CommonConfig.PVP2HpMaxQualificationIndex;
                        }
                        else if(_loc134_.userVo.isPvP || _loc134_.userVo.isQc)
                        {
                           _loc76_ *= CommonConfig.PVPreHpQualificationIndex;
                           _loc118_ *= CommonConfig.pkHpMaxQualificationIndex;
                        }
                        else
                        {
                           _loc76_ *= CommonConfig.pkHpMaxQualificationIndex;
                           _loc118_ *= CommonConfig.pkHpMaxQualificationIndex;
                        }
                     }
                  }
                  if(_loc76_ > _loc118_)
                  {
                     _loc76_ = _loc118_;
                  }
                  if(_loc134_.userVo.getCanAddHp())
                  {
                     if(_loc76_ > 0)
                     {
                        _loc76_ = _loc134_.userVo.getHpValue(_loc76_);
                     }
                     _loc134_.userVo.updateHP(_loc76_,false,"xixue" + _loc132_.config.id);
                     if(_loc132_.config.showValueOnHead && _loc76_ > 0)
                     {
                        _loc90_ = new AttackInfoVO(null,_loc134_.GetPosition(),_loc76_,0,null,_loc134_.userVo);
                        _loc90_.bleedPos = new Point(_loc134_.GetPosition().x + Math.random() * 20,_loc134_.GetPosition().y - 60 - Math.random() * 20);
                        _loc90_.bleedPos = BScene(GameFrame.scene).localToGlobal(_loc90_.bleedPos);
                        if(!_loc134_.userVo.configVo.bleedOffset)
                        {
                           _loc134_.userVo.configVo.bleedOffset = new Point(0,-60);
                        }
                        _loc90_.bleedPos = _loc90_.bleedPos.add(new Point(_loc134_.GetDirection().x * _loc134_.userVo.configVo.bleedOffset.x,_loc134_.userVo.configVo.bleedOffset.y));
                        ApplicationFacade.getInstance().sendNotification("NF_ENTITY_ADD_HP",_loc90_);
                     }
                  }
               }
            }
            _loc133_ = BuffManager.getIns().getBuffByType(_loc134_,76);
            _loc5_ = true;
            if(ManEntity(_loc52_) && ManEntity(_loc52_).summonSkill)
            {
               _loc5_ = false;
               if(ManEntity(_loc52_) && ManEntity(_loc52_).summonSkill)
               {
                  _loc5_ = false;
                  if(_loc52_.userVo && _loc52_.userVo.configVo && _loc52_.userVo.configVo.boss == 1 || _loc52_.userVo && _loc52_.userVo.configVo && _loc52_.userVo.configVo.bySuckMp)
                  {
                     _loc5_ = true;
                  }
               }
            }
            if(_loc133_ && _loc133_.config.validSkills && _loc5_)
            {
               _loc5_ = _loc133_.config.validSkills.indexOf(String(this.skill.skillConfig.id)) > -1;
            }
            if(_loc133_ && _loc5_)
            {
               if(_loc133_.config.triggerNum > 0 && skill.addBuff76 < _loc133_.config.triggerNum * skill.atkMax || _loc133_.config.triggerNum < 1)
               {
                  skill.addBuff76++;
                  _loc76_ = _loc133_.config.attributeV1 * (_loc116_.value + this.damageLittleReal) + _loc133_.config.attributeV2;
                  if(_loc134_.userVo.addXiMpUservo)
                  {
                     _loc134_.userVo.addXiMpUservo.updateMp(_loc76_,false,"ximp");
                     if(_loc133_.config.showValueOnHead)
                     {
                        _loc129_ = _loc134_.gameObject.parentGameObject;
                        if(_loc129_ && _loc129_.tags.indexOf("player") > -1)
                        {
                           CommandModelManager.showAddMpNumber(_loc129_.getComponent(CharEntity) as CharEntity,_loc76_,_loc133_.config.numOffset);
                        }
                     }
                  }
               }
            }
            if(_loc52_.buff_huDun)
            {
               _loc116_.value = 0;
            }
            this.damage = _loc116_.value;
            this.damage += _loc134_.GetAddDamage();
            if(_loc114_)
            {
               if(_loc114_ && this.damage < 1)
               {
                  this.damage = 1;
               }
               _loc12_ = _loc52_.userVo.hp / _loc52_.userVo.hpMax;
               if(_loc12_ > 1)
               {
                  _loc12_ = 1;
               }
               if(_loc12_ < 0)
               {
                  _loc12_ = 0;
               }
               this.damage *= _loc134_.GetAddDamageByHpPer(_loc12_,skill.skillConfig);
               this.damage *= _loc52_.GetAddDamageByHpPerByHurt(_loc12_,skill.skillConfig);
               if(_loc52_.isYunXian())
               {
                  this.damage = _loc149_.GetAddDamageByYunXianBuff(this.damage);
               }
            }
            _loc144_ = _loc52_.onDamageBeforeCheckDamgeToFriend(this.damage);
            if(_loc144_ == 0)
            {
               _loc114_ = Boolean(0);
            }
            else
            {
               this.damage = _loc144_;
            }
            if(_loc114_ == false)
            {
               this.damage = 0;
               this.damageLittleReal = 0;
            }
            else if(_loc134_.GetAddDamage() > 0)
            {
               _lastGetAddDamageTime = GameFrame.time;
               GameFrame.juggler.delayCall(_loc134_.SetAddDamage,0.03,0);
            }
            SimpleTextLog.getIns().log2("_tempDamage,,this.damage=" + this.damage,skill.skillConfig.name);
            _tempDamage += this.damage;
            if(_loc52_.buff_huDuns.length > 0)
            {
               _loc102_ = -this.damage;
               _loc33_ = 0;
               while(_loc33_ < _loc52_.buff_huDuns.length)
               {
                  _loc81_ = _loc52_.buff_huDuns[_loc33_].value;
                  _loc52_.buff_huDuns[_loc33_].value += _loc102_;
                  if(_loc52_.buff_huDuns[_loc33_].value <= 0)
                  {
                     _loc52_.buff_huDuns[_loc33_].value = 0;
                     _loc102_ += _loc81_;
                  }
                  if(_loc52_.buff_huDuns[_loc33_].value > 0)
                  {
                     _loc102_ = 0;
                     break;
                  }
                  _loc33_++;
               }
               _loc33_ = _loc52_.buff_huDuns.length - 1;
               while(_loc33_ >= 0)
               {
                  if(_loc52_.buff_huDuns[_loc33_].value <= 0)
                  {
                     _loc52_.buff_huDuns[_loc33_].flagDelete();
                  }
                  _loc33_--;
               }
               this.damage = Math.abs(_loc102_);
            }
            _loc134_.ReleaseBuff(this.skill,_loc52_);
            _loc134_.ReleaseBuffToSelf(this.skill);
            if(_loc73_ && _loc100_.subDamage > 0)
            {
               this.damage *= _loc100_.subDamage;
               this.damageLittleReal *= _loc100_.subDamage;
            }
            _loc71_ = _loc134_.getFixedAdditional(skill);
            _loc145_ = _loc134_.getFixedAdditional2(skill,_loc134_,_loc52_);
            _loc71_ += _loc145_;
            if(_loc71_ > 0)
            {
               this.damage += this.damage * _loc71_;
               this.damageLittleReal += this.damageLittleReal * _loc71_;
            }
            if(this.damage < 1 && this.damage > 0)
            {
               if(GameData.isRelease == false)
               {
                  this.damage = 0;
               }
               else
               {
                  this.damage = 1;
               }
            }
            if(_loc116_.type == 3)
            {
               this.damage = _loc116_.value2;
            }
            else if(_loc91_ && _loc134_.userVo.takeSkills[ActionState.SkillPassive] && _loc134_.userVo.takeSkills[ActionState.SkillPassive].skid == 1303210)
            {
               _loc46_ = GameFrame.battleModelManager.getRandom("触发双倍伤害",false);
               if(_loc46_ <= 0.15)
               {
                  this.damage *= 2;
                  this.damageLittleReal *= 2;
                  _loc116_.damage_double = true;
               }
            }
            if(_loc134_.userVo.charId == 2023 || _loc134_.userVo.charId == 2093)
            {
               _loc37_ = Math.max(_loc134_.userVo.allatk * CommonConfig.lvDamageMaxRotio || 100,UserModelManager.getIns().getExpConfig(_loc134_.userVo.level).atkMax * 50);
               if(this.damage >= _loc37_ && (_loc52_.userVo.isUnionBoss || _loc52_.userVo.isWorldBoss))
               {
                  this.damage = _loc37_;
                  this.damageLittleReal = 0;
               }
            }
            if(_loc114_ && this.damage < 1)
            {
               this.damage = 1;
            }
            if(this.damage < 2)
            {
               this.damage;
            }
            if(_loc52_.GetHuDunMonster())
            {
               _loc102_ = -this.damage;
               _loc130_ = _loc52_.GetHuDunMonster().getComponent(ManEntity) as ManEntity;
               if(_loc130_)
               {
                  _loc47_ = _loc130_.userVo.hp;
                  _loc102_ += _loc47_;
                  if(_loc102_ > 0)
                  {
                     _loc66_ = _loc47_ - _loc102_;
                     GameFrame.battleModelManager.logPetPk(_loc134_.userVo,_loc66_);
                     _loc130_.userVo.SetHp(_loc102_);
                     _loc102_ = 0;
                     this.damage = 0;
                  }
                  else
                  {
                     this.damage = Math.abs(_loc102_);
                     _loc66_ = _loc47_;
                     GameFrame.battleModelManager.logPetPk(_loc134_.userVo,_loc66_);
                     _loc130_.userVo.SetHp(0);
                  }
                  _loc130_.UpdateHpBar();
               }
            }
            if(_loc52_.huDunTwoHurt && _loc52_.huDunTwoHurt.length > 0 && _loc114_ && damage > 0)
            {
               _loc137_ = 0;
               _loc136_ = 0;
               _loc29_ = 0;
               while(_loc29_ < _loc52_.huDunTwoHurt.length)
               {
                  _loc137_ += _loc52_.huDunTwoHurt[_loc29_].attributeV1;
                  _loc136_ = 0;
                  _loc136_ = _loc136_ + _loc52_.huDunTwoHurt[_loc29_].attributeV2;
                  if(_loc136_ > 0)
                  {
                     _loc115_ = [];
                     _loc127_ = GameFrame.battleModelManager.getManNoMeCamp(_loc52_.userVo.campId,false);
                     _loc28_ = 0;
                     while(_loc28_ < _loc127_.length)
                     {
                        _loc115_.push(_loc127_[_loc28_]);
                        _loc28_++;
                     }
                     if(_loc115_.length > 3)
                     {
                        _loc115_.length = 3;
                     }
                     _loc27_ = 0;
                     while(_loc27_ < _loc115_.length)
                     {
                        _loc67_ = GameObject(_loc115_[_loc27_]).getComponent(CharEntity) as CharEntity;
                        if(_loc67_)
                        {
                           _loc10_ = false;
                           for each(var _loc50_:BuffVO in BuffManager.getIns().getEntityBuffs(_loc67_))
                           {
                              if(_loc50_.type == 134)
                              {
                                 _loc10_ = true;
                              }
                           }
                           if(!_loc10_)
                           {
                              _loc63_ = (this.damage + this.damageLittleReal) * (_loc136_ / _loc115_.length);
                              if(_loc63_ < 1)
                              {
                                 _loc63_ = 1;
                              }
                              DamageTrace.apply(_loc67_,-_loc63_,_loc134_,this.skill,"transfer");
                              BuffManager.getIns().createBuffs(_loc52_.huDunTwoHurt[_loc29_].attributeV3,_loc67_,_loc67_);
                              if(_loc52_.huDunTwoHurt[_loc29_].config.showValueOnHead)
                              {
                                 CommandModelManager.showAddHpNumber(_loc67_,-_loc63_,_loc52_.huDunTwoHurt[_loc29_].config.numOffset);
                              }
                           }
                        }
                        _loc27_++;
                     }
                  }
                  _loc29_++;
               }
               if(_loc137_ > 0 && _loc114_)
               {
                  this.damage *= _loc137_;
                  this.damageLittleReal *= _loc137_;
                  if(this.damage < 1)
                  {
                     this.damage = 1;
                  }
               }
            }
            this.damage = _loc52_.CalLastDamge(this.damage);
            _loc78_ = CharEntity(_loc52_).buff_damage_to_hp;
            if(_loc78_.length > 0)
            {
               _loc114_ = false;
               _loc76_ = 0;
               _loc118_ = 0;
               _loc30_ = 0;
               while(_loc30_ < _loc78_.length)
               {
                  _loc40_ = BuffConfigVO(_loc78_[_loc30_].config).attNoValidTags;
                  _loc108_ = true;
                  if(_loc40_ && _loc40_ != "" && _loc40_.length > 0)
                  {
                     _loc138_ = _loc40_.split(";");
                     _loc106_ = 0;
                     while(_loc106_ < _loc138_.length)
                     {
                        if(_loc134_.gameObject.tags.indexOf(_loc138_[_loc106_]) > -1)
                        {
                           _loc108_ = false;
                        }
                        _loc106_++;
                     }
                  }
                  if(_loc108_)
                  {
                     _loc76_ += _loc78_[_loc30_].config.attributeV1 * this.damage + _loc78_[_loc30_].config.attributeV2;
                     _loc118_ += _loc78_[_loc30_].config.attributeV3;
                  }
                  _loc30_++;
               }
               _loc76_ = Math.ceil(_loc76_);
               if(_loc134_.userVo.isQc || _loc134_.userVo.isPk || _loc134_.userVo.isPvP)
               {
                  if(_loc134_.userVo.isPetPk)
                  {
                     _loc76_ *= CommonConfig.petpkHpMaxQualificationIndex;
                     _loc118_ *= CommonConfig.petpkHpMaxQualificationIndex;
                  }
                  else if(_loc134_.userVo.isPetBrawl)
                  {
                     _loc76_ *= CommonConfig.petBattleHpMaxQualificationIndex;
                     _loc118_ *= CommonConfig.petBattleHpMaxQualificationIndex;
                  }
                  else if(_loc134_.userVo.isPvP2)
                  {
                     _loc76_ *= CommonConfig.PVP2reHpQualificationIndex;
                     _loc118_ *= CommonConfig.PVP2reHpQualificationIndex;
                  }
                  else if(_loc134_.userVo.isPvP || _loc134_.userVo.isQc || _loc134_.userVo.isPk)
                  {
                     _loc76_ *= CommonConfig.PVPreHpQualificationIndex;
                     _loc118_ *= CommonConfig.PVPreHpQualificationIndex;
                  }
                  else
                  {
                     _loc76_ *= CommonConfig.pkHpMaxQualificationIndex;
                     _loc118_ *= CommonConfig.pkHpMaxQualificationIndex;
                  }
               }
               if(_loc76_ > _loc118_)
               {
                  _loc76_ = _loc118_;
               }
               if(_loc52_.userVo.getCanAddHp())
               {
                  if(_loc76_ > 0)
                  {
                     _loc76_ = _loc52_.userVo.getHpValue(_loc76_);
                  }
                  _loc52_.userVo.updateHP(_loc76_,false,"buff102");
                  if(_loc76_ > 0)
                  {
                     _loc90_ = new AttackInfoVO(null,_loc134_.GetPosition(),_loc76_,0,null,_loc134_.userVo);
                     _loc90_.bleedPos = new Point(_loc52_.GetPosition().x,_loc52_.GetPosition().y - 60);
                     _loc90_.bleedPos = BScene(GameFrame.scene).localToGlobal(_loc90_.bleedPos);
                     if(!_loc52_.userVo.configVo.bleedOffset)
                     {
                        _loc52_.userVo.configVo.bleedOffset = new Point(0,-60);
                     }
                     _loc90_.bleedPos = _loc90_.bleedPos.add(new Point(_loc52_.GetDirection().x * _loc52_.userVo.configVo.bleedOffset.x,_loc52_.userVo.configVo.bleedOffset.y));
                     ApplicationFacade.getInstance().sendNotification("NF_ENTITY_ADD_HP",_loc90_);
                  }
               }
               this.damage = 0;
            }
            if(this.damage <= 1 && (this.skill.getRealDamagePercent() >= 1 || _loc21_ >= 1))
            {
               this.damage = 0;
            }
            _loc134_.CalLastDmgByAttackEntity(this.damage,_loc52_,skill);
            if(_loc52_.userVo.isUnionBoss == false && _loc52_.userVo.isWorldBoss == false)
            {
               _loc66_ = this.damage + this.damageLittleReal;
               if(this.damage > _loc52_.userVo.hp)
               {
                  _loc66_ = _loc52_.userVo.hp;
               }
               DamageTrace.apply(_loc52_,-(this.damage + this.damageLittleReal),_loc134_,this.skill,"direct");
               _loc52_.CalHurtDamage(this.damage + this.damageLittleReal);
               GameFrame.battleModelManager.logPetPk(_loc134_.userVo,_loc66_);
            }
            _loc133_ = BuffManager.getIns().getBuffByType(_loc134_,761);
            _loc5_ = true;
            if(ManEntity(_loc52_) && ManEntity(_loc52_).summonSkill)
            {
               _loc5_ = false;
               if(_loc52_.userVo && _loc52_.userVo.configVo && _loc52_.userVo.configVo.bySuckMp)
               {
                  _loc5_ = true;
               }
            }
            if(_loc133_ && _loc133_.config.validSkills)
            {
               _loc5_ = _loc133_.config.validSkills.indexOf(String(this.skill.skillConfig.id)) > -1;
            }
            if(_loc133_ && _loc5_ && _loc114_)
            {
               if(_loc133_.config.triggerNum > 0 && skill.addBuff761 < _loc133_.config.triggerNum * skill.atkMax || _loc133_.config.triggerNum < 1)
               {
                  skill.addBuff761++;
                  _loc76_ = _loc133_.config.attributeV1 * (this.damage + this.damageLittleReal) + _loc133_.config.attributeV2;
                  if(_loc134_.userVo)
                  {
                     _loc134_.userVo.updateMp(_loc76_,false,"ximp2");
                     if(_loc133_.config.showValueOnHead)
                     {
                        _loc129_ = _loc134_.gameObject;
                        if(_loc129_ && _loc129_.tags.indexOf("player") > -1)
                        {
                           CommandModelManager.showAddMpNumber(_loc129_.getComponent(CharEntity) as CharEntity,_loc76_,_loc133_.config.numOffset);
                        }
                     }
                  }
               }
            }
            _loc35_ = Number(EntityBase(_loc52_).userVo.getBuffProperty("fangShang"));
            _loc53_ = _loc52_.GetFansShangByBuff(_loc134_);
            _loc35_ += _loc53_[0];
            _loc99_ = _loc35_ * (this.damage + this.damageLittleReal);
            _loc84_ = Number(_loc53_[1]);
            if(_loc84_ > 0)
            {
               if(_loc99_ > _loc52_.userVo.allatk * _loc84_)
               {
                  _loc99_ = _loc52_.userVo.allatk * _loc84_;
               }
            }
            _loc117_ = _loc52_.GetFansShangByBuff2(_loc134_,skill);
            if(skill.notTriggerFangsan152)
            {
               _loc117_ = 0;
            }
            _loc99_ += _loc117_;
            if(_loc134_.userVo && _loc134_.userVo.configVo && _loc134_.userVo.configVo.superMan)
            {
               _loc99_ = 0;
            }
            if(skill.skillConfig.owner == "weaponSpirit")
            {
               _loc99_ = 0;
            }
            if(_loc134_.isRealWuDi())
            {
               _loc99_ = 0;
            }
            if(_loc99_ > 0)
            {
               if(_loc134_.userVo.isUnionBoss == false && _loc134_.userVo.isWorldBoss == false)
               {
                  _loc66_ = _loc99_;
                  if(_loc99_ > _loc134_.userVo.hp)
                  {
                     _loc99_ = _loc134_.userVo.hp;
                  }
                  DamageTrace.apply(_loc134_,-_loc99_,_loc52_,this.skill,"reflect");
                  _loc134_.CalHurtDamage(_loc99_);
                  GameFrame.battleModelManager.logPetPk(_loc52_.userVo,_loc66_);
               }
               _loc41_ = new AttackInfoVO(_loc134_.GetPosition().clone(),_loc134_.GetPosition().clone(),_loc99_,_loc116_.type,_loc134_.userVo,_loc134_.userVo);
               _loc41_.bleedPos = new Point(_loc41_.hurtPos.x,_loc41_.hurtPos.y - 60);
               _loc41_.bleedPos = BScene(GameFrame.scene).localToGlobal(_loc41_.bleedPos);
               _loc41_.damage_double = _loc116_.damage_double;
               if(!_loc134_.userVo.configVo.bleedOffset)
               {
                  _loc134_.userVo.configVo.bleedOffset = new Point(0,-60);
               }
               _loc41_.bleedPos = _loc41_.bleedPos.add(new Point(_loc134_.GetDirection().x * _loc134_.userVo.configVo.bleedOffset.x,_loc134_.userVo.configVo.bleedOffset.y));
               if(_loc134_.userVo.isMe || _loc134_.userVo.isMe == false && _loc134_.isHide == false)
               {
                  ApplicationFacade.getInstance().sendNotification("NF_ENTITY_HURT",_loc41_);
               }
            }
            if(_loc52_.getParentDamage() > 0)
            {
               if(_loc52_.gameObject.parentGameObject)
               {
                  _loc23_ = _loc52_.gameObject.parentGameObject.getComponent(CharEntity) as CharEntity;
                  if(_loc23_)
                  {
                     if(_loc23_.userVo.isUnionBoss == false && _loc23_.userVo.isWorldBoss == false)
                     {
                        _loc66_ = _loc34_ = -(this.damage + this.damageLittleReal) * _loc52_.getParentDamage();
                        if(_loc66_ > _loc23_.userVo.hp)
                        {
                           _loc66_ = _loc23_.userVo.hp;
                        }
                        DamageTrace.apply(_loc23_,_loc34_,_loc134_,this.skill,"parent-transfer");
                        _loc23_.CalHurtDamage(_loc34_);
                        GameFrame.battleModelManager.logPetPk(_loc134_.userVo,_loc66_);
                     }
                     _loc41_ = new AttackInfoVO(_loc134_.GetPosition().clone(),_loc23_.GetPosition().clone(),this.damage,_loc116_.type,_loc134_.userVo,_loc23_.userVo);
                     _loc41_.bleedPos = new Point(_loc41_.hurtPos.x,_loc41_.hurtPos.y - 60);
                     _loc41_.bleedPos = BScene(GameFrame.scene).localToGlobal(_loc41_.bleedPos);
                     _loc41_.damage_double = _loc116_.damage_double;
                     if(!_loc23_.userVo.configVo.bleedOffset)
                     {
                        _loc23_.userVo.configVo.bleedOffset = new Point(0,-60);
                     }
                     _loc41_.bleedPos = _loc41_.bleedPos.add(new Point(_loc23_.GetDirection().x * _loc23_.userVo.configVo.bleedOffset.x,_loc23_.userVo.configVo.bleedOffset.y));
                     if(_loc23_.userVo.isMe || _loc23_.userVo.isMe == false && _loc23_.isHide == false)
                     {
                        ApplicationFacade.getInstance().sendNotification("NF_ENTITY_HURT",_loc41_);
                     }
                  }
               }
            }
            if(_loc52_.isBati() == false || skill.mustStiff)
            {
               if(_loc48_)
               {
                  if(isNaN(_loc100_.stiff) || _loc100_.stiff < 0)
                  {
                     _loc100_.stiff = 1;
                  }
                  _loc52_.StiffBlock(_loc100_.stiff,_loc100_.hurtPlayerCompleteToNextAction);
                  _loc52_.TargetMove(skill,-1,0);
                  _loc112_ = String(_loc100_.atkMove).split(";");
                  _loc140_ = int(_loc112_[0]);
                  _loc113_ = int(_loc112_[1]);
                  _loc140_ *= _loc52_.GetDirection().x;
                  if(_loc134_ is CharEntity)
                  {
                     if(CharEntity(_loc134_).currentStateID == skill.currentStateID)
                     {
                        _loc134_.AtkMove(_loc112_[2],_loc140_,_loc113_);
                     }
                  }
                  _loc101_ = _loc52_.gameObject.getComponent(JianRuoPanShi) as JianRuoPanShi;
                  if(_loc101_)
                  {
                     _loc101_.AddPowerByBlock();
                  }
               }
               else
               {
                  _loc147_ = true;
                  _loc6_ = true;
                  if(_loc52_.stiffTimer && skill.skillConfig && skill.skillConfig.id == 1004210)
                  {
                     _loc87_ = _loc52_.stiffTimer.totalTime - _loc52_.stiffTimer.currentTime;
                     if(_loc87_ > skill.stiff)
                     {
                        _loc147_ = false;
                     }
                  }
                  if(_loc52_.stiffTimer && skill.skillConfig.stiffPriority < _loc52_.stiffPriority)
                  {
                     _loc147_ = false;
                     _loc6_ = false;
                  }
                  _loc82_ = skill.stiff;
                  if(skill.pvpStiff > 0)
                  {
                     if(_loc52_.userVo.isPvP || _loc52_.userVo.isPvP2)
                     {
                        _loc82_ = skill.pvpStiff;
                     }
                  }
                  if(_loc82_ > 0 && _loc147_)
                  {
                     _loc52_.Stiff(_loc82_,skill);
                  }
                  if(_loc6_)
                  {
                     _loc52_.TargetMove(skill,-1,-1);
                  }
               }
            }
            if(skill.targetTrans && skill.targetTransType > 0)
            {
               _loc39_ = _loc134_.GetPosition().x;
               _loc18_ = _loc134_.GetPosition().y;
               if(skill.targetTransType == 1 || skill.summonCoordType == 20)
               {
                  _loc39_ += skill.targetTrans.x * _loc134_.GetDirection().x;
                  _loc18_ += skill.targetTrans.y;
               }
               else if(skill.targetTransType == 2)
               {
                  _loc39_ = skill.targetTrans.x + _loc134_.gameObject.screenRangeConfigVo.x;
                  _loc18_ = skill.targetTrans.y + _loc134_.gameObject.screenRangeConfigVo.y;
               }
               else if(skill.targetTransType == 3)
               {
                  _loc39_ = skill.targetTrans.x + skill.targetTrans.width * GameFrame.battleModelManager.getRandom("Skill11Control1") + _loc134_.gameObject.screenRangeConfigVo.x;
                  _loc18_ = skill.targetTrans.y + skill.targetTrans.height * GameFrame.battleModelManager.getRandom("Skill11Control1") + _loc134_.gameObject.screenRangeConfigVo.y;
               }
               if(_loc52_.gameObject.tags.indexOf("player") > -1 || _loc52_.gameObject.tags.indexOf("horse") > -1)
               {
                  if(BattleMapBase.Ins)
                  {
                     if(BattleMapBase.Ins.roleLeftWallPos)
                     {
                        if(_loc39_ > BattleMapBase.Ins.roleLeftWallPos.x - 10)
                        {
                           _loc39_ = BattleMapBase.Ins.roleLeftWallPos.x - 10;
                        }
                     }
                     if(BattleMapBase.Ins.roleRightWallPos)
                     {
                        if(_loc39_ < BattleMapBase.Ins.roleRightWallPos.x + 10)
                        {
                           _loc39_ = BattleMapBase.Ins.roleRightWallPos.x + 10;
                        }
                     }
                  }
               }
               _loc52_.gameObject.setPosition(Vector2D.weak(_loc39_,_loc18_));
            }
            _loc80_ = 0;
            if(skill.skillConfig.addPowerNum != 0 && _loc52_ && _loc52_.userVo && (_loc52_.userVo.type == "role" || _loc52_.userVo.type == "horse"))
            {
               if(ManEntity(_loc52_) && ManEntity(_loc52_).summonSkill == null)
               {
                  if(Math.abs(skill.skillConfig.currPowerNum) < skill.skillConfig.addPowerMax)
                  {
                     skill.skillConfig.currPowerNum += skill.skillConfig.addPowerNum;
                     UserVO(_loc134_.userVo).UpdatePower(skill.skillConfig.addPowerNum);
                     UserVO(_loc52_.userVo).hurtPowerNum = UserVO(_loc52_.userVo).hurtPowerNum + skill.skillConfig.addPowerNum;
                     if(_loc134_.userVo.addPowerUservo)
                     {
                        UserVO(_loc134_.userVo.addPowerUservo).UpdatePower(skill.skillConfig.addPowerNum);
                     }
                     _loc80_ = skill.skillConfig.addPowerNum;
                     if(UserVO(_loc134_.userVo).currPowerNum >= _loc134_.userVo.configVo.powerMax)
                     {
                        UserVO(_loc134_.userVo).currPowerNum = _loc134_.userVo.configVo.powerMax;
                     }
                     else if(UserVO(_loc134_.userVo).currPowerNum < 0)
                     {
                        UserVO(_loc134_.userVo).currPowerNum = 0;
                     }
                  }
               }
            }
            _loc77_ = 1;
            if(CharEntity(_loc134_).buff_protect_score_attack)
            {
               _loc77_ = Number(CharEntity(_loc134_).buff_protect_score_attack.attributeV1);
            }
            if(CharEntity(_loc52_))
            {
               _loc56_ = 0;
               if(CharEntity(_loc52_).buff_add_to_attack)
               {
                  _loc20_ = CharEntity(_loc52_).buff_add_to_attack.config.attributeT.split(";");
                  _loc56_ = 0;
                  while(_loc56_ < _loc20_.length)
                  {
                     BuffManager.getIns().createBuffs(_loc20_[_loc56_],_loc52_,_loc134_);
                     _loc56_++;
                  }
               }
               if(CharEntity(_loc52_).buff_add_to_hurts)
               {
                  _loc19_ = [];
                  _loc70_ = 0;
                  while(_loc70_ < CharEntity(_loc52_).buff_add_to_hurts.length)
                  {
                     if(CharEntity(_loc52_).buff_add_to_hurts[_loc70_].config.attributeVs && CharEntity(_loc52_).buff_add_to_hurts[_loc70_].config.attributeVs.length > 0)
                     {
                        _loc20_ = CharEntity(_loc52_).buff_add_to_hurts[_loc70_].config.attributeVs;
                        _loc19_.push(CharEntity(_loc52_).buff_add_to_hurts[_loc70_]);
                     }
                     else
                     {
                        _loc20_ = CharEntity(_loc52_).buff_add_to_hurts[_loc70_].config.attributeT.split(";");
                     }
                     _loc56_ = 0;
                     while(_loc56_ < _loc20_.length)
                     {
                        BuffManager.getIns().createBuffs(_loc20_[_loc56_],_loc52_,_loc52_);
                        _loc56_++;
                     }
                     _loc70_++;
                  }
                  while(_loc19_.length > 0)
                  {
                     BuffManager.getIns().delBuff(_loc19_.pop());
                  }
               }
               if(CharEntity(_loc52_).buff_damage_to_mp)
               {
                  _loc20_ = CharEntity(_loc52_).buff_damage_to_mp;
                  _loc62_ = 0;
                  _loc56_ = 0;
                  while(_loc56_ < _loc20_.length)
                  {
                     _loc62_ = int(_loc20_[_loc60_].value);
                     if(_loc62_ > 0)
                     {
                        _loc123_ = _loc62_;
                        _loc123_ = (this.damage + this.damageLittleReal) / _loc123_;
                        _loc52_.userVo.updateMp(_loc123_,true,"addmp111");
                        if(_loc20_[0].config.showValueOnHead)
                        {
                           CommandModelManager.showAddMpNumber(CharEntity(_loc52_),_loc123_,_loc20_[0].config.numOffset);
                        }
                     }
                     _loc56_++;
                  }
               }
            }
            if(CharEntity(_loc134_))
            {
               if(CharEntity(_loc134_).buff_gailvs)
               {
                  _loc20_ = CharEntity(_loc134_).buff_gailvs;
                  _loc56_ = 0;
                  for(; _loc56_ < _loc20_.length; _loc56_++)
                  {
                     if(GameFrame.battleModelManager.getRandom("bb") <= BuffConfigVO(_loc20_[_loc56_].config).attributeV1)
                     {
                        if(BuffConfigVO(_loc20_[_loc56_].config) && BuffConfigVO(_loc20_[_loc56_].config).targets)
                        {
                           if(BuffConfigVO(_loc20_[_loc56_].config).triggerByHurtTargets.indexOf("0") == -1)
                           {
                              if(BuffConfigVO(_loc20_[_loc56_].config).triggerByHurtTargets.indexOf(_loc52_.gameObject.buffTagetType) < 0)
                              {
                                 continue;
                              }
                           }
                        }
                        if(BuffConfigVO(_loc20_[_loc56_].config).attributeV2 == 1)
                        {
                           if(BuffConfigVO(_loc20_[_loc56_].config).toWho == 2)
                           {
                              BuffManager.getIns().createBuffs(_loc20_[_loc56_].config.attributeV3,_loc134_,_loc52_);
                           }
                           else if(BuffConfigVO(_loc20_[_loc56_].config).toWho == 1)
                           {
                              if(_loc20_[_loc56_].config.validSkills && _loc20_[_loc56_].config.validSkills.length > 0)
                              {
                                 if(_loc20_[_loc56_].config.validSkills.indexOf(String(skill.skillConfig.id)) > -1)
                                 {
                                    BuffManager.getIns().createBuffs(_loc20_[_loc56_].config.attributeV3,_loc134_,_loc134_);
                                 }
                              }
                              else
                              {
                                 BuffManager.getIns().createBuffs(_loc20_[_loc56_].config.attributeV3,_loc134_,_loc134_);
                              }
                           }
                        }
                        else if(BuffConfigVO(_loc20_[_loc56_].config).attributeV2 == 4)
                        {
                           BuffManager.getIns().createBuffs(_loc20_[_loc56_].config.attributeV3,_loc134_,_loc52_);
                        }
                        else if(BuffConfigVO(_loc20_[_loc56_].config).attributeV2 == 5)
                        {
                           if(_loc20_[_loc56_].config.validSkills && _loc20_[_loc56_].config.validSkills.length > 0)
                           {
                              if(_loc20_[_loc56_].config.validSkills.indexOf(String(skill.skillConfig.id)) > -1)
                              {
                                 BuffManager.getIns().createBuffs(_loc20_[_loc56_].config.attributeV3,_loc134_,_loc52_);
                              }
                           }
                           else
                           {
                              BuffManager.getIns().createBuffs(_loc20_[_loc56_].config.attributeV3,_loc134_,_loc52_);
                           }
                        }
                        else if(BuffConfigVO(_loc20_[_loc56_].config).attributeV2 == 7)
                        {
                           if(_loc114_)
                           {
                              BuffManager.getIns().createBuffs(_loc20_[_loc56_].config.attributeV3,_loc134_,_loc52_);
                           }
                        }
                     }
                  }
               }
               if(CharEntity(_loc134_).buff_hitManAddBuff.length > 0 && skill.hitCalNum < 1)
               {
                  _loc20_ = CharEntity(_loc134_).buff_hitManAddBuff;
                  _loc56_ = 0;
                  while(_loc56_ < _loc20_.length)
                  {
                     if(GameFrame.battleModelManager.getRandom("bb") <= BuffConfigVO(_loc20_[_loc56_].config).attributeV1)
                     {
                        skill.hitCalNum = 1;
                        if(BuffConfigVO(_loc20_[_loc56_].config).toWho == 1)
                        {
                           if(_loc134_ is MagicWeaponEntity)
                           {
                              _loc51_ = _loc134_ as MagicWeaponEntity;
                              _loc96_ = GameFrame.battleModelManager.getEntityByUservoId(_loc51_.parUserVo.Id);
                              if(_loc96_)
                              {
                                 _loc83_ = _loc96_.getComponent(CharEntity) as CharEntity;
                                 if(_loc83_)
                                 {
                                    BuffManager.getIns().createBuffs(_loc20_[_loc56_].config.attributeV3,_loc83_,_loc83_);
                                 }
                              }
                           }
                           else
                           {
                              BuffManager.getIns().createBuffs(_loc20_[_loc56_].config.attributeV3,_loc134_,_loc134_);
                           }
                        }
                        else if(BuffConfigVO(_loc20_[_loc56_].config).toWho == 2)
                        {
                           BuffManager.getIns().createBuffs(_loc20_[_loc56_].config.attributeV3,_loc134_,_loc52_);
                        }
                     }
                     _loc56_++;
                  }
               }
            }
            if(CharEntity(_loc52_))
            {
               _loc142_ = true;
               if(skill.skillConfig.owner == "weaponSpirit")
               {
                  _loc142_ = false;
               }
               if(CharEntity(_loc52_).buff_gailvs && _loc142_)
               {
                  _loc20_ = CharEntity(_loc52_).buff_gailvs;
                  _loc56_ = 0;
                  for(; _loc56_ < _loc20_.length; _loc56_++)
                  {
                     _loc122_ = false;
                     if(GameFrame.battleModelManager.getRandom("bb") <= BuffConfigVO(_loc20_[_loc56_].config).attributeV1)
                     {
                        if(BuffConfigVO(_loc20_[_loc56_].config).attributeV2 == 3 || BuffConfigVO(_loc20_[_loc56_].config).attributeV2 == 6)
                        {
                           if(BuffConfigVO(_loc20_[_loc56_].config).attributeV2 == 6)
                           {
                              if(this.damage + this.damageLittleReal == 0)
                              {
                                 continue;
                              }
                           }
                           if(BuffConfigVO(_loc20_[_loc56_].config).toWho == 2 && _loc134_.gameObject.tag != "magicWeapon")
                           {
                              _loc108_ = true;
                              _loc40_ = BuffConfigVO(_loc20_[_loc56_].config).attNoValidTags;
                              if(_loc40_ && _loc40_ != "" && _loc40_.length > 0)
                              {
                                 _loc138_ = _loc40_.split(";");
                                 _loc32_ = 0;
                                 while(_loc32_ < _loc138_.length)
                                 {
                                    if(_loc134_.gameObject.tags.indexOf(_loc138_[_loc32_]) > -1)
                                    {
                                       _loc108_ = false;
                                    }
                                    _loc32_++;
                                 }
                              }
                              if(_loc108_)
                              {
                                 _loc122_ = true;
                                 BuffManager.getIns().createBuffs(_loc20_[_loc56_].config.attributeV3,_loc52_,_loc134_);
                              }
                           }
                           else if(BuffConfigVO(_loc20_[_loc56_].config).toWho == 1)
                           {
                              _loc108_ = true;
                              _loc40_ = BuffConfigVO(_loc20_[_loc56_].config).attNoValidTags;
                              if(_loc40_ && _loc40_ != "" && _loc40_.length > 0)
                              {
                                 _loc138_ = _loc40_.split(";");
                                 _loc32_ = 0;
                                 while(_loc32_ < _loc138_.length)
                                 {
                                    if(_loc134_.gameObject.tags.indexOf(_loc138_[_loc32_]) > -1)
                                    {
                                       _loc108_ = false;
                                    }
                                    _loc32_++;
                                 }
                              }
                              if(_loc108_)
                              {
                                 _loc122_ = true;
                                 BuffManager.getIns().createBuffs(_loc20_[_loc56_].config.attributeV3,_loc52_,_loc52_);
                              }
                           }
                           if(_loc122_)
                           {
                              _loc111_ = _loc20_[_loc56_];
                              if(_loc111_.isDeleteStackAfterTrigger)
                              {
                                 _loc111_.removeStack();
                              }
                           }
                        }
                     }
                  }
               }
               if(CharEntity(_loc52_).buff_stackSettles)
               {
                  _loc20_ = CharEntity(_loc52_).buff_stackSettles;
                  _loc56_ = 0;
                  while(_loc56_ < _loc20_.length)
                  {
                     _loc56_++;
                  }
               }
            }
            if(_loc114_ == false)
            {
               _loc77_ = 0;
               this.damageLittleReal = 0;
            }
            if(_loc77_ != 0)
            {
               if(BattleModelManager.getIns().levelInfo && BattleLevelParam(BattleModelManager.getIns().levelInfo).isUnionBoss)
               {
                  if(_loc134_ && _loc134_.userVo && _loc134_.userVo.isRobot)
                  {
                     _loc77_ = 0;
                  }
               }
               if(BattleModelManager.getIns().levelInfo && BattleLevelParam(BattleModelManager.getIns().levelInfo).isWorldBoss)
               {
                  if(_loc134_ && _loc134_.userVo && _loc134_.userVo.isRobot)
                  {
                     _loc77_ = 0;
                  }
               }
            }
            if(_loc52_.userVo.isPvP || _loc52_.userVo.isQc)
            {
               if(!(this.damage + this.damageLittleReal == 0 && skill.noDamageNoHurtTime || skill.noRestProtectTime))
               {
                  _loc52_.userVo.lastHurtedTime = GameFrame.time;
               }
               _loc52_.userVo.nowProScore += int((this.damage + this.damageLittleReal) / _loc52_.userVo.hpMax * CommonConfig.PvpHpProtect);
            }
            _loc52_.CheckProtect(this.skill,_loc77_);
            if(!(this.damage + this.damageLittleReal == 0 && skill.noDamageNoHurtTime || skill.noRestProtectTime))
            {
               _loc52_.userVo.lastHurtedTime = GameFrame.time;
            }
            if(skill.shakeOnHit)
            {
               Camera2.Ins.Shake();
            }
            if(skill.hasHitEffect)
            {
               _loc52_.addHurtEffect(_loc52_.userVo.configVo.hitEffOffset.clone());
            }
            _loc52_.addHurtColorEffect();
            _loc41_ = new AttackInfoVO(_loc134_.GetPosition().clone(),_loc52_.GetPosition().clone(),this.damage,_loc116_.type,_loc134_.userVo,_loc52_.userVo);
            _loc41_.bleedPos = new Point(_loc41_.hurtPos.x,_loc41_.hurtPos.y - 60);
            _loc41_.bleedPos = BScene(GameFrame.scene).localToGlobal(_loc41_.bleedPos);
            _loc41_.damage_double = _loc116_.damage_double;
            _loc41_.skill = skill;
            _loc41_.damageLittleReal = this.damageLittleReal;
            if(!_loc52_.userVo.configVo.bleedOffset)
            {
               _loc52_.userVo.configVo.bleedOffset = new Point(0,-60);
            }
            _loc41_.bleedPos = _loc41_.bleedPos.add(new Point(_loc52_.GetDirection().x * _loc52_.userVo.configVo.bleedOffset.x,_loc52_.userVo.configVo.bleedOffset.y));
            if(_loc52_.userVo.isMe || _loc52_.userVo.isMe == false && _loc52_.isHide == false)
            {
               ApplicationFacade.getInstance().sendNotification("NF_ENTITY_HURT",_loc41_);
            }
            ApplicationFacade.getInstance().sendNotification("NF_ENTITY_HIT",_loc41_);
            _attinfos.push(_loc41_);
            _loc134_.onAttacked(skill,_loc52_,_loc41_);
            _loc52_.onHurted(_loc134_,skill,_loc41_);
            _loc134_.releaseMagicTG(skill,_loc52_);
            if(_loc134_.userVo.charId == 2062 || _loc134_.userVo.charId == 2034)
            {
               if(_loc134_.gameObject && _loc134_.gameObject.parentGameObject)
               {
                  _loc109_ = _loc134_.gameObject.parentGameObject.getComponent(CharEntity) as CharEntity;
                  if(_loc109_)
                  {
                     _loc109_.releaseMagicTGBySon(skill,_loc134_,_loc52_);
                  }
               }
            }
            _loc120_ = GameObject.FindGameObjectByName("DamageControlItem");
            if(_loc120_)
            {
               _loc43_ = _loc120_.getComponent(DamageControlItemHander) as DamageControlItemHander;
               _loc43_.OnDamage(_loc134_,_loc52_,skill,damage,_loc80_);
            }
            if(BattleModelManager.getIns().levelInfo.isXingDou)
            {
               ApplicationFacade.getInstance().sendNotification("CMD_ON_DAMAGE_XingDou",{
                  "attinfo":_loc41_,
                  "att":_loc134_,
                  "hur":_loc52_
               });
            }
            if(BattleModelManager.getIns().levelInfo && BattleLevelParam(BattleModelManager.getIns().levelInfo).isUnionBoss)
            {
               _loc68_ = false;
               if(_loc134_.GetParent() && CharEntity(_loc134_.GetParent()).userVo && CharEntity(_loc134_.GetParent()).userVo.isMe)
               {
                  _loc68_ = true;
               }
               if(!_loc68_)
               {
                  if(_loc134_.GetParent() && CharEntity(_loc134_.GetParent()).userVo && CharEntity(_loc134_.GetParent()).userVo.parent && CharEntity(_loc134_.GetParent()).userVo.parent.isMe)
                  {
                     _loc68_ = true;
                  }
               }
               if(_loc134_.userVo.isMe || _loc68_)
               {
                  _loc52_.CalHurtDamage(this.damage + this.damageLittleReal);
                  ApplicationFacade.getInstance().sendNotification("CMD_UNION_BODD_SEND_DAMGE",{"damage":this.damage + this.damageLittleReal});
               }
            }
            else if(BattleModelManager.getIns().levelInfo && BattleLevelParam(BattleModelManager.getIns().levelInfo).isWorldBoss)
            {
               _loc68_ = false;
               if(_loc134_.GetParent() && CharEntity(_loc134_.GetParent()).userVo && CharEntity(_loc134_.GetParent()).userVo.isMe)
               {
                  _loc68_ = true;
               }
               if(!_loc68_)
               {
                  if(_loc134_.GetParent() && CharEntity(_loc134_.GetParent()).userVo && CharEntity(_loc134_.GetParent()).userVo.parent && CharEntity(_loc134_.GetParent()).userVo.parent.isMe)
                  {
                     _loc68_ = true;
                  }
               }
               if(_loc52_.userVo.isWorldBoss == true)
               {
                  if(_loc134_.userVo.isMe || _loc68_)
                  {
                     _loc52_.CalHurtDamage(this.damage + this.damageLittleReal);
                     ApplicationFacade.getInstance().sendNotification("CMD_WORLD_BODD_SEND_DAMGE",{"damage":this.damage + this.damageLittleReal});
                  }
               }
            }
            _loc98_ = ResourceManager.getIns().getAssetURLByName("sound");
            _loc36_ = "hit";
            MusicManager.getIns().playSoundEffect(_loc98_,_loc36_);
            GameFrame.battleModelManager.addAttackInfo(_loc41_);
            if(skill.attackedSwitchAction != null || skill.attackedSwitchActions != null)
            {
               _loc45_ = 1;
               if(isNaN(skill.attackedSwitchProbability) == false)
               {
                  _loc45_ = skill.attackedSwitchProbability >= GameFrame.battleModelManager.getRandom("attackedSwitchAction") ? 1 : 0;
               }
               if(_loc45_ > 0)
               {
                  if(isNaN(skill.attackedSwitchProbability))
                  {
                     _loc3_ = true;
                  }
                  else if(!_switchActionDelay)
                  {
                     _loc3_ = true;
                  }
                  if(_loc3_)
                  {
                     if(_loc134_.CanSwitchAction == false)
                     {
                        _loc3_ = false;
                     }
                  }
                  if(_loc3_)
                  {
                     if(_switchActionDelay)
                     {
                        GameFrame.juggler.remove(_switchActionDelay);
                        _switchActionDelay = null;
                     }
                     _switchActionDelay = GameFrame.juggler.delayCall(switchAction,skill.attackedSwitchDelay,_loc134_,_loc52_);
                     _loc134_.CanAI = false;
                     _loc134_.PauseCurrentAI();
                  }
               }
            }
            if(isNaN(skill.attackedNextSkillId) == false && skill.attackedNextSkillId > 0)
            {
               CharEntity(_loc134_).RelaseSkillByAttackedNextSkillId(SkillModelManager.getIns().getSkillConfigVOByID(skill.attackedNextSkillId,false),_loc134_.GetPosition().clone(),_loc134_.GetDirection().clone(),_loc52_.gameObject);
            }
            _loc134_.CheckRing(this.skill);
            if(_loc134_ is YJDogEntity)
            {
               _loc79_ = YJDogEntity(_loc134_).parChar as YJ;
               if(_loc79_)
               {
                  _loc79_.CheckRing(this.skill);
               }
            }
            else if(_loc134_ is WJzz)
            {
               _loc42_ = WJzz(_loc134_).GetParent() as WJ;
               if(_loc42_)
               {
                  _loc42_.CheckRing(this.skill);
               }
            }
            else if(_loc134_ is YyDogEntity)
            {
               _loc85_ = YyDogEntity(_loc134_).parChar as Yy;
               if(_loc85_)
               {
                  _loc85_.CheckRing(this.skill);
               }
            }
            else if(_loc134_.userVo.charId == 2054)
            {
               _loc126_ = _loc134_.GetParent() as ManEntity;
               if(_loc126_)
               {
                  _loc126_.CheckRing(this.skill);
               }
            }
            _loc54_ = true;
            _loc15_ = [2031,2032,2042,2043,2052,2053,2034,2061,2062,2033,1700202,1700212,1700213,1700602,1700605,1700603];
            _loc54_ = _loc15_.indexOf(_loc52_.userVo.configVo.id) < 0;
            if(_loc54_ && _loc89_ == false && _loc52_.userVo.isDie && _loc52_ is WJKuiLei == false)
            {
               _loc86_ = UserVO(_loc134_.userVo).getRingLuMo();
               if(_loc86_)
               {
               }
               if(_loc86_)
               {
                  _loc31_ = 0;
                  while(_loc31_ < _loc86_.length)
                  {
                     BuffManager.getIns().createBuffs(_loc86_[_loc31_],_loc134_,_loc134_);
                     _loc31_++;
                  }
               }
            }
         }
         else
         {
            param1.otherGameObject.OnHurt(0);
         }
      }
      
      private function switchAction(param1:EntityBase, param2:EntityBase) : void
      {
         var _loc4_:String = null;
         var _loc3_:int = 0;
         if(param1.CanSwitchAction == false)
         {
            return;
         }
         if(skill.attackedSwitchAction)
         {
            _loc4_ = skill.attackedSwitchAction;
         }
         else if(skill.attackedSwitchActions)
         {
            _loc3_ = skill.attackedSwitchActions.length * GameFrame.battleModelManager.getRandom("switchaction");
            _loc4_ = skill.attackedSwitchActions[_loc3_];
         }
         var _loc5_:ManConfigVO = param2.userVo.configVo;
         if(_loc5_.stopActionByDS)
         {
            param2.ClearCurrentAI();
         }
         param1.ClearCurrentAI();
         param1.ToIdle();
         param1.ToAttack(_loc4_);
         param1.CanAI = true;
         param1.StartCurrentAI();
      }
      
      private function getDamage(param1:EntityBase, param2:EntityBase) : Number
      {
         return 11150;
      }
      
      private function onHurtDelay(param1:SkillParam, param2:Collision2D, param3:EntityBase) : void
      {
         param1.hurtDelay = 0;
         CharEntity(param3).SetHurtDelay(false);
         var _loc5_:ManConfigVO = param3.userVo.configVo;
         var _loc4_:Boolean = getNeedIdle(_loc5_,param3);
         if(_loc4_)
         {
            CharEntity(param3).ToPlayIdle();
         }
         onHurt(param2,true);
      }
      
      private function getNeedIdle(param1:ManConfigVO, param2:EntityBase) : Boolean
      {
         var _loc3_:Boolean = param1.stopActionByDS;
         if(_loc3_ && param1.actionStopActionByDS)
         {
            if(param1.actionStopActionByDS.indexOf(param2.GetCurrentActionState()) > -1)
            {
               _loc3_ = false;
               if(CharEntity(param2).userVo.isPvP || CharEntity(param2).userVo.isPvP2 || CharEntity(param2).userVo.isQc || CharEntity(param2).userVo.isPk)
               {
                  _loc3_ = true;
               }
            }
         }
         return _loc3_;
      }
   }
}

