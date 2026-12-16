package viewers.entitys.enemys
{
   import com.wdcgame.engine.actions.man.ActionState;
   import com.wdcgame.engine.actions.man.SkillEntity;
   import com.wdcgame.engine.animation.DragonBoneAnimator;
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.entitys.CharEntity;
   import com.wdcgame.engine.entitys.EntityBase;
   import com.wdcgame.engine.entitys.controls.skill.Skill5Control;
   import com.wdcgame.engine.entitys.controls.skill.Skill6Control;
   import com.wdcgame.engine.entitys.controls.skill.SkillControl;
   import com.wdcgame.engine.managers.ManCreateManager;
   import com.wdcgame.engine.managers.ManModelManager;
   import com.wdcgame.engine.managers.ManResourceManager;
   import com.wdcgame.engine.managers.ResourceManager;
   import com.wdcgame.engine.model.AttackInfoVO;
   import com.wdcgame.engine.model.ManConfigVO;
   import com.wdcgame.engine.model.ManResourceVO;
   import com.wdcgame.engine.model.ResourceVO;
   import com.wdcgame.engine.model.SkillConfigVO;
   import com.wdcgame.engine.model.SkillParam;
   import com.wdcgame.engine.model.TakeSkillParam;
   import com.wdcgame.engine.model.buff.BuffManager;
   import com.wdcgame.engine.model.buff.BuffVO;
   import com.wdcgame.engine.model.proxy.SkillProxy;
   import com.wdcgame.engine.phys.RigidBody;
   import com.wdcgame.utils.MathUtils;
   import com.wdcgame.utils.SimpleTextLog;
   import com.wdcgame.utils.Vector2D;
   import com.wdcgame.utils.ZSort;
   import com.ywxgame.models.manager.EventManager;
   import dragonBones.Armature;
   import dragonBones.Bone;
   import dragonBones.factories.NativeFactory;
   import models.CheatVO;
   import models.configs.CommonConfig;
   import models.constants.Const;
   import models.managers.UserModelManager;
   import models.proxys.SecretSkillConfigProxy;
   import models.vo.ExpConfigVO;
   import models.vo.UserVO;
   import prefabs.Monster1;
   import prefabs.controls.ManFrameControl;
   import prefabs.scripts.ManEntity;
   import prefabs.scripts.roles.yys.YyDogEntity;
   import xingdou.MazePropVO;
   
   public class E1700801 extends ManEntity
   {
      
      private var _replaceArmatures:Array;
      
      private var _old24SillEntityObj:Object;
      
      private var _skill246_1s:Array;
      
      private var skill10Links:Array = ["skill10_1","skill10_1_1","skill10_1_2","skill10_2","skill10_2_1","skill10_2_2","skill10_3","skill10_3_1","skill10_3_2","skill10_4","skill10_4_1","skill10_4_2","skill10_5","skill10_5_1","skill10_5_2"];
      
      private var _replacePoolArmatures:Array;
      
      private var _skill10_246Total:Number;
      
      private var _skill4_1:GameObject;
      
      private var _skill4_2:GameObject;
      
      private var _skill2_1:GameObject;
      
      private var _skill2_2:GameObject;
      
      private var _skill5AddBuffs:Array;
      
      private var _skill5RemoveBuffs:Array;
      
      private var _dogArr:Array;
      
      private var _needCheck:Boolean = true;
      
      private var _has3811:Array;
      
      private var _destroyPools:Array = [];
      
      private var _skill6_1gameobjectId:Number;
      
      private var takeSkillNames:Array;
      
      private var _skill9_1:GameObject;
      
      private var currPass0Time:int;
      
      private var _manFrameControl:ManFrameControl;
      
      private var _addPowerScale:Number = 1;
      
      private var _poweMax2:Boolean;
      
      private var _poweMax1:Boolean;
      
      private var _skill8_1_2_2:Boolean;
      
      private var _yyonDamgeBySkill5Prop:MazePropVO;
      
      private var dis:Vector2D;
      
      private var skill9_1MoveSpeed:Number;
      
      public function E1700801(param1:Boolean, param2:ManConfigVO, param3:ManResourceVO, param4:Boolean, param5:Boolean, param6:int)
      {
         super(param1,param2,param3,param4,param5,param6);
      }
      
      public function get poweMax1() : Boolean
      {
         return _poweMax1;
      }
      
      public function get poweMax2() : Boolean
      {
         return _poweMax2;
      }
      
      override public function Awake() : void
      {
         this.userVo.xpMax = CommonConfig.xpMax;
         manConfig.runSpeed = 300;
         this._runSpeed = manConfig.runSpeed;
         this._replaceArmatures = [];
         this._replacePoolArmatures = [];
         this._skill246_1s = [];
         this._old24SillEntityObj = {};
         this._has3811 = [0,0,0];
         this.takeSkillNames = [];
         this._dogArr = [];
         super.Awake();
         this._manFrameControl = this.gameObject.getComponent(ManFrameControl) as ManFrameControl;
         if(DragonBoneAnimator(this._animator))
         {
            DragonBoneAnimator(this._animator).fixedTime = true;
         }
         if(!this.manConfig.custom)
         {
            this.manConfig.custom = {};
         }
         this.manConfig.powerMax = this.manConfig.custom.powerMax[0];
         EventManager.on(Const.NF_CHANGE_SKILL,this.onConstNF_CHANGE_SKILL);
         EventManager.on("onDogPhaseUpdate",this.onDogPhaseUpdate);
         this.checkHas3811();
         var _loc1_:Object = {
            1108100:[1108101,1108102,1108103,1108104],
            1108105:[1108106,1108107,1108108,1108109],
            1108111:[1108112,1108113,1108114,1108115],
            1108081:[1108082,1108083,1108084,1108085],
            1108086:[1108087,1108088,1108089,1108091],
            1108031:[1108032,1108033,1108034,1108035]
         };
         this.addXpBySkillIds(_loc1_,this.userVo.configVo.skills);
         _loc1_ = null;
         this.checkPoweMax();
         checkFollowDog();
         dis = Vector2D.getV2(0,0);
      }
      
      private function onDogPhaseUpdate(param1:UserVO) : void
      {
         if(param1.Id == this.userVo.Id)
         {
            _needCheck = true;
         }
      }
      
      private function onConstNF_CHANGE_SKILL(param1:UserVO) : void
      {
         if(param1.Id == this.userVo.Id)
         {
            _needCheck = true;
            checkHas3811();
            checkPoweMax();
         }
      }
      
      override public function breakAction(param1:Object, param2:SkillConfigVO, param3:String) : void
      {
         var _loc4_:Vector.<SkillEntity> = undefined;
         var _loc6_:int = 0;
         var _loc7_:GameObject = null;
         var _loc5_:SkillControl = null;
         if(!param2 && !param3 || param3 == "skillXp")
         {
            _loc4_ = SkillEntity.getByParents(this);
            _loc6_ = 0;
            while(_loc6_ < _loc4_.length)
            {
               _loc7_ = _loc4_[_loc6_].ga;
               if(_loc7_)
               {
                  _loc5_ = _loc7_.getComponent(SkillControl) as Skill5Control;
                  if(_loc5_)
                  {
                     _loc5_.ToTimeUp();
                     _loc7_.advanceTime(0);
                  }
                  _loc5_ = _loc7_.getComponent(Skill6Control) as Skill6Control;
                  if(_loc5_)
                  {
                     _loc5_.ToTimeUp();
                     _loc7_.advanceTime(0);
                  }
               }
               _loc6_++;
            }
            _loc4_.length = 0;
         }
         super.breakAction(param1,param2,param3);
      }
      
      override protected function canUpdateDirection() : Boolean
      {
         if(CurrentState == "skill10")
         {
            if(_animator && _animator.currentFrame >= 6 && _animator.currentFrame <= 21)
            {
               return true;
            }
         }
         return super.canUpdateDirection();
      }
      
      public function getPhase() : int
      {
         var _loc2_:int = 0;
         var _loc1_:int = this.currentPower;
         var _loc3_:int = 0;
         while(_loc1_ >= this.manConfig.custom.power.max[_loc2_])
         {
            _loc3_++;
            _loc2_++;
         }
         return _loc3_;
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         var _loc13_:RigidBody = null;
         var _loc14_:RigidBody = null;
         var _loc10_:RigidBody = null;
         var _loc11_:RigidBody = null;
         var _loc2_:Vector2D = null;
         var _loc12_:Number = NaN;
         var _loc3_:Number = NaN;
         var _loc9_:Vector.<BuffVO> = undefined;
         var _loc7_:int = 0;
         var _loc8_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc4_:SkillParam = null;
         super.doInAdvance(param1);
         if(_skill2_1 && _skill2_2)
         {
            _loc13_ = _skill2_1.getComponent(RigidBody) as RigidBody;
            _loc14_ = _skill2_2.getComponent(RigidBody) as RigidBody;
            if(_loc13_ && _loc14_)
            {
               _loc13_.Velocity = _loc14_.Velocity;
            }
         }
         if(_skill4_1 && _skill4_2)
         {
            _loc10_ = _skill4_1.getComponent(RigidBody) as RigidBody;
            _loc11_ = _skill4_2.getComponent(RigidBody) as RigidBody;
            if(_loc10_ && _loc11_)
            {
               _loc10_.Velocity = _loc11_.Velocity;
            }
         }
         if(_skill9_1)
         {
            if(_skill9_1.deleted)
            {
               _skill9_1 = null;
            }
            else
            {
               _loc2_ = _skill9_1.Position;
               dis.x = this.GetPosition().x - _loc2_.x;
               dis.y = this.GetPosition().y - _loc2_.y;
               _loc12_ = dis.angle;
               _loc3_ = skill9_1MoveSpeed;
               if(dis.length < skill9_1MoveSpeed * param1)
               {
                  _loc3_ = 0;
               }
               dis.x = _loc3_ * Math.cos(_loc12_) * param1;
               dis.y = _loc3_ * Math.sin(_loc12_) * param1;
               _loc2_.x += dis.x;
               _loc2_.y += dis.y;
               _skill9_1.setPosition(_loc2_);
            }
         }
         if(CurrentState != "skill5" && this._skill5RemoveBuffs)
         {
            _loc9_ = BuffManager.getIns().getEntityBuffs(this);
            _loc7_ = 0;
            while(_loc7_ < this._skill5RemoveBuffs.length)
            {
               _loc8_ = int(this._skill5RemoveBuffs[_loc7_][0]);
               _loc5_ = 0;
               while(_loc5_ < _loc9_.length)
               {
                  if(String(_loc9_[_loc5_].config.id).indexOf(_loc8_ + "") == 0)
                  {
                     BuffManager.getIns().delBuff(_loc9_[_loc5_]);
                     _loc9_.splice(_loc5_,1);
                     break;
                  }
                  _loc5_++;
               }
               _loc7_++;
            }
            this._skill5RemoveBuffs = null;
         }
         if(!isDie && _needCheck)
         {
            checkFollowDog();
            _needCheck = false;
         }
         _loc6_ = 0;
         while(_loc6_ < this._destroyPools.length)
         {
            _loc4_ = this._destroyPools[_loc6_];
            this._replacePoolArmatures.push(_loc4_.otherdata.wqar);
            _loc4_.otherdata.wqar.slot.childArmature = null;
            delete _loc4_.otherdata.wqar;
            _loc6_++;
         }
         this._destroyPools.length = 0;
      }
      
      override protected function doIn1Second() : void
      {
         var _loc1_:Array = null;
         var _loc3_:int = 0;
         super.doIn1Second();
         var _loc2_:SkillConfigVO = this.getSkillConfigVo(ActionState.SkillPassive);
         if(_loc2_ && _loc2_.id == 1308010)
         {
            if(_loc2_.custom)
            {
               this.currPass0Time += 1;
               if(this.currPass0Time >= _loc2_.custom.cd)
               {
                  this.currPass0Time = 0;
                  _loc1_ = _loc2_.getMybuff();
                  if(_loc1_)
                  {
                     _loc3_ = 0;
                     while(_loc3_ < _loc1_.length)
                     {
                        BuffManager.getIns().createBuffs(_loc1_[_loc3_],this,null);
                        _loc3_++;
                     }
                  }
               }
            }
         }
      }
      
      override public function OnCreateSkill(param1:GameObject, param2:RigidBody, param3:SkillParam) : void
      {
         var _loc5_:GameObject = null;
         var _loc14_:DragonBoneAnimator = null;
         var _loc10_:Armature = null;
         var _loc6_:Bone = null;
         var _loc11_:ManResourceVO = null;
         var _loc13_:Armature = null;
         var _loc16_:DragonBoneAnimator = null;
         var _loc4_:Armature = null;
         var _loc8_:Bone = null;
         var _loc9_:ManResourceVO = null;
         var _loc12_:Armature = null;
         var _loc15_:GameObject = null;
         var _loc18_:GameObject = null;
         if(param3.skillConfig.isWing || param3.skillConfig.owner)
         {
            return;
         }
         if(param3.shootAssetLink == "skill2_1" || param3.shootAssetLink == "skill4_1")
         {
            _loc5_ = this._old24SillEntityObj[param3.shootAssetLink];
            if(_loc5_ && !_loc5_.deleted)
            {
               SkillControl(_loc5_.getComponent(SkillControl)).ToTimeUp();
            }
            delete this._old24SillEntityObj[param3.shootAssetLink];
         }
         if(param3.shootAssetLink == "attack1_1" || param3.shootAssetLink == "skill1_1" || param3.shootAssetLink == "skill2_1" || param3.shootAssetLink == "skill6_1" || param3.shootAssetLink == "skill6_2")
         {
            _loc14_ = param1.getComponent(DragonBoneAnimator) as DragonBoneAnimator;
            _loc10_ = _loc14_.armature;
            _loc6_ = _loc10_.getBone("wq_5");
            _loc11_ = this.getCurrWeapon();
            _loc13_ = getArmature(_loc11_,"wq_5");
            _loc6_.slot.childArmature = _loc13_;
            this._replaceArmatures.push(_loc13_);
            if(!param3.otherdata)
            {
               param3.otherdata = {};
            }
            if(!param3.otherdata.wqar)
            {
               param3.otherdata.wqar = {"url":_loc11_.Url};
            }
            param3.otherdata.wqar.ar = _loc13_;
            param3.otherdata.wqar.slot = _loc6_.slot;
            if(param3.shootAssetLink == "attack1_1")
            {
               if(!param1.other)
               {
                  param1.other = {};
               }
               param1.other.hitBattleItemNum = 1;
            }
         }
         else if(param3.shootAssetLink == "skill4_1")
         {
            _loc16_ = param1.getComponent(DragonBoneAnimator) as DragonBoneAnimator;
            _loc4_ = _loc16_.armature;
            _loc8_ = _loc4_.getBone("wq_2");
            _loc9_ = this.getCurrWeapon();
            _loc12_ = getArmature(_loc9_,"wq_2");
            _loc8_.slot.childArmature = _loc12_;
            this._replaceArmatures.push(_loc12_);
            if(!param3.otherdata)
            {
               param3.otherdata = {};
            }
            if(!param3.otherdata.wqar)
            {
               param3.otherdata.wqar = {"url":_loc9_.Url};
            }
            param3.otherdata.wqar.ar = _loc12_;
            param3.otherdata.wqar.slot = _loc8_.slot;
         }
         if(param3.shootAssetLink == "skill2_1" || param3.shootAssetLink == "skill4_1")
         {
            this._old24SillEntityObj[param3.shootAssetLink] = param1;
         }
         if(param3.shootAssetLink == "skill2_1" || param3.shootAssetLink == "skill4_1" || param3.shootAssetLink == "skill6_1" || param3.shootAssetLink == "skill6_2")
         {
            this._skill246_1s.push(param1);
         }
         if(param3.shootAssetLink == "skill6_1_0")
         {
            _loc15_ = _old24SillEntityObj["skill2_1"];
            _loc18_ = _old24SillEntityObj["skill4_1"];
            if(_loc15_ && !_loc15_.deleted)
            {
               releaseSkill61(_loc15_.Position.clone(),_loc15_.Direction.clone(),40);
               SkillControl(_loc15_.getComponent(SkillControl)).ToTimeUp();
               delete _old24SillEntityObj["skill2_1"];
            }
            if(_loc18_ && !_loc18_.deleted)
            {
               releaseSkill61(_loc18_.Position.clone(),_loc18_.Direction.clone(),60);
               _loc18_.Destroy();
               delete _old24SillEntityObj["skill4_1"];
            }
         }
         if(this.skill10Links.indexOf(param3.shootAssetLink) >= 0)
         {
            this.replaceSkill10Bullet(param3,param1);
         }
         if(param3.shootAssetLink == "skill2_1")
         {
            _skill2_1 = param1;
            _skill2_2 = null;
         }
         else if(param3.shootAssetLink == "skill2_2")
         {
            _skill2_2 = param1;
         }
         else if(param3.shootAssetLink == "skill9_1")
         {
            _skill9_1 = param1;
            skill9_1MoveSpeed = param3.skillConfig.custom.shootSpeed;
         }
         var _loc7_:String = this.userVo.Id + "_2_+skillid=1108040" + "_skill4_1";
         var _loc17_:String = this.userVo.Id + "_2_+skillid=1108040" + "_skill4_2";
         if(param1.name == _loc7_)
         {
            _skill4_1 = param1;
         }
         else if(param1.name == _loc17_)
         {
            _skill4_2 = param1;
         }
         if(param3.shootAssetLink == "skill10_1_2" || param3.shootAssetLink == "skill10_2_2" || param3.shootAssetLink == "skill10_3_2" || param3.shootAssetLink == "skill10_4_2" || param3.shootAssetLink == "skill10_5_2")
         {
            playSound("skill10_1_2");
         }
         else if(param3.shootAssetLink == "skill12_3" || param3.shootAssetLink == "skill12_4")
         {
            playSound("skill12_3");
         }
         else if(param3.shootAssetLink == "skill12_6" || param3.shootAssetLink == "skill12_5")
         {
            playSound("skill12_6");
         }
         if(param3.shootAssetLink == "skill10_1_1" || param3.shootAssetLink == "skill10_2_1" || param3.shootAssetLink == "skill10_3_1" || param3.shootAssetLink == "skill10_4_1" || param3.shootAssetLink == "skill10_5_1")
         {
            try
            {
               SkillControl(param1.getComponent(SkillControl)).addLoopSound(playLoopSound("skill10_1_1"));
            }
            catch(error:Error)
            {
            }
         }
      }
      
      private function getCurrWeapon() : ManResourceVO
      {
         var _loc2_:ManResourceVO = null;
         var _loc1_:int = 0;
         var _loc3_:ResourceVO = null;
         if(this._currEquips)
         {
            _loc2_ = this._currEquips["weapon"];
         }
         if(!_loc2_)
         {
            _loc1_ = this.manConfig.resourceId;
            _loc3_ = ResourceManager.getIns().getResourceByID(_loc1_);
            _loc2_ = ManResourceManager.getIns().getResourceByURL(_loc3_.getManNormalURL());
         }
         return _loc2_;
      }
      
      private function getArmature(param1:ManResourceVO, param2:String) : Armature
      {
         var _loc6_:int = 0;
         var _loc5_:Object = null;
         var _loc4_:Armature = null;
         var _loc3_:NativeFactory = param1.dragonFactory;
         _loc6_ = 0;
         while(_loc6_ < _replacePoolArmatures.length)
         {
            _loc5_ = _replacePoolArmatures[_loc6_];
            _loc4_ = _loc5_.ar;
            if(_loc4_.name == param2)
            {
               _replacePoolArmatures.splice(_loc6_,1);
               if(_loc5_.url == param1.Url)
               {
                  return _loc4_;
               }
               break;
            }
            _loc6_++;
         }
         return _loc3_.buildArmature(param2);
      }
      
      private function replaceSkill10Bullet(param1:SkillParam, param2:GameObject) : void
      {
         var _loc11_:int = 0;
         var _loc3_:String = null;
         var _loc5_:Bone = null;
         var _loc4_:NativeFactory = null;
         var _loc6_:Armature = null;
         var _loc7_:DragonBoneAnimator = param2.getComponent(DragonBoneAnimator) as DragonBoneAnimator;
         var _loc8_:Armature = _loc7_.armature;
         var _loc10_:ManResourceVO = this.getCurrWeapon();
         var _loc9_:int = 8;
         _loc11_ = 0;
         while(_loc11_ < 8)
         {
            _loc3_ = "skill4_1_" + _loc11_;
            _loc5_ = _loc8_.getBone(_loc3_);
            if(_loc5_)
            {
               _loc4_ = _loc10_.dragonFactory;
               _loc6_ = _loc4_.buildArmature("wq_2");
               _loc5_.slot.childArmature.getBone("wq_2").slot.childArmature = _loc6_;
               _replaceArmatures.push(_loc6_);
            }
            _loc11_++;
         }
      }
      
      override public function OnSkillControlBaseDestroy(param1:SkillParam, param2:GameObject) : void
      {
         var _loc4_:Number = NaN;
         var _loc5_:SkillConfigVO = null;
         var _loc3_:Object = null;
         if(param1.skillConfig.isWing || param1.skillConfig.owner)
         {
            return;
         }
         super.OnSkillControlBaseDestroy(param1,param2);
         if(param1.shootAssetLink == "attack1_1" || param1.shootAssetLink == "skill1_1" || param1.shootAssetLink == "skill2_1" || param1.shootAssetLink == "skill4_1" || param1.shootAssetLink == "skill6_1" || param1.shootAssetLink == "skill6_2")
         {
            _destroyPools.push(param1);
         }
         if(param1.shootAssetLink == "skill2_1" || param1.shootAssetLink == "skill4_1")
         {
            if(param1.skillConfig.subs && param1.skillConfig.subs.length > 0)
            {
               _loc4_ = 0.2;
               try
               {
                  _loc4_ = Number(param1.skillConfig.custom.stayTime[0]);
                  _loc5_ = this.getSkillConfigVo(ActionState.SkillPassive);
                  if(_loc5_ && _loc5_.id == 1308110)
                  {
                     _loc4_ = Number(param1.skillConfig.custom.stayTime[1]);
                  }
               }
               catch(error:Error)
               {
               }
               _loc3_ = param1.skillConfig.subs[0].data.s[0];
               _loc3_.shootTime = _loc4_;
               RelaseSkill(param1.skillConfig.subs[0],param2.Position.clone(),param2.Direction.clone());
            }
         }
      }
      
      override protected function before_releaseSkillParam(param1:SkillParam) : void
      {
         super.before_releaseSkillParam(param1);
         if(param1.skillConfig.isWing || param1.skillConfig.owner)
         {
            return;
         }
         if(param1.shootAssetLink == "skill6_1_0")
         {
            _skill6_1gameobjectId = param1.gameobjectId;
         }
      }
      
      private function releaseSkill61(param1:Vector2D, param2:Vector2D, param3:Number) : void
      {
         var _loc6_:SkillConfigVO = getSkillConfigVoByAnimationName("skill6");
         var _loc4_:Vector.<SkillParam> = SkillProxy.BuildSKillParam(_loc6_);
         _loc4_.shift();
         var _loc5_:SkillParam = _loc4_[0];
         _loc5_.x = 0;
         _loc5_.y = param3;
         if(!_loc5_.next)
         {
         }
         _loc5_.locatePostionType = 1;
         if(_loc5_.attackedNumShareGroup)
         {
            _loc5_.gameobjectId = this._skill6_1gameobjectId;
         }
         _loc5_.skillConfigToSecret = _loc6_;
         if(_loc5_.next)
         {
            _loc5_.next.skillConfigToSecret = _loc6_;
            if(_loc5_.next.next)
            {
               _loc5_.next.next.skillConfigToSecret = _loc6_;
            }
         }
         releaseSkillParam(_loc4_[0],param1,param2);
      }
      
      override public function toAttack(param1:String, param2:SkillConfigVO) : void
      {
         var _loc14_:SkillConfigVO = null;
         var _loc6_:Boolean = false;
         var _loc9_:Boolean = false;
         var _loc11_:int = 0;
         var _loc8_:SkillConfigVO = null;
         var _loc12_:int = 0;
         var _loc4_:Array = null;
         var _loc7_:Object = null;
         var _loc13_:int = 0;
         var _loc10_:int = 0;
         var _loc15_:int = 0;
         var _loc5_:int = 0;
         var _loc3_:Object = null;
         if(param1 == "skill10")
         {
            param2 = getSkillConfigVoBySkill10(param2);
         }
         else if(param1 == "skill2")
         {
            if(_manFrameControl)
            {
               _loc6_ = _manFrameControl.getKeyS();
               _loc9_ = _manFrameControl.getKeyW();
            }
            if(this.userVo.isRobot)
            {
               _loc6_ = true;
            }
            _loc11_ = param2.getRealLevel();
            if(_loc11_ >= CommonConfig.maxSkillLevel)
            {
               _loc11_ = CommonConfig.maxSkillLevel;
            }
            if(_loc6_)
            {
               param1 = "skill2_1";
               param2.subs[1].parent = param2;
               param2.subs[1].level = _loc11_;
               param2.subs[1].addXPTotal = 0;
               param2.subs[1].ringCount = 0;
               _loc14_ = param2;
               param2 = param2.subs[1];
               if(param2.subs)
               {
                  for each(_loc8_ in param2.subs)
                  {
                     _loc8_.level = _loc11_;
                     _loc8_.addXPTotal = 0;
                     _loc8_.ringCount = 0;
                  }
               }
            }
            else if(_loc9_)
            {
               param1 = "skill2_1";
               param2.subs[2].parent = param2;
               param2.subs[2].level = _loc11_;
               param2.subs[2].addXPTotal = 0;
               param2.subs[2].ringCount = 0;
               _loc14_ = param2;
               param2 = param2.subs[2];
               if(param2.subs)
               {
                  for each(_loc8_ in param2.subs)
                  {
                     _loc8_.level = _loc11_;
                     _loc8_.addXPTotal = 0;
                     _loc8_.ringCount = 0;
                  }
               }
            }
         }
         super.toAttack(param1,param2);
         if(CurrentState == "skill4")
         {
            this._skill4_1 = null;
            this._skill4_2 = null;
         }
         else if(CurrentState == "skill5")
         {
            _skill5RemoveBuffs = param2.custom.removeBuffs;
            _skill5AddBuffs = param2.custom.addBuffs.concat();
            _loc4_ = this.userVo.getSecretSkillBySkillId(param2.id) || [];
            _loc12_ = 0;
            while(_loc12_ < _loc4_.length)
            {
               _loc7_ = _loc4_[_loc12_];
               _loc13_ = int(_loc7_.id);
               if(_loc13_ == 18050002)
               {
                  _skill5AddBuffs = param2.custom.addBuffsBy18050002.concat();
                  break;
               }
               _loc12_++;
            }
            _loc10_ = int(_skill5AddBuffs.length);
            _loc15_ = param2.getRealLevel();
            if(_loc15_ >= CommonConfig.maxSkillLevel)
            {
               _loc15_ = CommonConfig.maxSkillLevel;
            }
            _loc5_ = 0;
            while(_loc5_ < _loc10_)
            {
               _loc3_ = _skill5AddBuffs[_loc5_];
               _skill5AddBuffs[_loc5_] = _loc3_[0] * 100 + int((_loc15_ - 1) / _loc3_[1]) + 1;
               _loc5_++;
            }
         }
         else if(CurrentState != "skill10")
         {
            if(CurrentState == "skill12" || CurrentState == "skillXp2")
            {
               if(this._has3811[0])
               {
                  releaseSkill12(param2,0,"skill3");
               }
               if(this._has3811[1])
               {
                  RelaseSkill(param2.subs[1],this.gameObject.Position.clone(),this.gameObject.Direction.clone());
               }
               if(this._has3811[2])
               {
                  RelaseSkill(param2.subs[2],this.gameObject.Position.clone(),this.gameObject.Direction.clone());
               }
               checkAddPower(param2);
            }
         }
         if(param1 == "skill2" || param1 == "skill2_1")
         {
            if(_loc14_)
            {
               this.calCd(_loc14_,param1);
            }
         }
         dogAttack(param1,param2);
      }
      
      private function releaseSkill12(param1:SkillConfigVO, param2:int, param3:String) : void
      {
         var _loc5_:int = 0;
         var _loc4_:SkillConfigVO = this.getSkillConfigVoByAnimationName(param3);
         if(_loc4_)
         {
            param1 = param1.subs[param2];
            _loc5_ = _loc4_.getRealLevel();
            if(_loc5_ >= CommonConfig.maxSkillLevel)
            {
               _loc5_ = CommonConfig.maxSkillLevel;
            }
            param1.level = _loc5_;
            param1.addXPTotal = 0;
            param1.ringCount = 0;
            RelaseSkill(param1,this.gameObject.Position.clone(),this.gameObject.Direction.clone());
         }
      }
      
      private function dogAttack(param1:String, param2:SkillConfigVO) : void
      {
         var _loc3_:SkillConfigVO = null;
         var _loc14_:int = 0;
         var _loc12_:int = 0;
         var _loc4_:String = null;
         var _loc11_:int = 0;
         var _loc5_:YyDogEntity = null;
         var _loc7_:SkillConfigVO = null;
         var _loc15_:int = 0;
         var _loc16_:int = 0;
         var _loc6_:Boolean = false;
         var _loc13_:Array = [];
         for each(var _loc10_:TakeSkillParam in userVo.takeSkills)
         {
            if(_loc10_ && _loc10_.isSkill())
            {
               _loc3_ = UserVO(this.userVo).getSkillConfigByID(_loc10_.skid);
               if(_loc3_)
               {
                  _loc13_.push(_loc3_.actionName);
               }
            }
         }
         var _loc8_:Array = [];
         var _loc9_:Array = [];
         _loc12_ = 0;
         while(_loc12_ < manConfig.custom.midTakeBySKill.length)
         {
            _loc4_ = manConfig.custom.midTakeBySKill[_loc12_][0];
            if(_loc4_ == param1)
            {
               _loc14_ = int(manConfig.custom.midTakeBySKill[_loc12_][1]);
               if(_loc13_.indexOf(_loc4_) > -1)
               {
                  _loc9_.push(_loc14_);
               }
               else
               {
                  _loc8_.push(_loc14_);
               }
            }
            _loc12_++;
         }
         _loc11_ = this._dogArr.length - 1;
         while(_loc11_ >= 0)
         {
            _loc5_ = this._dogArr[_loc11_];
            if(_loc9_.indexOf(_loc5_.manConfig.id) > -1)
            {
               _loc7_ = _loc5_.getSkillConfigVoByAnimationName("skill1");
               if(_loc7_)
               {
                  _loc15_ = _loc5_.currPhase;
                  if(_loc15_ > 1)
                  {
                     _loc15_ -= 2;
                     if(_loc15_ >= _loc7_.subs.length)
                     {
                        _loc15_ = _loc7_.subs.length - 1;
                     }
                     _loc7_ = _loc7_.subs[_loc15_];
                  }
                  _loc16_ = param2.getRealLevel();
                  if(_loc16_ >= CommonConfig.maxSkillLevel)
                  {
                     _loc16_ = CommonConfig.maxSkillLevel;
                  }
                  _loc7_.level = _loc16_;
                  _loc7_.addXPTotal = 0;
                  _loc7_.ringCount = 0;
                  _loc6_ = true;
                  if(_loc6_)
                  {
                     this.takeSecretSkillToSummon(_loc5_,_loc7_,param2);
                     _loc5_.ToIdle();
                     _loc5_.toAttack("skill1",_loc7_);
                     _loc5_.nextSkill2 = false;
                     if(this._skill8_1_2_2 && _loc5_.manConfig.id == 2037)
                     {
                        _loc5_.nextSkill2 = true;
                     }
                  }
               }
            }
            _loc11_--;
         }
      }
      
      override public function onDamage(param1:Number) : void
      {
         var _loc10_:int = 0;
         var _loc5_:Array = null;
         var _loc9_:Object = null;
         var _loc2_:String = null;
         var _loc7_:Array = null;
         var _loc4_:Number = NaN;
         var _loc3_:Vector.<CharEntity> = undefined;
         var _loc8_:CharEntity = null;
         super.onDamage(param1);
         var _loc6_:SkillConfigVO = getSkillConfigVo(ActionState.SkillPassive);
         if(CurrentState == "skill5" && _skill5AddBuffs)
         {
            _loc10_ = 0;
            while(_loc10_ < _skill5AddBuffs.length)
            {
               BuffManager.getIns().createBuffs(_skill5AddBuffs[_loc10_],this,this);
               _loc10_++;
            }
            _skill5AddBuffs = null;
            if(_yyonDamgeBySkill5Prop)
            {
               _loc5_ = _yyonDamgeBySkill5Prop.config.param.triggers;
               _loc9_ = _loc5_[1];
               if(GameFrame.time - _loc9_.currCd < _loc9_.cd)
               {
                  return;
               }
               _loc7_ = _loc9_.midRelease;
               if(_loc7_ && _loc7_.length > 0)
               {
                  _loc4_ = Number(_loc7_[0]);
                  _loc2_ = _loc7_[1];
                  _loc3_ = GameFrame.battleModelManager.getEntitysByCharId(_loc4_);
                  if(_loc3_ && _loc3_.length > 0)
                  {
                     _loc8_ = _loc3_[0];
                     if(_loc8_ && _loc8_.gameObject.parentGameObject.Id == this.gameObject.Id)
                     {
                        _loc8_.ToAttack(_loc2_);
                        _loc9_.currCd = GameFrame.time;
                     }
                  }
               }
            }
         }
      }
      
      override public function onAttacked(param1:SkillParam, param2:EntityBase, param3:AttackInfoVO) : void
      {
         super.onAttacked(param1,param2,param3);
         this.checkOnAttackedSecret(param1,param2);
      }
      
      protected function checkOnAttackedSecret(param1:SkillParam, param2:EntityBase) : void
      {
         var _loc7_:int = 0;
         var _loc4_:CheatVO = null;
         var _loc5_:Object = null;
         var _loc6_:int = 0;
         var _loc3_:Array = param1.takeSecretSkills || [];
         _loc7_ = 0;
         while(_loc7_ < _loc3_.length)
         {
            _loc4_ = _loc3_[_loc7_];
            _loc5_ = _loc4_.custom || {};
            if(_loc5_.childSkills is Array)
            {
               _loc6_ = 0;
               while(_loc6_ < _loc5_.childSkills.length)
               {
                  _loc4_.buildChildArr(_loc5_.childSkills[_loc6_]);
                  trigger_1(_loc4_,_loc5_.childSkills[_loc6_],param1,param2);
                  _loc6_++;
               }
            }
            _loc7_++;
         }
      }
      
      private function trigger_1(param1:CheatVO, param2:Object, param3:SkillParam, param4:EntityBase) : void
      {
         var _loc5_:Number = NaN;
         var _loc8_:Number = NaN;
         var _loc7_:Number = NaN;
         var _loc10_:Number = NaN;
         var _loc6_:Array = null;
         var _loc9_:int = 0;
         if(param2.trigger == 2 && param2.skillId == param3.skillConfig.id)
         {
            _loc5_ = param2.baseRatio + (param3.skillConfig.getRealLevel() * 5 - param4.userVo.level) * param2.volatilityRatio;
            _loc5_ = Math.min(_loc5_,param2.maxRatio);
            _loc5_ = Math.max(_loc5_,0);
            _loc8_ = GameFrame.battleModelManager.getRandom("trigger2");
            _loc7_ = Number(param1.SecretObj.time || -45);
            _loc10_ = Number(param2.cd || 0);
            if(_loc8_ <= _loc5_ && GameFrame.time - _loc7_ >= _loc10_)
            {
               _loc6_ = [];
               _loc9_ = 0;
               while(_loc9_ < param1.buffs.length)
               {
                  BuffManager.getIns().createBuffs(param1.buffs[_loc9_],this,param4,null,null,null,{"skc":param3.skillConfig});
                  _loc9_++;
               }
               param1.SecretObj.time = GameFrame.time;
            }
         }
      }
      
      override public function getSecretSkillRangeBuff(param1:SkillParam, param2:int) : Array
      {
         var _loc11_:int = 0;
         var _loc7_:CheatVO = null;
         var _loc8_:Object = null;
         var _loc6_:Array = null;
         var _loc10_:int = 0;
         var _loc9_:int = 0;
         var _loc4_:int = 0;
         _loc9_ = 0;
         _loc4_ = 0;
         var _loc5_:Array = [];
         var _loc3_:Array = param1.takeSecretSkills || [];
         _loc11_ = 0;
         while(_loc11_ < _loc3_.length)
         {
            _loc7_ = _loc3_[_loc11_];
            _loc8_ = _loc7_.custom || {};
            if(_loc8_.skillId == param1.skillConfig.id)
            {
               _loc6_ = [];
               _loc10_ = param1.skillConfig.getRealLevel();
               if(_loc10_ >= CommonConfig.maxSkillLevel)
               {
                  _loc10_ = CommonConfig.maxSkillLevel;
               }
               if(_loc8_.buffRange1 && param2 == 1)
               {
                  _loc8_.buffRange1;
                  _loc9_ = 0;
                  while(_loc9_ < _loc8_.buffRange1.length)
                  {
                     _loc4_ = _loc8_.buffRange1[_loc9_] * 100 + int((_loc10_ - 1) / _loc8_.buffTo1LevInterval[_loc9_]) + 1;
                     _loc5_.push(_loc4_);
                     _loc9_++;
                  }
               }
               else if(_loc8_.buffRange2 && param2 == 2)
               {
                  _loc9_ = 0;
                  while(_loc9_ < _loc8_.buffRange2.length)
                  {
                     _loc4_ = _loc8_.buffRange2[_loc9_] * 100 + int((_loc10_ - 1) / _loc8_.buffTo2LevInterval[_loc9_]) + 1;
                     _loc5_.push(_loc4_);
                     _loc9_++;
                  }
               }
            }
            _loc11_++;
         }
         return _loc5_;
      }
      
      override protected function getIsTakeSecret(param1:SkillConfigVO) : Object
      {
         if(param1 && param1.parent && param1.parent.actionName == "skill10")
         {
            return super.getIsTakeSecret(param1.parent);
         }
         if(param1 && param1.actionName == "skill2" && param1.parent && param1.parent.actionName == "skill2")
         {
            return super.getIsTakeSecret(param1.parent);
         }
         if(param1 && param1.actionName == "skill2_1" && param1.parent && param1.parent.actionName == "skill2_1")
         {
            return super.getIsTakeSecret(param1.parent);
         }
         return super.getIsTakeSecret(param1);
      }
      
      private function getSkillConfigVoBySkill10(param1:SkillConfigVO) : SkillConfigVO
      {
         var _loc8_:int = 0;
         var _loc7_:GameObject = null;
         var _loc5_:SkillConfigVO = null;
         var _loc4_:Number = this._skill10_246Total;
         if(isNaN(_loc4_))
         {
            _loc4_ = Number(param1.custom.skill246Totals[0]);
         }
         var _loc3_:int = 0;
         _loc8_ = this._skill246_1s.length - 1;
         while(_loc8_ >= 0)
         {
            _loc7_ = this._skill246_1s[_loc8_];
            if(_loc7_ && _loc7_.deleted == false && _loc7_.flagDelete == false)
            {
               _loc3_++;
            }
            else
            {
               this._skill246_1s.splice(_loc8_,1);
            }
            _loc8_--;
         }
         SimpleTextLog.getIns().log2("_skill246_数量=",_loc3_,"max=" + _loc4_);
         if(_loc3_ > 0)
         {
            _loc3_--;
            _loc4_--;
            if(param1.subs.length > 0)
            {
               _loc3_ = Math.min(_loc4_,_loc3_);
               _loc3_ = Math.max(0,_loc3_);
               _loc5_ = param1.subs[_loc3_];
               _loc5_.parent = param1;
               this.calCd(param1,"skill10");
               param1 = _loc5_;
               for each(var _loc6_:SkillConfigVO in param1.subs)
               {
                  if(_loc6_)
                  {
                     _loc6_.addXPTotal = 0;
                     _loc6_.ringCount = 0;
                     if(_loc6_.subs && _loc6_.subs.length > 0)
                     {
                        for each(var _loc2_:SkillConfigVO in _loc6_.subs)
                        {
                           if(_loc2_)
                           {
                              _loc2_.addXPTotal = 0;
                              _loc2_.ringCount = 0;
                           }
                        }
                     }
                  }
               }
            }
         }
         return param1;
      }
      
      override public function addOtherAtkDmgRate(param1:Number, param2:SkillParam, param3:EntityBase) : Number
      {
         var _loc10_:int = 0;
         var _loc8_:GameObject = null;
         var _loc14_:Object = null;
         var _loc5_:Vector.<BuffVO> = undefined;
         var _loc6_:int = 0;
         var _loc12_:BuffVO = null;
         var _loc13_:Boolean = false;
         var _loc11_:int = 0;
         _loc10_ = this._skill246_1s.length - 1;
         while(_loc10_ >= 0)
         {
            _loc8_ = this._skill246_1s[_loc10_];
            if(_loc8_ && _loc8_.deleted == false)
            {
               _loc11_++;
            }
            else
            {
               this._skill246_1s.splice(_loc10_,1);
            }
            _loc10_--;
         }
         var _loc9_:SkillConfigVO = this.getSkillConfigVo(ActionState.SkillPassive);
         var _loc7_:Number = 0;
         if(_loc9_ && _loc9_.id == 1308110)
         {
            _loc11_ = Math.min(_loc9_.custom.addAtkDmgRate.length,_loc11_);
            _loc11_ = Math.max(0,_loc11_);
            _loc7_ = Number(_loc9_.custom.addAtkDmgRate[_loc11_]);
         }
         param1 += _loc7_;
         var _loc4_:Boolean = param2.skillConfig.actionName == "skill12" || param2.skillConfig.actionName == "skillXp2";
         if(_loc4_)
         {
            _loc14_ = param2.skillConfig.custom || {};
            _loc5_ = BuffManager.getIns().getEntityBuffs(param3);
            _loc6_ = 0;
            while(_loc6_ < _loc5_.length)
            {
               _loc12_ = _loc5_[_loc6_];
               _loc13_ = _loc12_.config.id == _loc14_.conditionBuffId;
               if(_loc13_)
               {
                  param1 += _loc14_.addAtkDmgRate;
               }
               _loc6_++;
            }
         }
         return param1;
      }
      
      override public function GoToDie() : void
      {
         var _loc1_:GameObject = null;
         super.GoToDie();
         while(this._skill246_1s.length > 0)
         {
            _loc1_ = this._skill246_1s.shift();
            _loc1_.Destroy();
         }
         UserVO(this.userVo).UpdatePower(-2147483647);
      }
      
      public function To_YySkill246Total(param1:Number) : void
      {
         _skill10_246Total = param1;
      }
      
      public function To_YySkill8(param1:int) : void
      {
         _skill8_1_2_2 = param1 > 0;
      }
      
      private function checkFollowDog() : void
      {
         var _loc2_:Boolean = false;
         var _loc4_:YyDogEntity = null;
         var _loc8_:int = 0;
         var _loc15_:int = 0;
         var _loc9_:int = 0;
         var _loc3_:String = null;
         var _loc1_:int = 0;
         var _loc7_:int = 0;
         var _loc14_:int = 0;
         var _loc12_:int = 0;
         var _loc13_:int = 0;
         var _loc11_:Number = NaN;
         var _loc10_:int = 0;
         var _loc5_:Array = [];
         var _loc6_:Array = [];
         _loc9_ = 0;
         while(_loc9_ < manConfig.custom.midTakeBySKill.length)
         {
            _loc3_ = manConfig.custom.midTakeBySKill[_loc9_][0];
            _loc15_ = int(manConfig.custom.midTakeBySKill[_loc9_][1]);
            if(this.takeSkillNames.indexOf(_loc3_) > -1)
            {
               _loc6_.push(_loc15_);
            }
            else
            {
               _loc5_.push(_loc15_);
            }
            _loc9_++;
         }
         _loc8_ = this._dogArr.length - 1;
         while(_loc8_ >= 0)
         {
            _loc4_ = this._dogArr[_loc8_];
            if(_loc5_.indexOf(_loc4_.manConfig.id) > -1)
            {
               _loc4_.GoToDie();
               this._dogArr.splice(_loc8_,1);
            }
            else
            {
               _loc1_ = _loc6_.indexOf(_loc4_.manConfig.id);
               if(_loc1_ > -1)
               {
                  _loc6_.splice(_loc1_,1);
               }
            }
            _loc8_--;
         }
         _loc6_.sort();
         if(this.userVo.noTakeYyDog)
         {
            _loc6_.length = 0;
         }
         _loc7_ = 0;
         while(_loc7_ < _loc6_.length)
         {
            createDog(_loc6_[_loc7_],this.GetPosition().x,this.GetPosition().y,this.GetDirection().x);
            _loc7_++;
         }
         _loc2_ = false;
         _loc8_ = 0;
         while(_loc8_ < this._dogArr.length)
         {
            _loc4_ = this._dogArr[_loc8_];
            if(_loc4_.deleted)
            {
               _loc2_ = true;
               this._dogArr.splice(_loc8_,1);
               break;
            }
            _loc8_++;
         }
         if(_loc2_)
         {
            this._dogArr.sort(sortOnMId);
         }
         var _loc16_:int = -1;
         _loc8_ = 0;
         while(_loc8_ < this._dogArr.length)
         {
            _loc4_ = this._dogArr[_loc8_];
            _loc14_ = 1700803;
            if(_loc4_.manConfig.id >= 1700813)
            {
               _loc14_ = 1700813;
            }
            _loc12_ = _loc4_.manConfig.id - _loc14_;
            if(_loc16_ == -1)
            {
               _loc16_ = int(this.manConfig.custom.followDistanceSx[_loc12_]);
            }
            else
            {
               _loc13_ = _loc4_.currPhase - 1;
               if(_loc13_ < 0)
               {
                  _loc13_ = 0;
               }
               _loc11_ = Number(this.manConfig.custom.power.scale[_loc13_]);
               _loc16_ += this.manConfig.custom.followDistanceX[_loc12_] * _loc11_;
            }
            _loc10_ = (_loc8_ + 1) * 100;
            _loc10_ = _loc16_;
            _loc4_.ReSetFollowDistanceX(_loc10_);
            _loc8_++;
         }
      }
      
      protected function createDog(param1:int, param2:Number, param3:Number, param4:int) : void
      {
         var _loc7_:UserVO = UserVO.buildFormConfigVo(ManModelManager.getIns().getManById(param1,true));
         _loc7_.CloneUvoAllProperty(this.userVo);
         _loc7_.configVo.isHatredZero = true;
         _loc7_.parent = this.userVo;
         _loc7_.canAddHp = false;
         _loc7_.nowScreen = this.userVo.nowScreen;
         var _loc6_:GameObject = ManCreateManager.getIns().Create(_loc7_,param2,param3,param4,param1,this.userVo.campId == 1 ? 2 : 1048576,userVo.campId,"monster",120,Monster1,false,"fox" + (this.userVo.ps + 1),ZSort.getManStartZ() + 10000 - 12);
         _loc6_.addTags("man");
         _loc7_.addXpUservo = this.userVo;
         if(param1 == 2036 || param1 == 1700804 || param1 == 1700814)
         {
            _loc7_.addXpUservoRatio = 0;
         }
         _loc7_.addXiXueUservo = this.userVo;
         _loc7_.isPk = this.userVo.isPk;
         _loc7_.isQc = this.userVo.isQc;
         _loc7_.isPvP = this.userVo.isPvP;
         _loc7_.isPvP2 = this.userVo.isPvP2;
         _loc6_.addTags("fox");
         _loc6_.parentGameObject = this.gameObject;
         this.gameObject.childrensGameObject.push(_loc6_);
         this._dogArr.push(_loc6_.getComponent(CharEntity));
         this._dogArr.sort(sortOnMId);
         var _loc5_:Object = {
            1108100:[1108101,1108102,1108103,1108104],
            1108105:[1108106,1108107,1108108,1108109],
            1108111:[1108112,1108113,1108114,1108115],
            1108081:[1108082,1108083,1108084,1108085],
            1108086:[1108087,1108088,1108089,1108091],
            1108031:[1108032,1108033,1108034,1108035]
         };
         this.addXpBySkillIds(_loc5_,_loc7_.configVo.skills);
         _loc5_ = null;
      }
      
      private function sortOnMId(param1:CharEntity, param2:CharEntity) : Number
      {
         var _loc3_:Number = param1.manConfig.id;
         var _loc4_:Number = param2.manConfig.id;
         if(_loc3_ > _loc4_)
         {
            return 1;
         }
         if(_loc3_ < _loc4_)
         {
            return -1;
         }
         return 0;
      }
      
      public function get isPowerFull() : Boolean
      {
         if(poweMax2)
         {
            return getPowerPercent() >= 0.9;
         }
         return getPowerPercent() >= 1;
      }
      
      public function get currentPower() : int
      {
         return UserVO(this.userVo).currPowerNum;
      }
      
      public function getPowerPercent() : Number
      {
         var _loc1_:Number = this.currentPower / this.manConfig.powerMax;
         return MathUtils.decimal(_loc1_,2);
      }
      
      override protected function calOnAddReleaseAddPowerNum(param1:SkillConfigVO, param2:int) : Number
      {
         return param2 * this._addPowerScale;
      }
      
      override protected function onAddReleaseAddPowerNum(param1:SkillConfigVO, param2:int) : void
      {
         var _loc3_:int = 0;
         this.checkPoweMax();
         super.onAddReleaseAddPowerNum(param1,param2);
         if(param1 && param1.custom && param1.custom.hasOwnProperty("releaseAddPowerNums"))
         {
            UserVO(this.userVo).UpdatePower(-param2);
            _loc3_ = param1.getRealLevel();
            if(_loc3_ >= param1.custom.releaseAddPowerNums.length)
            {
               _loc3_ = param1.custom.releaseAddPowerNums.length - 1;
            }
            param2 = param1.custom.releaseAddPowerNums[_loc3_] * this._addPowerScale;
            UserVO(this.userVo).UpdatePower(param2);
         }
         if(!_has3811[0] && !_has3811[1] && !_has3811[2])
         {
            UserVO(this.userVo).UpdatePower(-param2);
         }
      }
      
      private function checkPoweMax() : void
      {
         this._poweMax1 = this._poweMax2 = false;
         var _loc1_:SkillConfigVO = this.getSkillConfigVo(ActionState.SkillPassive);
         if(_loc1_ && _loc1_.id == 1308210)
         {
            this.manConfig.powerMax = this.manConfig.custom.powerMax[1];
            this._poweMax2 = true;
         }
         else
         {
            this.manConfig.powerMax = this.manConfig.custom.powerMax[0];
            this._poweMax1 = true;
         }
      }
      
      public function canAddPower() : Object
      {
         return this._has3811[0] || this._has3811[1] || this._has3811[2];
      }
      
      private function checkHas3811() : void
      {
         var _loc1_:SkillConfigVO = null;
         this._has3811[0] = false;
         this._has3811[1] = false;
         this._has3811[2] = false;
         this.takeSkillNames.length = 0;
         for each(var _loc2_:TakeSkillParam in userVo.takeSkills)
         {
            if(_loc2_ && _loc2_.isSkill())
            {
               _loc1_ = UserVO(this.userVo).getSkillConfigByID(_loc2_.skid);
               if(_loc1_)
               {
                  this.takeSkillNames.push(_loc1_.actionName);
               }
            }
         }
         if(takeSkillNames.indexOf("skill3") > -1)
         {
            this._has3811[0] = true;
         }
         if(takeSkillNames.indexOf("skill8") > -1)
         {
            this._has3811[1] = true;
         }
         if(takeSkillNames.indexOf("skill11") > -1)
         {
            this._has3811[2] = true;
         }
      }
      
      private function takeSecretSkillToSummon(param1:CharEntity, param2:SkillConfigVO = null, param3:SkillConfigVO = null) : void
      {
         var _loc12_:int = 0;
         var _loc6_:CheatVO = null;
         var _loc4_:Number = NaN;
         var _loc8_:ExpConfigVO = null;
         var _loc10_:int = 0;
         param1.userVo.secretSkillTag = 2;
         var _loc5_:SkillConfigVO = param3;
         var _loc11_:SkillParam = new SkillParam();
         _loc11_.skillConfig = _loc5_;
         _loc11_.skillConfigToSecret = _loc5_;
         this.checkTakeSecretSkill(_loc11_,2);
         if(_loc11_.takeSecretSkills.length == 0)
         {
            this.checkTakeSecretSkill(_loc11_,3);
         }
         if(param3 && param3.actionName == "skill3")
         {
            this.checkTakeSecretSkill(_loc11_,0);
         }
         var _loc7_:Object = {};
         if(_loc11_.takeSecretSkills)
         {
            _loc12_ = 0;
            while(_loc12_ < _loc11_.takeSecretSkills.length)
            {
               _loc6_ = _loc11_.takeSecretSkills[_loc12_];
               for(var _loc9_:String in _loc6_.attrs)
               {
                  _loc4_ = _loc6_.attrs[_loc9_] * this.userVo[_loc9_];
                  if(_loc9_ == "lucky")
                  {
                     _loc8_ = UserModelManager.getIns().getExpConfig(this.userVo.level);
                     _loc4_ = (this.userVo.lucky + _loc8_.luckyMax * 2) * _loc11_.getCheatValue("lucky");
                  }
                  else if(_loc9_ == "critical")
                  {
                     _loc8_ = UserModelManager.getIns().getExpConfig(this.userVo.level);
                     _loc4_ = (this.userVo.critical + _loc8_.criticalMax * 2) * _loc11_.getCheatValue("critical");
                  }
                  var _loc13_:String = _loc9_;
                  var _loc14_:Number = param1.userVo[_loc13_] + _loc4_;
                  param1.userVo[_loc13_] = _loc14_;
               }
               if(_loc6_.custom && _loc6_.custom.summonMonsterSkills)
               {
                  _loc10_ = 0;
                  while(_loc10_ < _loc6_.custom.summonMonsterSkills.length)
                  {
                     if(!_loc7_[_loc6_.custom.summonMonsterSkills[_loc10_]])
                     {
                        _loc7_[_loc6_.custom.summonMonsterSkills[_loc10_]] = {};
                     }
                     _loc7_[_loc6_.custom.summonMonsterSkills[_loc10_]][_loc6_.id] = {
                        "equip":1,
                        "id":_loc6_.id
                     };
                     _loc10_++;
                  }
               }
               _loc12_++;
            }
         }
         UserVO(param1.userVo).updateSecretSkill(_loc7_);
      }
      
      private function checkAddPower(param1:SkillConfigVO) : void
      {
         var _loc8_:int = 0;
         var _loc5_:Object = null;
         var _loc2_:int = 0;
         var _loc7_:Object = null;
         var _loc6_:Object = null;
         var _loc3_:int = 0;
         if(!_has3811[0] && !_has3811[1] && !_has3811[2])
         {
            return;
         }
         var _loc4_:Array = this.getIsTakeSecret(param1) as Array;
         if(_loc4_)
         {
            _loc8_ = 0;
            while(_loc8_ < _loc4_.length)
            {
               _loc5_ = _loc4_[_loc8_];
               _loc2_ = int(_loc5_.id);
               _loc7_ = SecretSkillConfigProxy.getConfigById(_loc2_,false);
               if(_loc7_ && _loc7_.custom && _loc7_.custom.indexOf("releaseAddPowerNum") > -1)
               {
                  _loc6_ = JSON.parse(_loc7_.custom).s;
                  _loc3_ = int(_loc6_.releaseAddPowerNum);
                  UserVO(this.userVo).UpdatePower(_loc3_);
               }
               _loc8_++;
            }
         }
      }
      
      private function addXpBySkillIds(param1:Object, param2:Object) : void
      {
         var _loc13_:Vector.<SkillConfigVO> = undefined;
         var _loc11_:int = 0;
         var _loc5_:Vector.<SkillConfigVO> = undefined;
         var _loc10_:int = 0;
         var _loc7_:Array = null;
         var _loc9_:int = 0;
         var _loc8_:int = 0;
         var _loc14_:int = 0;
         var _loc12_:SkillConfigVO = null;
         var _loc6_:Array = [];
         for each(var _loc4_:SkillConfigVO in param2)
         {
            _loc6_.push(_loc4_);
            _loc13_ = _loc4_.subs;
            if(_loc13_ && _loc13_.length > 0)
            {
               _loc11_ = 0;
               while(_loc11_ < _loc13_.length)
               {
                  _loc6_.push(_loc13_[_loc11_]);
                  _loc5_ = _loc13_[_loc11_].subs;
                  if(_loc5_ && _loc5_.length > 0)
                  {
                     _loc10_ = 0;
                     while(_loc10_ < _loc5_.length)
                     {
                        _loc6_.push(_loc5_[_loc10_]);
                        _loc10_++;
                     }
                  }
                  _loc11_++;
               }
            }
         }
         for(var _loc3_:Number in param1)
         {
            _loc7_ = param1[_loc3_];
            _loc9_ = 0;
            while(_loc9_ < _loc7_.length)
            {
               _loc8_ = int(_loc7_[_loc9_]);
               _loc14_ = 0;
               while(_loc14_ < _loc6_.length)
               {
                  _loc12_ = _loc6_[_loc14_];
                  if(_loc12_.id == _loc8_)
                  {
                     _loc12_.addXpBySkillId = _loc3_;
                  }
                  _loc14_++;
               }
               _loc9_++;
            }
         }
         _loc6_ = null;
      }
      
      public function To_PowerScale(param1:Number) : void
      {
         _addPowerScale = param1;
      }
      
      override public function Clear() : void
      {
         var _loc1_:Armature = null;
         super.Clear();
         while(this._replaceArmatures.length > 0)
         {
            _loc1_ = this._replaceArmatures.shift();
            if(_loc1_)
            {
               _loc1_.dispose();
            }
         }
      }
      
      override public function Destroy() : void
      {
         var _loc1_:GameObject = null;
         while(this._replaceArmatures.length > 0)
         {
            this._replaceArmatures.shift();
         }
         this._replaceArmatures = null;
         while(this._replacePoolArmatures.length > 0)
         {
            this._replacePoolArmatures.shift();
         }
         this._replacePoolArmatures = null;
         while(this._skill246_1s.length > 0)
         {
            _loc1_ = this._skill246_1s.shift();
            _loc1_.Destroy();
         }
         this._skill246_1s = null;
         for(var _loc2_:String in this._old24SillEntityObj)
         {
            delete this._old24SillEntityObj[_loc2_];
         }
         this._skill2_1 = null;
         this._skill2_2 = null;
         this._skill4_1 = null;
         this._skill4_2 = null;
         this._skill9_1 = null;
         this._old24SillEntityObj = null;
         if(dis)
         {
            dis.dispose();
         }
         EventManager.off(Const.NF_CHANGE_SKILL,this.onConstNF_CHANGE_SKILL);
         EventManager.off("onDogPhaseUpdate",this.onDogPhaseUpdate);
         super.Destroy();
      }
      
      public function yyonDamgeBySkill5Prop(param1:MazePropVO) : void
      {
         _yyonDamgeBySkill5Prop = param1;
      }
      
      override public function GetIsInAttackIng() : Boolean
      {
         var _loc1_:* = super.GetIsInAttackIng();
         if(!_loc1_ && CurrentState == "skill2_1")
         {
            _loc1_;
         }
         return _loc1_;
      }
   }
}

