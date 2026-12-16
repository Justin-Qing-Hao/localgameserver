package com.wdcgame.engine.entitys
{
   import com.wdcgame.engine.actions.man.ActionState;
   import com.wdcgame.engine.actions.man.IBuff;
   import com.wdcgame.engine.actions.man.SkillEntity;
   import com.wdcgame.engine.ai.actions.RunToAI;
   import com.wdcgame.engine.ai.actions.WalkAI;
   import com.wdcgame.engine.ai.actions.WalkToAI;
   import com.wdcgame.engine.ai.vo.IAIUnit;
   import com.wdcgame.engine.animation.Animator;
   import com.wdcgame.engine.animation.ColorShake;
   import com.wdcgame.engine.animation.DelayedCall;
   import com.wdcgame.engine.animation.DragonBoneAnimator;
   import com.wdcgame.engine.animation.Tween;
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.display.IComponent;
   import com.wdcgame.engine.entitys.controls.DamageControl;
   import com.wdcgame.engine.entitys.controls.skill.SkillControl;
   import com.wdcgame.engine.entitys.controls.skill.SkillSeekControl;
   import com.wdcgame.engine.managers.ManResourceManager;
   import com.wdcgame.engine.managers.Map;
   import com.wdcgame.engine.managers.ResourceManager;
   import com.wdcgame.engine.managers.SkillModelManager;
   import com.wdcgame.engine.model.Collision2D;
   import com.wdcgame.engine.model.ManConfigVO;
   import com.wdcgame.engine.model.ManResourceVO;
   import com.wdcgame.engine.model.ResourceVO;
   import com.wdcgame.engine.model.RoleConfigVO;
   import com.wdcgame.engine.model.ScreenRangeConfigVO;
   import com.wdcgame.engine.model.SkillConfigVO;
   import com.wdcgame.engine.model.SkillParam;
   import com.wdcgame.engine.model.TakeSkillParam;
   import com.wdcgame.engine.model.TargetPosition;
   import com.wdcgame.engine.model.UserVOBase;
   import com.wdcgame.engine.model.WeaponConfigVO;
   import com.wdcgame.engine.model.WeaponVO;
   import com.wdcgame.engine.model.buff.BuffConfigVO;
   import com.wdcgame.engine.model.buff.BuffManager;
   import com.wdcgame.engine.model.buff.BuffVO;
   import com.wdcgame.engine.model.drops.DropConfigVO;
   import com.wdcgame.engine.model.proxy.SkillProxy;
   import com.wdcgame.engine.model.proxy.WeaponProxy;
   import com.wdcgame.engine.nape.Nape;
   import com.wdcgame.engine.nape.utils.BodyUserData;
   import com.wdcgame.engine.nape.utils.CollisionGroup;
   import com.wdcgame.engine.phys.HBRigidBody;
   import com.wdcgame.engine.phys.RigidBody;
   import com.wdcgame.engine.ui.Camera2;
   import com.wdcgame.filters.Filters;
   import com.wdcgame.frame.ApplicationFacade;
   import com.wdcgame.tile.model.ObjectVO;
   import com.wdcgame.utils.Debug;
   import com.wdcgame.utils.EID;
   import com.wdcgame.utils.MathUtils;
   import com.wdcgame.utils.SimpleTextLog;
   import com.wdcgame.utils.StringUtil;
   import com.wdcgame.utils.Vector2D;
   import controllers.battle.qc.QCOnServerFrame;
   import dragonBones.Armature;
   import dragonBones.Bone;
   import flash.display.DisplayObject;
   import flash.events.MouseEvent;
   import flash.filters.GlowFilter;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import flash.media.SoundChannel;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import flash.utils.Dictionary;
   import flash.utils.getDefinitionByName;
   import models.CheatVO;
   import models.configs.CommonConfig;
   import models.constants.BattleConst;
   import models.managers.BattleModelManager;
   import models.managers.CommandModelManager;
   import models.managers.ModelManager;
   import models.managers.UserModelManager;
   import models.proxys.SecretSkillConfigProxy;
   import models.vo.EnvTimeBuff;
   import models.vo.ExpConfigVO;
   import models.vo.MazeUserVO;
   import models.vo.PetUserVO;
   import models.vo.UserVO;
   import models.vo.module.ItemVoManager;
   import modules.utils.Unify;
   import nape.dynamics.InteractionFilter;
   import nape.geom.AABB;
   import nape.geom.Ray;
   import nape.geom.RayResult;
   import nape.geom.Vec2;
   import nape.phys.Body;
   import nape.phys.BodyList;
   import prefabs.controls.ManFrameControl;
   import prefabs.scripts.MagicWeaponEntity;
   import prefabs.scripts.ManDispEntity;
   import prefabs.scripts.ManEntity;
   import prefabs.scripts.roles.wjs.WJ;
   import viewers.component.IconBase;
   import viewers.entitys.weapons.Fly;
   
   public class CharEntity extends EntityBase
   {
      
      protected var _body:RigidBody;
      
      protected var _onGround:Boolean = false;
      
      protected var _animator:Animator;
      
      private var _currentStateID:Number = 0;
      
      protected var _currentState:String;
      
      protected var _keyDir:Vector2D = Vector2D.zero;
      
      private var _iskeyDirDouble:Boolean;
      
      private var _canJump:Boolean;
      
      private var _keyJump:Boolean;
      
      private var filter1:InteractionFilter;
      
      private var filter2:InteractionFilter;
      
      private var filter3:InteractionFilter;
      
      private var _currentFootGround:Body;
      
      private var _jumpNum:int;
      
      private var _jumpTotal:int = 2;
      
      private var _keyAttack:Boolean;
      
      protected var _keySkill:String = null;
      
      private var _keyItem:String = null;
      
      private var _floorOpen:Vector.<RigidBody>;
      
      private var _keyJumpDown:Boolean;
      
      private var _currentIgnoreGround:Body;
      
      private var _oldCollisionMask:Number;
      
      private var _manConfig:ManConfigVO;
      
      protected var _manRes:ManResourceVO;
      
      private var _campId:int;
      
      public var enabledChecGround:Boolean = true;
      
      public var enabledCheckPlatform:Boolean = true;
      
      protected var _stiffTimer:DelayedCall;
      
      private var _stiffPriority:int;
      
      public var jumpForce:Number = -600;
      
      private var _currentWeapon:WeaponVO;
      
      private var _weapons:Dictionary = new Dictionary();
      
      private var _walkDir:Vector2D = new Vector2D(1,1);
      
      private var _walkVelocity:Vector2D = Vector2D.zero;
      
      protected var _otherVelo:Vector2D = Vector2D.zero;
      
      protected var _hurtVelo:Vector2D = Vector2D.zero;
      
      protected var _walkHurtVelo:Vector2D = Vector2D.zero;
      
      private var _isJump:Boolean;
      
      private var _isWalk:Boolean;
      
      private var _isRun:Boolean;
      
      private var _isJumpTwo:Boolean;
      
      private var _walkSpeed:Number;
      
      protected var _runSpeed:Number;
      
      private var k:int = 0;
      
      protected var _isInStiff:Boolean;
      
      private var _hasAIControl:Boolean;
      
      private var _isTestAction:Boolean;
      
      private var _lastAttackInd:int;
      
      private var _nowJumpInd:int = 0;
      
      private var _walkByMouse:Boolean;
      
      private var _walkToAI:WalkAI;
      
      private var _attackMax:int = 5;
      
      protected var _summonSkill:SkillParam;
      
      private var _targetMoveTimer:DelayedCall;
      
      private var _buff_yun_xian:Vector.<BuffVO> = new Vector.<BuffVO>();
      
      protected var _buffs_mian_yi_yun_xian:Vector.<BuffVO> = new Vector.<BuffVO>();
      
      protected var _buffs_mian_yi2:Vector.<BuffVO> = new Vector.<BuffVO>();
      
      protected var _buffs_mian_yi3:Vector.<BuffVO> = new Vector.<BuffVO>();
      
      protected var _buffs_mian_yi5:Vector.<BuffVO>;
      
      protected var _buffs_mian_yi274:Vector.<BuffVO> = new Vector.<BuffVO>();
      
      protected var _buff_atk_damges129:Vector.<BuffVO> = new Vector.<BuffVO>();
      
      private var _buff_jing_zu:Boolean;
      
      private var _buff_cheng_mo:Boolean;
      
      private var _buff_cheng_mo2:Boolean;
      
      private var _buff_can_not_attack:Boolean;
      
      private var _buff_hide:BuffVO;
      
      protected var _buff_hides:Vector.<BuffVO> = new Vector.<BuffVO>();
      
      private var _buff_huDun:Boolean;
      
      private var _buff_huDuns:Vector.<BuffVO> = new Vector.<BuffVO>();
      
      protected var _buff_pan_shi:BuffVO;
      
      private var _currentSkill:SkillConfigVO;
      
      private var _name:TextField;
      
      private var _nameY:Number;
      
      private var _isInHurtDelay:Boolean;
      
      private var _hurtDelayTimer:DelayedCall;
      
      private var _buff_still:Boolean;
      
      private var _buff_hold:Boolean;
      
      private var _action_skillNames:Array = ActionState.SKILL_NAMES;
      
      protected var _headMcs:Array = [];
      
      private var _envTimeBuffs:Vector.<EnvTimeBuff> = new Vector.<EnvTimeBuff>();
      
      public var onWater:Boolean;
      
      private var _nextCurrent:String;
      
      private var _buff_mian_yi:BuffVO;
      
      private var _buff_add_to_attack:BuffVO;
      
      private var _buff_add_to_hurts:Vector.<BuffVO>;
      
      public var buff_protect_scoreArr:Vector.<BuffVO> = new Vector.<BuffVO>();
      
      public var buff_protect_score_attack:BuffVO;
      
      protected var _buff_reverse_keys:Array = [];
      
      protected var _buff_skill_consume_mp:Array = [];
      
      protected var _buff_skill_cd:Array = [];
      
      protected var _buff_damage_to_mp:Array = [];
      
      protected var _buff_gailvs:Array = [];
      
      protected var _buff_stackSettles:Array = [];
      
      protected var _buff_hitManAddBuffs:Array = [];
      
      protected var _buff_dodge_after:Array = [];
      
      public var canHurtSkillIds:Array;
      
      public var wudiObjec:Array = [];
      
      protected var _filters:Filters = new Filters();
      
      public var canManual:Boolean = true;
      
      public var isOnlyCanWalk:Boolean = false;
      
      public var isVelocityRightZero:Boolean;
      
      public var isVelocityLeftZero:Boolean;
      
      public var isInDuzi:Boolean;
      
      private var _hurtBackToBirthTimer:DelayedCall;
      
      protected var _buff_yun_addPropertyBuffs:Array = [];
      
      protected var _buff_yun_addDamages:Array = [];
      
      protected var _buff_move_addBuffs:Array = [];
      
      protected var _buff_fang_shangs:Array = [];
      
      private var _groundFrame:int = 0;
      
      protected var _bodyHeight:Number;
      
      public var waterScreenRange:AABB;
      
      protected var _buff_damage_to_hp:Array = [];
      
      protected var _buff_hurt_damage_to_trigger_dm:Array = [];
      
      protected var _buff_atk_damges:Array = [];
      
      protected var _buff_can_not_dodgeNum:int = 0;
      
      protected var _currentStateSound:Object = {};
      
      private var _fly:Fly;
      
      protected var _lastVelocityBuffs:Array = [];
      
      private var _flySpeed:Number = 0;
      
      private var _petBadge:IconBase;
      
      public var screen:int;
      
      private var _buffs:Vector.<BuffVO> = new Vector.<BuffVO>();
      
      private var _currCollisionStandBody:Body;
      
      private var actionBuffs:Object = {};
      
      private var manRec300:Rectangle;
      
      private var _armatures:Vector.<DragonBoneAnimator> = new Vector.<DragonBoneAnimator>();
      
      private var removeMeHatredEntity:Vector.<GameObject>;
      
      protected var _allBuffs:Array = [];
      
      private var _monsterTransformingTime:Number;
      
      public function CharEntity(param1:Boolean, param2:ManConfigVO, param3:ManResourceVO, param4:Boolean, param5:Boolean, param6:int)
      {
         var _loc7_:int = 0;
         super();
         if(!param3)
         {
            if(param2)
            {
               SimpleTextLog.getIns().log("manConfig.name=" + param2.name,"manConfig.id=" + param2.id);
            }
            param3;
         }
         this._manRes = param3;
         this._manConfig = param2;
         this._canJump = param1;
         if(this._manConfig)
         {
            this.MaxSpeed = param2.walkSpeed;
            this._runSpeed = param2.runSpeed;
            _attackMax = 0;
            _loc7_ = 1;
            while(_loc7_ <= 5)
            {
               if(this._manConfig["attack" + _loc7_])
               {
                  _attackMax = _attackMax + 1;
               }
               _loc7_++;
            }
            if(param2.attackMax > 0)
            {
               _attackMax = param2.attackMax;
            }
         }
         this.enabledCheckPlatform = param5;
         this.enabledChecGround = param4;
         this.campId = param6;
      }
      
      public function get currentFootGround() : Body
      {
         return this._currentFootGround;
      }
      
      override public function get stiffTimer() : DelayedCall
      {
         return this._stiffTimer;
      }
      
      override public function get stiffPriority() : int
      {
         return _stiffPriority;
      }
      
      override public function get otherVelo() : Vector2D
      {
         return this._otherVelo;
      }
      
      public function get hurtVelo() : Vector2D
      {
         return _hurtVelo;
      }
      
      public function get isInStiff() : Boolean
      {
         return this._isInStiff;
      }
      
      public function get buff_atk_damges() : Array
      {
         return _buff_atk_damges;
      }
      
      public function get buff_atk_damges129() : Vector.<BuffVO>
      {
         var _loc2_:BuffVO = null;
         var _loc1_:* = null;
         var _loc4_:int = 0;
         _buff_atk_damges129.length = 0;
         var _loc3_:Vector.<BuffVO> = BuffManager.getIns().getEntityBuffs(this);
         _loc4_ = 0;
         while(_loc4_ < _loc3_.length)
         {
            _loc2_ = _loc3_[_loc4_];
            if(_loc2_.config.type == 129)
            {
               _buff_atk_damges129.push(_loc2_);
            }
            _loc4_++;
         }
         return _buff_atk_damges129;
      }
      
      public function get isFly() : Boolean
      {
         if(this.manConfig && manConfig.moveType == 2)
         {
            return false;
         }
         return _fly && _fly.deleted == false;
      }
      
      public function get currStandBody() : Body
      {
         return this._currCollisionStandBody;
      }
      
      public function get buff_hitManAddBuff() : Array
      {
         return _buff_hitManAddBuffs;
      }
      
      public function get buff_yun_addDamages() : Array
      {
         return _buff_yun_addDamages;
      }
      
      public function get buffs_mian_yi2() : Vector.<BuffVO>
      {
         return _buffs_mian_yi2;
      }
      
      public function get buffs_mian_yi3() : Vector.<BuffVO>
      {
         return _buffs_mian_yi3;
      }
      
      public function get buffs_mian_yi5() : Vector.<BuffVO>
      {
         return _buffs_mian_yi5;
      }
      
      public function get buffs_mian_yi7() : BuffVO
      {
         var _loc2_:int = 0;
         var _loc1_:BuffVO = BuffManager.getIns().getBuffByType(this,127);
         if(_loc1_ && _loc1_.config.attributeVs)
         {
            if(_loc1_.config.attributeVs[0] && typeof _loc1_.config.attributeVs[0] == "string")
            {
               _loc2_ = 0;
               while(_loc2_ < _loc1_.config.attributeVs.length)
               {
                  _loc1_.config.attributeVs[_loc2_] = Number(_loc1_.config.attributeVs[_loc2_]);
                  _loc2_++;
               }
            }
         }
         return _loc1_;
      }
      
      public function get buffs_mian_yi8() : BuffVO
      {
         var _loc2_:int = 0;
         var _loc1_:BuffVO = BuffManager.getIns().getBuffByType(this,128);
         if(_loc1_ && _loc1_.config.attributeVs)
         {
            if(_loc1_.config.attributeVs[0] && typeof _loc1_.config.attributeVs[0] == "string")
            {
               _loc2_ = 0;
               while(_loc2_ < _loc1_.config.attributeVs.length)
               {
                  _loc1_.config.attributeVs[_loc2_] = Number(_loc1_.config.attributeVs[_loc2_]);
                  _loc2_++;
               }
            }
         }
         return _loc1_;
      }
      
      public function get buffs_mian_yi274() : Vector.<BuffVO>
      {
         var _loc2_:BuffVO = null;
         var _loc1_:* = null;
         var _loc4_:int = 0;
         _buffs_mian_yi274.length = 0;
         var _loc3_:Vector.<BuffVO> = BuffManager.getIns().getEntityBuffs(this);
         _loc4_ = 0;
         while(_loc4_ < _loc3_.length)
         {
            _loc2_ = _loc3_[_loc4_];
            if(_loc2_.config.type == 274)
            {
               _buffs_mian_yi274.push(_loc2_);
            }
            _loc4_++;
         }
         return _buffs_mian_yi274;
      }
      
      public function get buff_yun_addPropertyBuffs() : Array
      {
         return _buff_yun_addPropertyBuffs;
      }
      
      public function get buff_dodge_after() : Array
      {
         return _buff_dodge_after;
      }
      
      public function get buff_gailvs() : Array
      {
         return _buff_gailvs;
      }
      
      public function get buff_stackSettles() : Array
      {
         return _buff_stackSettles;
      }
      
      public function get buff_damage_to_mp() : Array
      {
         return _buff_damage_to_mp;
      }
      
      public function get buff_skill_cd() : Array
      {
         return _buff_skill_cd;
      }
      
      public function get buff_skill_consume_mp() : Array
      {
         return _buff_skill_consume_mp;
      }
      
      public function get buff_reverse_keys() : Array
      {
         return _buff_reverse_keys;
      }
      
      public function get buff_add_to_attack() : BuffVO
      {
         return _buff_add_to_attack;
      }
      
      public function get buff_add_to_hurts() : Vector.<BuffVO>
      {
         return _buff_add_to_hurts;
      }
      
      public function get envTimeBuffs() : Vector.<EnvTimeBuff>
      {
         return _envTimeBuffs;
      }
      
      public function get buff_hold() : Boolean
      {
         return _buff_hold;
      }
      
      public function get buff_damage_to_hp() : Array
      {
         return _buff_damage_to_hp;
      }
      
      public function get buff_hurt_damage_to_trigger_dm() : Array
      {
         return _buff_hurt_damage_to_trigger_dm;
      }
      
      public function get buff_can_not_dodgeNum() : int
      {
         return _buff_can_not_dodgeNum;
      }
      
      public function set action_skillNames(param1:Array) : void
      {
         _action_skillNames = param1;
      }
      
      public function get buff_still() : Boolean
      {
         return _buff_still;
      }
      
      public function get buff_mian_yi() : Boolean
      {
         return _buff_mian_yi;
      }
      
      public function get allBuffs() : Array
      {
         return this._allBuffs;
      }
      
      public function get isInHurtDelay() : Boolean
      {
         return _isInHurtDelay;
      }
      
      public function setCanJump(param1:Boolean) : void
      {
         _canJump = param1;
      }
      
      public function get currentSkill() : SkillConfigVO
      {
         return _currentSkill;
      }
      
      public function get buff_hide() : BuffVO
      {
         return _buff_hide;
      }
      
      override public function get buff_huDun() : Boolean
      {
         return _buff_huDun;
      }
      
      override public function get buff_huDuns() : Vector.<BuffVO>
      {
         return _buff_huDuns;
      }
      
      public function get buff_cheng_mo() : Boolean
      {
         return _buff_cheng_mo;
      }
      
      public function get buff_cheng_mo2() : Boolean
      {
         return _buff_cheng_mo2;
      }
      
      public function get buff_can_not_attack() : Boolean
      {
         return _buff_can_not_attack;
      }
      
      public function get buff_jing_zu() : Boolean
      {
         return _buff_jing_zu;
      }
      
      public function get buff_yun_xian() : Boolean
      {
         return _buff_yun_xian.length > 0;
      }
      
      public function get onGround() : Boolean
      {
         return _onGround;
      }
      
      public function set onGround(param1:Boolean) : void
      {
         this._onGround = param1;
      }
      
      public function get summonSkill() : SkillParam
      {
         return _summonSkill;
      }
      
      public function get currentStateID() : Number
      {
         return _currentStateID;
      }
      
      public function get walkByMouse() : Boolean
      {
         return _walkByMouse;
      }
      
      public function get currentWeapon() : WeaponVO
      {
         return _currentWeapon;
      }
      
      public function get jumpTotal() : int
      {
         return _jumpTotal;
      }
      
      public function set jumpTotal(param1:int) : void
      {
         _jumpTotal = param1;
      }
      
      public function get campId() : int
      {
         return _campId;
      }
      
      public function set campId(param1:int) : void
      {
         _campId = param1;
      }
      
      public function get body() : RigidBody
      {
         return _body;
      }
      
      override public function Awake() : void
      {
         super.Awake();
         if(!_animator)
         {
            _animator = gameObject.getComponent(Animator) as Animator;
         }
         this._body = this.gameObject.getComponent(RigidBody) as RigidBody;
         _floorOpen = Map.getIns().FloorBodys;
         _hasAIControl = gameObject.getComponent(AIControl) != null;
         this.gameObject.addEventListener("click",onClick);
      }
      
      override public function SetDirection(param1:Vector2D) : void
      {
         if(manConfig.fixedDirection != 0)
         {
            return;
         }
         super.SetDirection(param1);
      }
      
      public function ShowName(param1:uint, param2:String, param3:int = -120, param4:String = null) : void
      {
         if(_name)
         {
            if(Display.contains(_name))
            {
               Display.removeChild(_name);
            }
            _name = null;
         }
         var _loc5_:TextField = new TextField();
         _loc5_.embedFonts = true;
         var _loc6_:TextFormat = new TextFormat(param2,16,param1);
         _loc5_.defaultTextFormat = _loc6_;
         _loc5_.autoSize = "left";
         _loc5_.selectable = false;
         _loc5_.mouseEnabled = false;
         Display.addChild(_loc5_);
         if(param4 == null)
         {
            param4 = this.userVo.name;
         }
         _loc5_.text = Unify.getSimpleString(param4,6,"...",false);
         _loc5_.x = -_loc5_.textWidth / 2;
         _loc5_.y = param3;
         _loc5_.filters = [new GlowFilter(0,1,2,2,4)];
         _loc5_.cacheAsBitmap = true;
         _name = _loc5_;
         _nameY = _name.y;
      }
      
      public function ShowUnionInfo(param1:String, param2:uint, param3:String, param4:int) : void
      {
         var _loc5_:TextField = new TextField();
         _loc5_.embedFonts = true;
         var _loc6_:TextFormat = new TextFormat(param3,12,param2);
         _loc5_.defaultTextFormat = _loc6_;
         _loc5_.autoSize = "left";
         _loc5_.selectable = false;
         _loc5_.mouseEnabled = false;
         Display.addChild(_loc5_);
         if(param1 == null)
         {
            param1 = this.userVo.name + "_" + this.userVo.campId;
         }
         _loc5_.text = param1;
         _loc5_.x = -_loc5_.textWidth / 2;
         _loc5_.y = param4;
         _loc5_.filters = [new GlowFilter(0,1,2,2,4)];
         _loc5_.cacheAsBitmap = true;
         _nameY = param4;
      }
      
      public function ShowPetBadge(param1:IconBase, param2:Number = -120) : void
      {
         this._petBadge = param1;
         param1.y = param2;
         Display.addChildAt(param1,0);
         this.UpdatePetBadgePositon();
      }
      
      public function UpdatePetBadgePositon() : void
      {
         var _loc3_:Number = NaN;
         var _loc4_:Number = NaN;
         var _loc6_:int = 0;
         var _loc1_:DisplayObject = null;
         var _loc7_:int = 0;
         var _loc2_:int = 6;
         var _loc5_:Array = [];
         if(this._petBadge)
         {
            this._petBadge.x = 0;
            _loc7_ += this._petBadge.width + _loc2_;
            _loc5_.push(this._petBadge);
            _loc3_ = this._petBadge.y;
         }
         if(this._name)
         {
            this._name.x = _loc7_;
            _loc7_ += this._name.width;
            _loc5_.push(this._name);
            _loc4_ = this._name.y;
         }
         _loc6_ = 0;
         while(_loc6_ < _loc5_.length)
         {
            _loc1_ = _loc5_[_loc6_];
            _loc1_.x -= _loc7_ / 2;
            _loc6_++;
         }
         if(this._petBadge)
         {
            this._petBadge.y = _loc4_ - 10;
         }
      }
      
      public function RemoveBadge() : void
      {
         if(this._petBadge)
         {
            if(this._petBadge.parent && this._petBadge.parent.contains(this._petBadge))
            {
               this._petBadge.parent.removeChild(this._petBadge);
            }
         }
         this._petBadge = null;
         this.UpdatePetBadgePositon();
      }
      
      public function ShowShade() : void
      {
      }
      
      protected function onClick(param1:MouseEvent) : void
      {
      }
      
      public function TestDamage() : void
      {
         if(isBati() == false)
         {
            Stiff(0.1,null);
         }
      }
      
      private function HurtMove() : void
      {
      }
      
      private function test1() : void
      {
         ToAttack("skill2");
      }
      
      override public function UpdateVelocity(param1:Vector2D) : void
      {
         super.UpdateVelocity(param1);
         if(this.gameObject.orientation == "scalex")
         {
            Velocity.x += param1.x;
            if(Velocity.x > MaxSpeed)
            {
               Velocity.x = MaxSpeed;
            }
            else if(Velocity.x < -MaxSpeed)
            {
               Velocity.x = -MaxSpeed;
            }
         }
      }
      
      public function HandKeyDown(param1:Vector2D, param2:Boolean, param3:Boolean, param4:Boolean, param5:Boolean, param6:Boolean, param7:Boolean, param8:Boolean, param9:Boolean, param10:Boolean, param11:Boolean, param12:Boolean, param13:Boolean) : void
      {
         _walkVelocity.setXY(0,0);
         if(isDie || this.gameObject.canOperate == false)
         {
            _keyDir.setXY(0,0);
            return;
         }
         if(walkByMouse)
         {
            if(param1.length > 0)
            {
               _walkByMouse = false;
               if(_walkToAI)
               {
                  removeWalkToAI();
               }
            }
            return;
         }
         _keyDir.setXY(param1.x,param1.y);
         _iskeyDirDouble = param2;
         updateKeyDir();
         if(canWalk())
         {
         }
         _keyJump = param3;
         if(param3)
         {
         }
         _keyJumpDown = param5;
         if(param5 && _canJump)
         {
         }
         _keyAttack = param4;
         if(param4)
         {
         }
         _keySkill = null;
         _keyItem = null;
         if(param7)
         {
            _keySkill = "skill1";
         }
         else if(param8)
         {
            _keySkill = "skill2";
         }
         else if(param9)
         {
            _keySkill = "skill3";
         }
         else if(param10)
         {
            _keySkill = "skill4";
         }
         else if(param11)
         {
            _keySkill = "skill5";
         }
         else if(param12)
         {
            _keyItem = "Item1";
         }
         else if(param13)
         {
            _keyItem = "Item2";
         }
         if(param6)
         {
            checkUse();
         }
      }
      
      protected function updateKeyDir() : void
      {
      }
      
      private function checkUse() : void
      {
         var _loc2_:ObjectVO = null;
         var _loc4_:Array = null;
         var _loc3_:GameObject = null;
         if(this.gameObject.data.inKeyTrigger)
         {
            _loc2_ = this.gameObject.data.inKeyTriggerObjectVo;
            if(_loc2_.properties.key == "E")
            {
               _loc4_ = _loc2_.properties.triggerNames.split(";");
               for each(var _loc1_:String in _loc4_)
               {
                  _loc3_ = GameObject.FindGameObjectByName(_loc1_);
                  _loc3_.useKeyE = this.gameObject;
                  if(_loc2_.properties.hasOwnProperty("manEnterAction") && _loc2_.properties.manEnterAction != "")
                  {
                     this.gameObject.active = false;
                     this.gameObject.visible = false;
                  }
               }
            }
         }
      }
      
      override public function advanceTime(param1:Number) : void
      {
         if(this.userVo && this.userVo.isDie && isDie == false)
         {
            if(this.userVo && getNeedRemoveEntityBuffsOnDie())
            {
               BuffManager.getIns().removeEntityBuffs(this,null);
               this.userVo.removeBuffProperty();
            }
            GoToDie();
            return;
         }
         if(this._buff_still)
         {
            return;
         }
         super.advanceTime(param1);
      }
      
      protected function getNeedRemoveEntityBuffsOnDie() : Boolean
      {
         return true;
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         var _loc3_:Array = null;
         super.doInAdvance(param1);
         if(_animator)
         {
            if(_animator.isComplete)
            {
               onAnimationPlayComplete();
            }
         }
         if(deleted || isDie)
         {
            return;
         }
         _groundFrame = _groundFrame + 1;
         if(enabledChecGround && _groundFrame >= 2)
         {
            checkOnGround();
            _groundFrame = 0;
         }
         if(enabledCheckPlatform)
         {
            checkPlatform();
         }
         if(GetHurting() && canUpdateActionOnHurting() == false)
         {
            checkUseEmoji();
         }
         else
         {
            if(!_isTestAction)
            {
               updateAction();
            }
            updateDirection();
         }
         calVelocity();
         checkShake();
         for(var _loc2_:String in this.actionBuffs)
         {
            if(_loc2_ != this._currentState)
            {
               _loc3_ = this.actionBuffs[_loc2_];
               BuffManager.getIns().removeEntityBuffByBuffId(this,_loc3_);
               delete this.actionBuffs[_loc2_];
            }
         }
         var _loc4_:int = this._armatures.length - 1;
         while(_loc4_ >= 0)
         {
            this._armatures[_loc4_].advanceTime(param1);
            if(this._armatures[_loc4_].isComplete)
            {
               if(this.Display.contains(this._armatures[_loc4_].Display))
               {
                  this.Display.removeChild(this._armatures[_loc4_].Display);
               }
               this._armatures.splice(_loc4_,1);
            }
            _loc4_--;
         }
         if(_summonSkill && _summonSkill.summonDeadWay_ParentDead)
         {
            if(this.gameObject.parentGameObject && this.gameObject.parentGameObject.isDie)
            {
               this.onSummonIdleTimeUp();
            }
         }
      }
      
      private function checkUseEmoji() : void
      {
         var _loc2_:Boolean = false;
         var _loc1_:Boolean = false;
         var _loc3_:TakeSkillParam = null;
         if(_keyItem != null)
         {
            _loc1_ = true;
            _loc3_ = this.userVo.takeSkills[_keyItem];
            if(_loc3_ && _loc3_.isEmoji())
            {
               ToAttack(_keyItem);
            }
         }
      }
      
      protected function canUpdateActionOnHurting() : Boolean
      {
         return false;
      }
      
      protected function checkShake() : void
      {
         var _loc1_:int = 0;
         if(GetIsInAttackIng())
         {
            if(currentSkill && currentSkill.shakeFrame)
            {
               _loc1_ = 0;
               while(_loc1_ < currentSkill.shakeFrame.length)
               {
                  if(_animator.currentFrame == currentSkill.shakeFrame[_loc1_])
                  {
                     Camera2.Ins.Shake();
                  }
                  _loc1_++;
               }
            }
         }
      }
      
      public function checkPlatform() : void
      {
         var _loc1_:Boolean = false;
         var _loc4_:Ray = null;
         var _loc2_:RayResult = null;
         var _loc5_:int = 0;
         if(_floorOpen.length > 0)
         {
            if(!this.manRec300)
            {
               this.manRec300 = new Rectangle(this.gameObject.Position.x - 150,this.gameObject.Position.y - 150,300,300);
            }
            else
            {
               this.manRec300.x = this.gameObject.Position.x - 150;
               this.manRec300.y = this.gameObject.Position.y - 150;
            }
            _loc1_ = false;
            for each(var _loc3_:RigidBody in _floorOpen)
            {
               Nape.IgnoreCollision(this._body,_loc3_,true);
               if(!_loc1_)
               {
                  _loc1_ = this.manRec300.intersects(new Rectangle(_loc3_.body.bounds.x,_loc3_.body.bounds.y,_loc3_.body.bounds.width,_loc3_.body.bounds.height));
               }
            }
            if(_loc1_)
            {
               _loc5_ = this.gameObject.Position.y - 2;
               _loc4_ = new Ray(Vec2.weak(this.gameObject.Position.x,_loc5_),Vec2.weak(0,1));
               _loc4_.maxDistance = 100;
               _loc2_ = Nape.Ins.space.rayCast(_loc4_,false,filter1);
               if(_loc2_)
               {
                  _loc3_ = BodyUserData(_loc2_.shape.body.userData.data).body;
                  Nape.IgnoreCollision(this.body,_loc3_,false);
               }
               _loc4_.origin.x -= this.body.width / 2;
               _loc2_ = Nape.Ins.space.rayCast(_loc4_,false,filter1);
               if(_loc2_)
               {
                  _loc3_ = BodyUserData(_loc2_.shape.body.userData.data).body;
                  Nape.IgnoreCollision(this.body,_loc3_,false);
               }
               _loc4_.origin.x += this.body.width;
               _loc2_ = Nape.Ins.space.rayCast(_loc4_,false,filter1);
               if(_loc2_)
               {
                  _loc3_ = BodyUserData(_loc2_.shape.body.userData.data).body;
                  Nape.IgnoreCollision(this.body,_loc3_,false);
               }
            }
         }
         if(_currentIgnoreGround && _currentFootGround != _currentIgnoreGround && _onGround)
         {
            _currentIgnoreGround = null;
            this.body.addCollisionMask(512);
         }
         if(canJump())
         {
            if(_keyJumpDown && _onGround)
            {
               if(_currentFootGround)
               {
                  if(BodyUserData(_currentFootGround.userData.data).body.collisionGroup == 512)
                  {
                     if(isNaN(_oldCollisionMask))
                     {
                     }
                     _currentIgnoreGround = _currentFootGround;
                     this.body.removeCollisionMask(512);
                     GameFrame.juggler.delayCall(resetfloor,0.4);
                  }
               }
            }
            else if(_keyJumpDown && onWater)
            {
               this.SetBodyVelocity(0,-this.jumpForce);
            }
         }
      }
      
      private function resetfloor() : void
      {
         _currentIgnoreGround = null;
         if(this.deleted || !this.body.body)
         {
            return;
         }
         this.body.addCollisionMask(512);
      }
      
      protected function onAnimationPlayComplete() : void
      {
         var _loc1_:AIControl = null;
         if((CurrentState == "dead" || CurrentState == "dead1" || CurrentState == "dead2") && _isTestAction == false)
         {
            onDeadPlayComplete();
         }
         else if(!(CurrentState == "hurtStand" || CurrentState == "blockStand"))
         {
            if(_hasAIControl)
            {
               _loc1_ = this.gameObject.getComponent(AIControl) as AIControl;
               if(_loc1_ && _loc1_.Ver == 2)
               {
                  _loc1_.CompleteAc(CurrentState);
               }
            }
            onAnimationPlayCompleteAfter();
         }
      }
      
      protected function onDeadPlayComplete() : void
      {
         this.gameObject.Destroy();
      }
      
      protected function onAnimationPlayCompleteAfter() : void
      {
         if(this._summonSkill)
         {
            if(this._summonSkill.summonDeadWay_AttackAfter && GetIsInAttackIng() && CurrentState != "appear")
            {
               ToPlayIdle();
               onSummonIdleTimeUp();
               return;
            }
         }
         if(canNextAttack())
         {
            toNextAttack();
         }
         else
         {
            ToPlayIdle();
            _lastAttackInd = 0;
         }
      }
      
      protected function toNextAttack() : void
      {
         if(_lastAttackInd > ActionState.getAttackInd(CurrentState))
         {
            ToPlayIdle();
            updateDirection();
            ToAttack(ActionState.getAttackNameByInd(_lastAttackInd));
         }
         else
         {
            ToPlayIdle();
            _lastAttackInd = 0;
         }
      }
      
      protected function canNextAttack() : Boolean
      {
         return ActionState.isAttack(CurrentState);
      }
      
      override public function ToPlayIdle() : void
      {
         var _loc1_:String = "idle";
         if(this.userVo.useHurtNum > 0)
         {
            _loc1_ += this.userVo.currHurtNum;
         }
         setCurrentState(_loc1_);
      }
      
      override public function ToPlayAppear() : void
      {
         setCurrentState("appear");
      }
      
      override public function ToPlayWalk() : void
      {
         setCurrentState("walk");
      }
      
      override public function ToPlayRun() : void
      {
         setCurrentState("runNormal");
      }
      
      public function ToPlayDead() : void
      {
         setCurrentState("dead");
      }
      
      override public function ToIdle() : void
      {
         super.ToIdle();
         setCurrentState("idle");
      }
      
      override public function ToWalk(param1:Vector2D) : void
      {
         if(buff_jing_zu)
         {
            param1.setXY(0,0);
         }
         if(gameObject.moveType == 1)
         {
            if(!this.isFly)
            {
               param1.y = NaN;
            }
            else if(param1.y > 0)
            {
               param1.y = 1;
            }
            else if(param1.y < 0)
            {
               param1.y = -1;
            }
            if(param1.x > 0)
            {
               param1.x = 1;
            }
            else if(param1.x < 0)
            {
               param1.x = -1;
            }
         }
         _keyDir.setXY(param1.x,param1.y);
         if(this.userVo.isRobot)
         {
            _iskeyDirDouble = true;
            _iskeyDirDouble = onRobatToWalk(_iskeyDirDouble);
         }
         if(gameObject.moveType == 1)
         {
            if(param1.x != 0)
            {
               SetDirection(param1);
            }
         }
      }
      
      protected function onRobatToWalk(param1:Boolean) : Boolean
      {
         return param1;
      }
      
      override public function ToJump() : void
      {
         super.ToJump();
         if(canJump())
         {
            this.breakAction(CurrentState,null,null);
            if(_jumpNum == 0)
            {
               setCurrentState("jumpNormal");
               _onGround = false;
            }
            else if(_jumpNum >= 1)
            {
               setCurrentState("jumpTwo");
            }
         }
      }
      
      override public function ToJumpByAI(param1:Boolean) : void
      {
         super.ToJumpByAI(param1);
         _keyJump = param1;
      }
      
      override public function ToJumpDownByAI(param1:Boolean) : void
      {
         super.ToJumpDownByAI(param1);
         _keyJumpDown = param1;
      }
      
      private function checkOnGround() : void
      {
         var _loc3_:Body = null;
         var _loc8_:int = 0;
         var _loc1_:Vec2 = null;
         var _loc2_:Ray = null;
         var _loc7_:InteractionFilter = null;
         var _loc4_:RayResult = null;
         if(!filter1)
         {
            filter1 = new InteractionFilter(512);
            filter1.collisionMask = 512;
            filter2 = new InteractionFilter(256);
            filter2.collisionMask = 256;
            filter3 = new InteractionFilter(1024);
            filter3.collisionMask = 1024;
         }
         _onGround = false;
         var _loc5_:Number = 16;
         var _loc6_:BodyList = new BodyList();
         Nape.Ins.space.bodiesInCircle(this._body.body.position,_loc5_,false,filter1,_loc6_);
         Nape.Ins.space.bodiesInCircle(this._body.body.position,_loc5_,false,filter2,_loc6_);
         _loc8_ = 0;
         while(_loc8_ < _loc6_.length)
         {
            _loc3_ = _loc6_.at(_loc8_);
            if(_loc6_.length == 1 && _currentFootGround && _loc3_.id == _currentFootGround.id)
            {
               _onGround = true;
               break;
            }
            if(_loc3_.id != this._body.body.id)
            {
               if(!_currentIgnoreGround || _currentIgnoreGround && _loc3_.id != _currentIgnoreGround.id)
               {
                  _loc1_ = this.GetPosition().toVec2;
                  _loc1_.y -= 1;
                  _loc2_ = new Ray(_loc1_,Vec2.weak(0,1));
                  _loc2_.maxDistance = 16;
                  if(_loc3_.userData && _loc3_.userData.data)
                  {
                     if(RigidBody(_loc3_.userData.data.body).collisionGroup == 256)
                     {
                        _loc2_.maxDistance = 20;
                     }
                  }
                  _loc7_ = new InteractionFilter(CollisionGroup.RAY,0x0100 | 0x0200 | 0x0400);
                  _loc4_ = Nape.Ins.space.rayCast(_loc2_,false,_loc7_);
                  if(_loc4_)
                  {
                     _onGround = true;
                     _currentFootGround = _loc3_;
                     break;
                  }
               }
            }
            _loc8_++;
         }
         _loc6_.clear();
         if(this._onGround)
         {
            if(this._body.Velocity.y >= 0)
            {
            }
            if(this._jumpNum > 0)
            {
            }
            this._jumpNum = 0;
            _nowJumpInd = 0;
         }
      }
      
      protected function updateDirection() : void
      {
         var _loc1_:Vector2D = null;
         if(canUpdateDirection())
         {
            if(_keyDir.x != 0 && _keyDir.x != this.gameObject.DirectionX)
            {
               _loc1_ = Vector2D.getV2(_keyDir.x,0);
               SetDirection(_loc1_);
               _loc1_.dispose();
            }
         }
      }
      
      protected function getSkillByAc(param1:String) : SkillConfigVO
      {
         if(!_manConfig)
         {
            return null;
         }
         var _loc2_:SkillConfigVO = _manConfig.skills[param1];
         var _loc3_:PetUserVO = this.userVo as PetUserVO;
         if(_loc2_ && _loc3_ && _loc3_.facadeId > 0)
         {
            _loc2_ = this.userVo.getSkillConfigByID(_loc2_.id);
         }
         return _loc2_;
      }
      
      private function updateAction() : void
      {
         var _loc4_:TakeSkillParam = null;
         var _loc2_:Boolean = false;
         var _loc1_:Boolean = false;
         var _loc5_:TakeSkillParam = null;
         var _loc3_:* = undefined;
         if(_keyAttack)
         {
            if(!this.isFly)
            {
               if(_onGround)
               {
                  if(CurrentState == "runNormal" && hasRunAttack())
                  {
                     ToAttack("runAttack");
                  }
                  else
                  {
                     ToAttack("attack1");
                  }
               }
               else if(manConfig.jumpAttack > 0)
               {
                  ToAttack("jumpAttack");
               }
               else
               {
                  ToAttack("attack1");
               }
            }
            else
            {
               ToAttack("attack1");
            }
         }
         else if(_keySkill != null)
         {
            if(_onGround == false)
            {
               if(getRealSkillAc(_keySkill))
               {
                  if(getSkillConfigVo(_keySkill).canUseInSKy || this.isFly)
                  {
                     ToAttack(_keySkill);
                  }
                  else
                  {
                     onCanNotSkillInSky(_keySkill);
                  }
               }
               else
               {
                  _loc4_ = this.userVo.takeSkills[_keySkill];
                  if(_loc4_)
                  {
                     if(_loc4_.isItem())
                     {
                        ToAttack(_keySkill);
                        return;
                     }
                  }
               }
            }
            else if(getRealSkillAc(_keySkill))
            {
               if(getSkillConfigVo(_keySkill) && getSkillConfigVo(_keySkill).canUseInGround || this.isFly)
               {
                  ToAttack(_keySkill);
               }
               else
               {
                  onCanNotUseInSky(getSkillConfigVo(_keySkill));
               }
            }
            else
            {
               ToAttack(_keySkill);
            }
         }
         else if(_keyItem != null)
         {
            _loc1_ = true;
            _loc5_ = this.userVo.takeSkills[_keyItem];
            if(_loc5_)
            {
               _loc3_ = ItemVoManager.getIns().getConfigVoById(_loc5_.itemId);
               if(_loc3_ && _loc3_.propType == 2100)
               {
                  _loc2_ = true;
               }
            }
            if(!_loc2_)
            {
               if(GameFrame.battleModelManager.levelInfo && GameFrame.battleModelManager.levelInfo.isMultiplayer)
               {
                  _loc1_ = false;
               }
               if(GameFrame.battleModelManager.levelInfo && GameFrame.battleModelManager.levelInfo.Config.isQc())
               {
                  _loc1_ = false;
               }
               if(GameFrame.battleModelManager.levelInfo && GameFrame.battleModelManager.levelInfo.Config.isXzQc())
               {
                  _loc1_ = false;
               }
               if(GameFrame.battleModelManager.levelInfo && GameFrame.battleModelManager.levelInfo.Config.isUnionBoss())
               {
                  _loc1_ = false;
               }
               else if(GameFrame.battleModelManager.levelInfo && GameFrame.battleModelManager.levelInfo.Config.isWorldBoss())
               {
                  _loc1_ = false;
               }
               else if(GameFrame.battleModelManager.levelInfo && GameFrame.battleModelManager.levelInfo.Config.islh())
               {
                  _loc1_ = false;
               }
            }
            if(_loc1_)
            {
               if(_loc5_)
               {
                  if(_loc5_.isItem() && ModelManager.checkItemCanUseInLevel(_loc5_.itemId))
                  {
                     ToAttack(_keyItem);
                     if(!_loc2_)
                     {
                        return;
                     }
                  }
               }
               else if(this.userVo.isMonsterTransforming && UserVO(this.userVo).transformingTakeSkill)
               {
                  if(GameFrame.time - this._monsterTransformingTime >= 3 && UserVO(this.userVo).transformingTakeSkill.acname == _keyItem)
                  {
                     this.onSummonIdleTimeUp();
                  }
               }
            }
         }
         if(isInAttacking)
         {
            if(_keyJump)
            {
               ToJump();
            }
            return;
         }
         if(_onGround || this.gameObject.moveType == 2)
         {
            if(canWalk())
            {
               if(Velocity.x != 0 && _keyDir.x != 0)
               {
                  if(_iskeyDirDouble)
                  {
                     ToPlayRun();
                  }
                  else
                  {
                     ToPlayWalk();
                  }
               }
               else if(Velocity.length > 0 && _keyDir.length > 0 && this.gameObject.moveType == 2)
               {
                  if(_iskeyDirDouble)
                  {
                     ToPlayRun();
                  }
                  else
                  {
                     ToPlayWalk();
                  }
               }
               else
               {
                  ToPlayIdle();
               }
            }
         }
         else
         {
            if(CurrentState == "walk" || CurrentState == "runNormal")
            {
               ToPlayIdle();
            }
            if(this.body.Velocity.y > 0)
            {
               setCurrentState("jumpDown");
            }
         }
         if(_keyJump)
         {
            ToJump();
         }
         if(_keyJumpDown && _onGround)
         {
            setCurrentState("jumpDown");
         }
      }
      
      protected function onCanNotSkillInSky(param1:String) : void
      {
      }
      
      protected function onCanNotUseInSky(param1:SkillConfigVO) : void
      {
      }
      
      protected function hasRunAttack() : Boolean
      {
         return true;
      }
      
      public function get isInAttacking() : Boolean
      {
         var _loc1_:Boolean = _action_skillNames.indexOf(CurrentState) > -1;
         var _loc3_:Boolean = ActionState.ATTACK_NAMES.indexOf(CurrentState) > -1;
         var _loc2_:Boolean = CurrentState == "throwItem";
         return _loc1_ || _loc3_ || _loc2_;
      }
      
      public function SetCurrentState(param1:*) : void
      {
         this.setCurrentState(param1);
      }
      
      protected function setCurrentState(param1:String) : void
      {
         if(param1 == "jumpDown")
         {
            if(this._animator.hasAnimation(param1) == false)
            {
               return;
            }
         }
         if(param1 == "protect")
         {
            if(this._animator.hasAnimation(param1) == false)
            {
               return;
            }
         }
         if(CurrentState == param1)
         {
            return;
         }
         if(isDie && (CurrentState == "dead" || CurrentState == "dead1" || CurrentState == "dead2"))
         {
            return;
         }
         stopSoundEff(CurrentState);
         if(CurrentState == "skillXp2")
         {
         }
         if(param1 == "idle")
         {
            if(isDie)
            {
            }
         }
         if(param1 == "dead1")
         {
            if(isDie)
            {
            }
         }
         if(_nextCurrent && param1 != _nextCurrent)
         {
            _nextCurrent = null;
            CanAI = true;
         }
         if(this.isFly && (param1 == "walk" || param1 == "runNormal" || param1 == "jumpDown"))
         {
            param1 = "idle";
         }
         AnimatorPlay(param1);
         _currentState = param1;
         _currentStateID = _currentStateID + 1;
      }
      
      protected function stopSoundEff(param1:String) : void
      {
         var _loc2_:SoundChannel = null;
         if(_currentStateSound)
         {
            _loc2_ = _currentStateSound[param1];
            if(_loc2_)
            {
               _loc2_.stop();
               delete _currentStateSound[param1];
            }
         }
      }
      
      protected function AnimatorPlay(param1:String) : void
      {
         if(deleted)
         {
            return;
         }
         if(_animator && _animator.deleted)
         {
            return;
         }
         if(_animator.hasAnimation(param1) == false)
         {
            param1 = "idle";
         }
         if(this.summonSkill && summonSkill.isSummonItem)
         {
            if(param1 == "idle")
            {
            }
         }
         _animator.Play(param1);
      }
      
      protected function calVelocity() : void
      {
         var _loc2_:RigidBody = null;
         var _loc3_:Number = NaN;
         Velocity.setXY(0,0);
         _walkVelocity.setXY(0,0);
         if(canWalk())
         {
            if(_iskeyDirDouble == false)
            {
               _walkVelocity.setXY(GetWalkSpeed() * _keyDir.x,_keyDir.y * GetWalkSpeed());
            }
            else
            {
               _walkVelocity.setXY(GetRunSpeed() * _keyDir.x,_keyDir.y * GetRunSpeed());
            }
            if(isFly)
            {
               _walkVelocity.setXY(this.GetFlySpeed() * _keyDir.x,_keyDir.y * this.GetFlySpeed());
            }
         }
         if(this._keyDir.x == 0 && CurrentState == "idle" && _onGround && _currentFootGround)
         {
            _loc2_ = BodyUserData(_currentFootGround.userData.data).body;
            if(_loc2_.gameObject.tags.indexOf("platform") > -1)
            {
               Velocity.x = GameFrame.bodyToNormalVeloctiy(_loc2_.Velocity.x,0).x;
               if(_loc2_.Velocity.y == 0)
               {
                  Velocity.y = -1;
               }
            }
         }
         if(this.isVelocityRightZero && _walkVelocity.x > 0)
         {
            _walkVelocity.x = _walkVelocity.y = 0;
         }
         if(this.isVelocityLeftZero && _walkVelocity.x < 0)
         {
            _walkVelocity.x = _walkVelocity.y = 0;
         }
         Velocity.x += _walkVelocity.x;
         if(!this.isFly)
         {
            Velocity.y += _walkVelocity.y;
         }
         if(_walkVelocity.length == 0)
         {
            Velocity.x += _walkHurtVelo.x;
            Velocity.y += _walkHurtVelo.y;
         }
         else
         {
            Velocity.x += Math.abs(_walkHurtVelo.x) * _keyDir.x * -1;
            Velocity.y += _walkHurtVelo.y;
         }
         Velocity.x += _otherVelo.x;
         Velocity.y += _otherVelo.y;
         Velocity.x += _hurtVelo.x;
         Velocity.y += _hurtVelo.y;
         this.resetVel(Velocity);
         var _loc1_:Vector2D = GameFrame.normalToBodyVelocityWeak(Velocity.x,Velocity.y);
         if(this._body == null)
         {
            this._body = this.gameObject.getComponent(RigidBody) as RigidBody;
         }
         if(this.gameObject.moveType == 1 && Velocity.y == 0)
         {
            _loc1_.y = this._body.Velocity.y;
         }
         if(this.manConfig && this.manConfig.moveType == 4)
         {
            if(waterScreenRange)
            {
               _loc3_ = manConfig.bodySize;
               if(this._animator)
               {
                  _loc3_ = this._animator.Display.height;
               }
               if(_body.position.y - _loc3_ < waterScreenRange.y)
               {
                  _loc1_.y = 0;
               }
            }
         }
         if(_keyJump)
         {
            if(canJump() == false)
            {
            }
            if(canJump())
            {
               _loc1_.y = this.getJumpForce();
               if(this._currentFootGround && this._currentFootGround.velocity)
               {
                  if(this._currentFootGround.velocity.y < 0)
                  {
                     if(_jumpNum == 0)
                     {
                        _loc1_.y += this._currentFootGround.velocity.y;
                     }
                  }
               }
               _jumpNum = _jumpNum + 1;
               if(onWater)
               {
                  _jumpNum = 0;
               }
               _nowJumpInd = _nowJumpInd + 1;
               this._groundFrame = 0;
            }
         }
         if(this.body.allowMovement == false)
         {
            _loc1_.setXY(0,0);
         }
         if(this.isFly)
         {
            this._fly.calVelocity(GameFrame.normalToBodyVelocity(_walkVelocity.x,_walkVelocity.y));
         }
         this._body.Velocity = _loc1_;
         _loc1_.dispose();
      }
      
      protected function resetVel(param1:Vector2D) : void
      {
         var _loc3_:Number = NaN;
         var _loc4_:int = 0;
         var _loc2_:Number = Number(this.userVo.getBuffProperty("velocityPercent") || 0);
         if(isNaN(_loc2_))
         {
            _loc2_ = 0;
         }
         _loc2_ += 1;
         param1.x *= _loc2_;
         param1.y *= _loc2_;
         _loc4_ = 0;
         while(_loc4_ < this._lastVelocityBuffs.length)
         {
            if(isNaN(_loc3_))
            {
               _loc3_ = 0;
            }
            _loc3_ += this._lastVelocityBuffs[_loc4_].config.attributeV1;
            _loc4_++;
         }
         if(isNaN(_loc3_) == false)
         {
            param1.x *= _loc3_;
            param1.y *= _loc3_;
         }
      }
      
      private function getJumpForce() : Number
      {
         var _loc1_:Number = this.jumpForce;
         return _loc1_ * (1 + this.userVo.getBuffProperty("jumpForce"));
      }
      
      override public function SetVelocity(param1:Vector2D) : void
      {
         if(deleted)
         {
            return;
         }
         if(this.Velocity.equals(param1))
         {
         }
         super.SetVelocity(param1);
         if(this.walkDir.x == 0)
         {
            param1.x = NaN;
         }
         if(this.walkDir.y == 0)
         {
            param1.y = NaN;
         }
         calVelocity();
      }
      
      protected function canWalk() : Boolean
      {
         return _isInStiff == false;
      }
      
      override public function get CanWalk() : Boolean
      {
         if(buff_jing_zu)
         {
            return false;
         }
         return canWalk();
      }
      
      override public function get CanSkill() : Boolean
      {
         if(buff_cheng_mo || isOnlyCanWalk || buff_cheng_mo2)
         {
            return false;
         }
         return super.CanSkill;
      }
      
      override public function get GetCanSkillByYunXuan() : Boolean
      {
         if(isYunXian())
         {
            return false;
         }
         return super.GetCanSkillByYunXuan;
      }
      
      override public function get CanAttack() : Boolean
      {
         if(buff_can_not_attack || isOnlyCanWalk)
         {
            return false;
         }
         return super.CanAttack;
      }
      
      protected function canUpdateDirection() : Boolean
      {
         return _isInStiff == false;
      }
      
      protected function canJump() : Boolean
      {
         if(this.isFly)
         {
            return false;
         }
         if(_canJump == false)
         {
            return false;
         }
         if(_isInStiff || isOnlyCanWalk)
         {
            return false;
         }
         if(_jumpNum >= this.getJumpTotal())
         {
            return false;
         }
         return true;
      }
      
      private function getJumpTotal() : int
      {
         return jumpTotal + this.userVo.getBuffProperty("jumpNum");
      }
      
      public function get CurrentState() : String
      {
         return _currentState;
      }
      
      public function get manConfig() : ManConfigVO
      {
         return _manConfig;
      }
      
      public function get manRes() : ManResourceVO
      {
         return _manRes;
      }
      
      public function get walkDir() : Vector2D
      {
         return _walkDir;
      }
      
      public function set walkDir(param1:Vector2D) : void
      {
         _walkDir = param1;
      }
      
      override public function ToAttack(param1:String, param2:String = null) : void
      {
         var _loc5_:TakeSkillParam = null;
         var _loc14_:Boolean = false;
         var _loc12_:Array = null;
         var _loc7_:int = 0;
         var _loc9_:String = null;
         var _loc3_:Array = null;
         var _loc4_:Boolean = false;
         var _loc11_:String = getRealSkillAc(param1);
         if(param1 == "aoyiSkill" || param1 == "skillXp")
         {
            param1;
         }
         SimpleTextLog.getIns().log2(this.userVo.name,this.userVo.campId,"ToAttack=" + param1,param2,_loc11_);
         if(!_loc11_)
         {
            _loc5_ = this.userVo.takeSkills[param1];
            if(_loc5_)
            {
               if(_loc5_.isEmoji())
               {
                  ToUserItem(_loc5_);
                  return;
               }
               if(_loc5_.isItem() && !isInAttacking)
               {
                  ToUserItem(_loc5_);
                  return;
               }
            }
            return;
         }
         if(param1 == "aoyiSkill")
         {
            this.toWushuan();
            return;
         }
         var _loc13_:SkillConfigVO = getSkillConfigVo(param1);
         if(isInAttacking)
         {
            if(ActionState.isAttack(_loc11_))
            {
               _lastAttackInd = ActionState.getAttackInd(CurrentState) + 1;
               SimpleTextLog.getIns().log2("CurrentState   =" + CurrentState,_lastAttackInd);
               if(_lastAttackInd > _attackMax)
               {
                  _lastAttackInd = 0;
               }
            }
            if(!_loc13_.breakActionNames || _loc13_.breakActionNames && _loc13_.breakActionNames.indexOf(CurrentState) < 0)
            {
               SimpleTextLog.getIns().log2(_loc11_ + _loc13_.name + "不能打断" + CurrentState);
               if(_loc11_ == "protect")
               {
                  this.userVo.nowProScore = this.userVo.nowProScorePrev;
               }
               SimpleTextLog.getIns().log2("this.userVo.nowProScore=" + this.userVo.nowProScore,"this.userVo.nowProScorePrev=" + this.userVo.nowProScorePrev);
               _loc14_ = false;
               if(getSkillConfigVoByAnimationName(CurrentState) && getSkillConfigVoByAnimationName(CurrentState).breakByActionFrameNames)
               {
                  _loc12_ = getSkillConfigVoByAnimationName(CurrentState).breakByActionFrameNames;
                  _loc7_ = 0;
                  while(_loc7_ < _loc12_.length)
                  {
                     _loc9_ = _loc12_[_loc7_];
                     _loc3_ = _loc9_.split("-");
                     if(_loc3_[0] == _loc11_ && this._animator.currentFrame >= int(_loc3_[1]))
                     {
                        _loc14_ = true;
                        break;
                     }
                     _loc7_++;
                  }
               }
               if(!_loc14_)
               {
                  return;
               }
            }
            this.breakAction(this.CurrentState,_loc13_,param1);
         }
         var _loc8_:Boolean = true;
         if(this.CanSkill == false && ActionState.isAttack(_loc11_) == false)
         {
            if(_loc11_ == "jumpAttack" || _loc11_ == "runAttack" || _loc11_ == "appear" || _loc11_ == "dead" || _loc11_ == "protect")
            {
               _loc8_ = true;
            }
            else
            {
               _loc8_ = false;
            }
            if(!_loc8_)
            {
               if(_loc11_ == "protect")
               {
                  this.userVo.nowProScore = this.userVo.nowProScorePrev;
               }
               return;
            }
         }
         if(this.CanAttack == false && (ActionState.isAttack(_loc11_) == true || "runAttack" == _loc11_ || "jumpAttack" == _loc11_))
         {
            this.ToIdle();
            return;
         }
         var _loc6_:Boolean = _loc13_.enabled;
         if(_loc6_)
         {
            _loc6_ = getMpEnough(_loc13_);
         }
         if(_loc6_)
         {
         }
         if(_loc6_)
         {
            _loc6_ = getCdEnough(_loc13_);
            if(!_loc6_)
            {
               SimpleTextLog.getIns().log2(this.gameObject.name + "cd不足=" + _loc13_.id,_loc13_.name,_loc13_.cdper);
            }
         }
         if(_loc6_)
         {
            _loc6_ = _loc13_.getHasClosed(BattleModelManager.getIns().levelInfo.Config.closeSkills) == false;
            if(_loc6_)
            {
            }
         }
         if(_loc6_)
         {
            if((this.userVo.type == "role" || this.userVo.type == "horse") && BattleModelManager.getIns().levelInfo.getLockKey(param1))
            {
               _loc6_ = false;
               SimpleTextLog.getIns().log2("LockKey被禁用了" + param1);
            }
         }
         if(_loc6_)
         {
            _loc6_ = this.getHPEnough(_loc13_);
            if(!_loc6_)
            {
               SimpleTextLog.getIns().log2(this.gameObject.name + "血量不足");
            }
         }
         if(_loc6_)
         {
            _loc13_.addXPTotal = 0;
            _loc13_.ringCount = 0;
            for each(var _loc10_:SkillConfigVO in _loc13_.subs)
            {
               if(_loc10_)
               {
                  _loc10_.addXPTotal = 0;
                  _loc10_.ringCount = 0;
               }
            }
            this.addAddDamage();
            if(_loc13_.id == 1103120 || _loc13_.id == 1103110 || _loc13_.id == 3103203 || _loc13_.id == 3103204)
            {
               if(_loc13_.id == 1103110 || _loc13_.id == 3103203)
               {
               }
               SetAddDamage(0);
            }
            else
            {
               removeHide(true);
            }
            _loc4_ = true;
            if(GameFrame.battleModelManager.levelInfo && GameFrame.battleModelManager.levelInfo.Config.isHalo())
            {
               if(this.screen != GameFrame.battleModelManager.levelInfo.nowScreen)
               {
                  _loc4_ = false;
               }
            }
            if(_loc13_.dialogIcon && _loc13_.dialogIcon != "" && _loc4_)
            {
               ApplicationFacade.getInstance().sendNotification("NF_MAN_RELEASE_SKILL",_loc13_);
            }
            onBefore_toAttack(_loc11_,_loc13_);
            toAttack(_loc11_,_loc13_);
            if(_loc11_ == "skill5")
            {
            }
         }
         else
         {
            SimpleTextLog.getIns().log2(this.gameObject.name + "canUse=false");
         }
      }
      
      protected function onBefore_toAttack(param1:String, param2:SkillConfigVO) : void
      {
      }
      
      public function breakAction(param1:Object, param2:SkillConfigVO, param3:String) : void
      {
      }
      
      public function ToUserItem(param1:TakeSkillParam) : void
      {
         SimpleTextLog.getIns().log2("ToUseItem");
      }
      
      public function removeHide(param1:Boolean = false) : void
      {
         var _loc3_:BuffVO = null;
         var _loc2_:Boolean = false;
         if(_buff_hides.length > 0)
         {
            _loc2_ = true;
         }
         if(_buff_hide)
         {
            _loc2_ = true;
         }
         if(_loc2_)
         {
            if(param1)
            {
               addAddDamage();
               if(this.userVo is MazeUserVO)
               {
                  ApplicationFacade.getInstance().sendNotification("CMD_ON_DAMAGE_XingDou",{
                     "attinfo":null,
                     "att":this,
                     "hur":this
                  },"hideToAttack");
               }
            }
            if(_buff_hide)
            {
               _buff_hide.Destroy();
            }
            _buff_hide = null;
            if(_buff_hides.length > 0)
            {
               while(_buff_hides.length > 0)
               {
                  _loc3_ = _buff_hides.shift();
                  _loc3_.Destroy();
               }
            }
         }
      }
      
      public function toAttack(param1:String, param2:SkillConfigVO) : void
      {
         var _loc9_:Number = NaN;
         var _loc6_:BuffVO = null;
         var _loc8_:int = 0;
         setCurrentState(param1);
         setCurrentVely0();
         RelaseSkill(param2,this.gameObject.Position.clone(),this.gameObject.Direction.clone());
         param2.reInitBeforeAttack();
         SimpleTextLog.getIns().log2("toAttack=",param1,"skc.id=" + param2.id,param2.name);
         _lastAttackInd = 0;
         var _loc5_:int = -getMp(param2);
         var _loc7_:Number = 0;
         var _loc3_:Number = 0;
         _loc8_ = 0;
         while(_loc8_ < this.buff_skill_consume_mp.length)
         {
            _loc6_ = this.buff_skill_consume_mp[_loc8_];
            if(_loc6_.config.validSkills && _loc6_.config.validSkills.length > 0)
            {
               if(_loc6_.config.validSkills.indexOf(String(param2.id)) > -1)
               {
                  _loc7_ += _loc6_.value;
               }
            }
            else
            {
               _loc3_ += _loc6_.value;
            }
            _loc8_++;
         }
         if(_loc7_ != 0)
         {
            _loc9_ = _loc7_ + _loc3_;
         }
         else
         {
            _loc9_ = _loc3_;
         }
         if(isNaN(_loc9_) == false)
         {
            _loc5_ *= 1 + _loc9_;
         }
         this.userVo.updateMp(_loc5_,false,"toattack");
         var _loc4_:int = -getHp(param2);
         this.userVo.updateHP(_loc4_,false,"toattack");
         this.calCd(param2,param1);
         _currentSkill = param2;
         param2.inUsing = true;
      }
      
      protected function calCd(param1:SkillConfigVO, param2:String) : void
      {
         var _loc3_:int = param1.level;
         if(_loc3_ >= param1.cd.length)
         {
            _loc3_ = param1.cd.length - 1;
         }
         param1.curCd = param1.getRealCD(param1.cd[_loc3_]);
         if(this.userVo.isQc || this.userVo.isPvP)
         {
            _loc3_ = param1.level;
            if(_loc3_ >= param1.pkCD.length)
            {
               _loc3_ = param1.pkCD.length - 1;
            }
            if(param1.pkCD.length < 1)
            {
               SimpleTextLog.getIns().log2(param2,"skc.pkCD.length=0");
               param1.curCd = 0;
            }
            else
            {
               param1.curCd = param1.getRealCD(param1.pkCD[_loc3_]);
            }
         }
         else if(this.userVo.isFightWorldBoss)
         {
            _loc3_ = param1.level;
            if(_loc3_ >= param1.worldBossCD.length)
            {
               _loc3_ = param1.worldBossCD.length - 1;
            }
            if(param1.worldBossCD.length < 1)
            {
               SimpleTextLog.getIns().log2(param2,"skc.worldBossCD.length=0");
               param1.curCd = 0;
            }
            else
            {
               param1.curCd = param1.getRealCD(param1.worldBossCD[_loc3_]);
            }
         }
         param1.ringCount = 0;
      }
      
      public function getSkillConfigVoByAnimationName(param1:String) : SkillConfigVO
      {
         if(!this.manConfig)
         {
            return null;
         }
         var _loc6_:ManConfigVO = this.manConfig;
         if(this.userVo && this.userVo.isTransforming)
         {
            if(param1 == "runAttack")
            {
               _loc6_ = this.userVo.configVo;
            }
         }
         for each(var _loc5_:SkillConfigVO in _loc6_.skills)
         {
            if(_loc5_.actionName == param1)
            {
               return _loc5_;
            }
         }
         for(var _loc4_:String in _loc6_.skills)
         {
            if(_loc4_ == param1)
            {
               return _loc6_.skills[_loc4_];
            }
         }
         if(param1.indexOf("_") == -1)
         {
            return null;
         }
         var _loc3_:Array = param1.split("_");
         var _loc2_:SkillConfigVO = _loc6_.skills[_loc3_[0]];
         if(_loc2_)
         {
            if(_loc2_.subs && _loc2_.subs.length > 0)
            {
               _loc2_ = _loc2_.subs[_loc3_[1] - 1];
               if(_loc2_)
               {
                  return _loc2_;
               }
            }
         }
         return null;
      }
      
      protected function getRealSkillAc(param1:String) : String
      {
         var _loc2_:SkillConfigVO = getSkillConfigVo(param1);
         if(_loc2_)
         {
            if(_loc2_.actionName != null)
            {
               param1 = _loc2_.actionName;
            }
         }
         else
         {
            param1 = null;
         }
         return param1;
      }
      
      private function setCurrentVely0() : void
      {
         if(CurrentState == "skill2")
         {
            Velocity.y = 0;
            this._body.Velocity = Velocity;
         }
      }
      
      override public function RelaseSkill(param1:SkillConfigVO, param2:Vector2D, param3:Vector2D) : void
      {
         var _loc11_:BuffVO = null;
         var _loc7_:int = 0;
         var _loc4_:SkillConfigVO = null;
         var _loc5_:SkillConfigVO = null;
         var _loc9_:Vector.<SkillParam> = undefined;
         var _loc6_:SkillParam = null;
         var _loc12_:Number = NaN;
         var _loc13_:Object = null;
         var _loc8_:int = 0;
         _loc8_ = 0;
         var _loc10_:int = 0;
         if(!currentWeapon || currentWeapon.Fire())
         {
            if(!param1)
            {
               return;
            }
            ReleaseMyBuff(param1);
            _loc7_ = 0;
            while(_loc7_ < this.buff_gailvs.length)
            {
               _loc11_ = this.buff_gailvs[_loc7_];
               if(_loc11_ && _loc11_.config.attributeV2 == 2)
               {
                  if(_loc11_.config.validSkills && _loc11_.config.validSkills.length > 0)
                  {
                     if(_loc11_.config.validSkills.indexOf(String(param1.id)) > -1)
                     {
                        if(GameFrame.battleModelManager.getRandom("bb") < _loc11_.config.attributeV1)
                        {
                           BuffManager.getIns().createBuffs(_loc11_.config.attributeV3,this,null);
                        }
                     }
                  }
                  else if(GameFrame.battleModelManager.getRandom("bb") < _loc11_.config.attributeV1)
                  {
                     BuffManager.getIns().createBuffs(_loc11_.config.attributeV3,this,null);
                  }
               }
               _loc7_++;
            }
            _loc4_ = param1;
            if(this.getIsTakeSecret(param1))
            {
               this.releaseSecretSkillBuff(param1);
               this.checkSkillChangeParam(param1);
               _loc5_ = this.checkSkillChangeSkillConfig(param1);
               param1 = _loc5_ || param1;
            }
            _loc9_ = SkillProxy.BuildSKillParam(param1);
            param1.custom2 = {};
            _loc12_ = -1;
            _loc8_ = 0;
            while(_loc8_ < _loc9_.length)
            {
               _loc6_ = _loc9_[_loc8_];
               if(_loc6_.attackedNumShare)
               {
                  if(_loc12_ == -1)
                  {
                     _loc12_ = EID.getId();
                  }
                  _loc6_.gameobjectId = _loc12_;
               }
               else if(_loc6_.attackedNumShareGroup)
               {
                  if(!_loc13_)
                  {
                     _loc13_ = {};
                  }
                  if(!_loc13_[_loc6_.attackedNumShareGroup])
                  {
                     _loc13_[_loc6_.attackedNumShareGroup] = EID.getId();
                  }
                  _loc6_.gameobjectId = _loc13_[_loc6_.attackedNumShareGroup];
               }
               _loc8_++;
            }
            _loc8_ = 0;
            while(_loc8_ < _loc9_.length)
            {
               _loc6_ = _loc9_[_loc8_];
               _loc6_.skillConfigToSecret = _loc4_;
               if(_loc6_.next)
               {
                  _loc6_.next.skillConfigToSecret = _loc4_;
                  if(_loc6_.next.next && manConfig && UserModelManager.isBL(manConfig.id))
                  {
                     _loc6_.next.next.skillConfigToSecret = _loc4_;
                  }
                  else if(_loc6_.next.next && manConfig && UserModelManager.isYy(manConfig.id))
                  {
                     _loc6_.next.next.skillConfigToSecret = _loc4_;
                  }
               }
               if(isNaN(_loc6_.currentStateID))
               {
                  _loc6_.currentStateID = this.currentStateID;
               }
               before_releaseSkillParam(_loc6_);
               releaseSkillParam(_loc6_,param2,param3);
               _loc8_++;
            }
            if(isNaN(param1.releaseAddPowerNum) == false)
            {
               _loc10_ = param1.releaseAddPowerNum;
               _loc10_ = this.calOnAddReleaseAddPowerNum(param1,_loc10_);
               UserVO(this.userVo).UpdatePower(_loc10_);
               this.onAddReleaseAddPowerNum(param1,_loc10_);
            }
         }
      }
      
      protected function calOnAddReleaseAddPowerNum(param1:SkillConfigVO, param2:int) : Number
      {
         return param2;
      }
      
      protected function onAddReleaseAddPowerNum(param1:SkillConfigVO, param2:int) : void
      {
      }
      
      protected function before_releaseSkillParam(param1:SkillParam) : void
      {
      }
      
      protected function checkTakeSecretSkill(param1:SkillParam, param2:int = 0) : void
      {
         var _loc9_:Boolean = false;
         var _loc4_:Array = null;
         var _loc10_:int = 0;
         var _loc6_:Object = null;
         var _loc3_:int = 0;
         var _loc7_:Object = null;
         var _loc8_:Object = null;
         var _loc5_:CheatVO = null;
         param1.takeSecretSkills = [];
         if(param1.skillConfigToSecret)
         {
            _loc9_ = false;
            _loc4_ = this.getIsTakeSecret(param1.skillConfigToSecret) as Array;
            if(!_loc4_)
            {
               if(param1.skillConfig.parent)
               {
                  _loc4_ = this.userVo.getSecretSkillBySkillId(param1.skillConfigToSecret.parent.id);
                  _loc9_ = true;
               }
            }
            if(_loc4_)
            {
               _loc10_ = 0;
               for(; _loc10_ < _loc4_.length; _loc10_++)
               {
                  _loc6_ = _loc4_[_loc10_];
                  _loc3_ = int(_loc6_.id);
                  _loc7_ = SecretSkillConfigProxy.getConfigById(_loc3_,false);
                  if(_loc7_)
                  {
                     if(_loc7_.custom && _loc7_.custom != "")
                     {
                        _loc8_ = JSON.parse(_loc7_.custom).s;
                        if(_loc8_.secretSkillTag > 0 && _loc8_.secretSkillTag != param2)
                        {
                           continue;
                        }
                     }
                     if(_loc9_)
                     {
                        _loc5_ = new CheatVO();
                        _loc5_.id = _loc7_.id;
                        _loc5_.buildChild(_loc7_,_loc6_.level,param1.skillConfig.getRealLevel());
                     }
                     else
                     {
                        _loc5_ = new CheatVO();
                        _loc5_.id = _loc7_.id;
                        _loc5_.build(_loc7_,_loc6_.level,param1.skillConfig.getRealLevel());
                     }
                     if(_loc5_)
                     {
                        _loc5_.SecretObj = _loc6_;
                     }
                     param1.takeSecretSkills.push(_loc5_);
                  }
               }
            }
         }
      }
      
      private function releaseSecretSkillBuff(param1:SkillConfigVO) : void
      {
         var _loc3_:Array = null;
         var _loc9_:int = 0;
         var _loc5_:Object = null;
         var _loc2_:int = 0;
         var _loc6_:Object = null;
         var _loc7_:Object = null;
         var _loc4_:CheatVO = null;
         var _loc8_:int = 0;
         if(param1)
         {
            _loc3_ = this.getIsTakeSecret(param1) as Array;
            if(_loc3_)
            {
               _loc9_ = 0;
               for(; _loc9_ < _loc3_.length; _loc9_++)
               {
                  _loc5_ = _loc3_[_loc9_];
                  _loc2_ = int(_loc5_.id);
                  _loc6_ = SecretSkillConfigProxy.getConfigById(_loc2_,false);
                  if(_loc6_)
                  {
                     if(_loc6_.custom && _loc6_.custom != "")
                     {
                        _loc7_ = JSON.parse(_loc6_.custom).s;
                        if(_loc7_.secretSkillTag > 0 && _loc7_.secretSkillTag != this.userVo.secretSkillTag)
                        {
                           continue;
                        }
                     }
                     _loc4_ = new CheatVO();
                     _loc4_.build(_loc6_,_loc5_.level,param1.getRealLevel());
                     if(_loc4_.buffs)
                     {
                        _loc8_ = 0;
                        while(_loc8_ < _loc4_.buffs.length)
                        {
                           BuffManager.getIns().createBuffs(_loc4_.buffs[_loc8_],this,null,null,null,null,{"skc":param1});
                           if(_loc4_.custom && _loc4_.custom.type == 2)
                           {
                              if(!this.actionBuffs[_loc4_.custom.actionName])
                              {
                                 this.actionBuffs[_loc4_.custom.actionName] = [];
                              }
                              this.actionBuffs[_loc4_.custom.actionName].push(_loc4_.buffs[_loc8_]);
                           }
                           _loc8_++;
                        }
                     }
                     after_releaseSecretSkillBuff(param1,_loc4_);
                  }
               }
            }
         }
      }
      
      protected function after_releaseSecretSkillBuff(param1:SkillConfigVO, param2:CheatVO) : void
      {
      }
      
      protected function getIsTakeSecret(param1:SkillConfigVO) : Object
      {
         var _loc2_:Object = null;
         if(param1)
         {
            _loc2_ = this.userVo.getSecretSkillBySkillId(param1.id);
            if(_loc2_)
            {
               return _loc2_;
            }
         }
         return null;
      }
      
      protected function checkSkillChangeParam(param1:SkillConfigVO) : void
      {
         var _loc2_:Array = null;
         var _loc6_:int = 0;
         var _loc3_:Object = null;
         var _loc4_:Object = null;
         var _loc5_:Object = null;
         if(param1)
         {
            param1.data = param1.datas[0];
            _loc2_ = this.getIsTakeSecret(param1) as Array;
            _loc6_ = 0;
            for(; _loc6_ < _loc2_.length; _loc6_++)
            {
               _loc3_ = _loc2_[_loc6_];
               if(_loc3_)
               {
                  _loc4_ = SecretSkillConfigProxy.getConfigById(_loc3_.id,false);
                  if(_loc4_)
                  {
                     if(!_loc4_.skillAttrT && _loc4_.paramLink)
                     {
                        if(_loc4_.custom && _loc4_.custom != "")
                        {
                           _loc5_ = JSON.parse(_loc4_.custom).s;
                           if(_loc5_.secretSkillTag > 0 && _loc5_.secretSkillTag != this.userVo.secretSkillTag)
                           {
                              continue;
                           }
                        }
                        if(_loc4_.paramLink == "param1")
                        {
                           param1.data = param1.datas[1];
                        }
                     }
                  }
               }
            }
         }
      }
      
      protected function checkSkillChangeSkillConfig(param1:SkillConfigVO) : SkillConfigVO
      {
         var _loc2_:Array = null;
         var _loc7_:int = 0;
         var _loc3_:Object = null;
         var _loc5_:Object = null;
         var _loc6_:Object = null;
         var _loc4_:SkillConfigVO = null;
         if(param1)
         {
            _loc2_ = this.userVo.getSecretSkillBySkillId(param1.id);
            if(_loc2_)
            {
               _loc7_ = 0;
               while(_loc7_ < _loc2_.length)
               {
                  _loc3_ = _loc2_[_loc7_];
                  if(_loc3_)
                  {
                     _loc5_ = SecretSkillConfigProxy.getConfigById(_loc3_.id,false);
                     if(_loc5_)
                     {
                        if(_loc5_.custom && _loc5_.custom != "")
                        {
                           _loc6_ = JSON.parse(_loc5_.custom).s;
                           if(!(_loc6_.secretSkillTag > 0 && _loc6_.secretSkillTag != this.userVo.secretSkillTag))
                           {
                              if(_loc6_.changeSkillId > 0)
                              {
                                 _loc4_ = SkillModelManager.getIns().getSkillConfigVOByID(_loc6_.changeSkillId,true);
                                 _loc4_.level = param1.level;
                                 return _loc4_;
                              }
                           }
                        }
                     }
                  }
                  _loc7_++;
               }
            }
         }
         return null;
      }
      
      public function RelaseSkillByAttackedNextSkillId(param1:SkillConfigVO, param2:Vector2D, param3:Vector2D, param4:GameObject) : void
      {
         var _loc5_:Vector.<SkillParam> = undefined;
         var _loc6_:SkillParam = null;
         var _loc7_:int = 0;
         if(!currentWeapon || currentWeapon.Fire())
         {
            if(!param1)
            {
               return;
            }
            ReleaseMyBuff(param1);
            _loc5_ = SkillProxy.BuildSKillParam(param1);
            param1.custom2 = {};
            _loc7_ = 0;
            while(_loc7_ < _loc5_.length)
            {
               _loc6_ = _loc5_[_loc7_];
               _loc6_.skillConfigToSecret = param1;
               _loc6_.lastHurtGameObject = param4;
               releaseSkillParam(_loc6_,param2,param3);
               _loc7_++;
            }
         }
      }
      
      public function releaseSkillParam(param1:SkillParam, param2:Vector2D, param3:Vector2D) : void
      {
         var _loc15_:* = null;
         var _loc16_:Number = NaN;
         var _loc22_:Number = NaN;
         var _loc17_:Number = NaN;
         var _loc24_:int = 0;
         var _loc18_:Vector2D = null;
         var _loc20_:GameObject = null;
         var _loc9_:Vector.<GameObject> = undefined;
         var _loc8_:Vector2D = null;
         var _loc6_:ManEntity = null;
         var _loc21_:Vector2D = null;
         var _loc23_:Vector2D = null;
         var _loc25_:Vector2D = null;
         var _loc13_:Vector2D = null;
         var _loc7_:Number = NaN;
         var _loc12_:Number = NaN;
         var _loc19_:Number = NaN;
         var _loc5_:GameObject = null;
         var _loc14_:Vector2D = null;
         var _loc10_:Number = NaN;
         _loc13_ = null;
         _loc15_ = undefined;
         this.checkTakeSecretSkill(param1);
         if(param1.type == 9 || param1.type == 11)
         {
            param1.CalSummonPos();
         }
         var _loc11_:Vector2D = param2.clone();
         calPos(param1,_loc11_);
         if(param1.lockDirection > 0)
         {
            _loc11_.x += param1.lockDirection * param1.x;
         }
         else
         {
            _loc11_.x += this.GetDirection().x * param1.x;
         }
         if(!((param1.locatePostionType == 9 || param1.locatePostionType == 91 || param1.locatePostionType == 92 || param1.locatePostionType == 24 || param1.locatePostionType == 61 || param1.locatePostionType == 71 || param1.locatePostionType == 64) && param1.useLocateFixedPostion == false))
         {
            _loc11_.y += param1.y;
         }
         var _loc4_:Number = param1.shootFrame * (1 / _animator.Fps);
         if(param1.arrowNum > 0)
         {
            _loc16_ = (param1.arrowNum - 1) * param1.arrowDisAngle;
            _loc22_ = -_loc16_ / 2;
            _loc17_ = _loc22_ = _loc22_ + param1.arrowAngle;
            _loc24_ = 0;
            while(_loc24_ < param1.arrowNum)
            {
               _loc11_ = param2.clone();
               calPos(param1,_loc11_);
               if(param1.lockDirection > 0)
               {
                  _loc11_.x += param1.lockDirection * param1.x + param1.arrowOffsetX * _loc24_;
               }
               else
               {
                  _loc11_.x += getAttackDir() * param1.x + param1.arrowOffsetX * _loc24_;
               }
               if(!((param1.locatePostionType == 9 || param1.locatePostionType == 91 || param1.locatePostionType == 92 || param1.locatePostionType == 24 || param1.locatePostionType == 61 || param1.locatePostionType == 71 || param1.locatePostionType == 261 || param1.locatePostionType == 263 || param1.locatePostionType == 266 || param1.locatePostionType == 262 || param1.locatePostionType == 264 || param1.locatePostionType == 64) && param1.useLocateFixedPostion == false))
               {
                  _loc11_.y += param1.y;
               }
               _loc15_ = param3.clone();
               _loc15_ = getAttackFromDir(_loc15_);
               if(param1.lockDirection > 0)
               {
                  if(param1.lockDirection == 1)
                  {
                     _loc15_.x = 1;
                     _loc15_.y = 0;
                  }
                  else if(param1.lockDirection == -1)
                  {
                     _loc15_.x = -1;
                     _loc15_.y = 0;
                  }
               }
               else if(param1.lockDirection == -1)
               {
                  _loc15_.x = -1;
                  _loc15_.y = 0;
               }
               if(_loc15_.x == -1)
               {
                  _loc17_ = 180 - _loc17_;
                  _loc15_.angle = MathUtils.jiaoDu2Hudu(_loc17_);
               }
               else if(_loc15_.x == 1)
               {
                  _loc15_.angle = MathUtils.jiaoDu2Hudu(_loc17_);
               }
               if(param1.type == 13)
               {
                  _loc18_ = Vector2D.right;
                  _loc18_.angle = _loc15_.angle;
                  _loc18_.length = param1.arrowCenterDistance;
                  _loc11_ = _loc11_.add(_loc18_);
                  _loc15_.angle += 3.141592653589793;
               }
               if(param1.isToTarget)
               {
                  _loc17_ = 0;
                  _loc20_ = GameFrame.battleModelManager.getHatredEntity(this.gameObject);
                  if(_loc20_ && _loc20_.deleted)
                  {
                     _loc20_ = null;
                  }
                  if(_loc20_ && _loc20_.tag == "fairy")
                  {
                     _loc20_ = null;
                  }
                  if(_loc20_ && _loc20_.tag == "weaponSpirit")
                  {
                     _loc20_ = null;
                  }
                  if(_loc20_)
                  {
                  }
                  if(param1.locatePostionType == 6)
                  {
                     _loc11_ = param2.clone();
                     _loc20_ = GameFrame.battleModelManager.getManInFrontNearNoMeCamp(this.GetDirection().x,this.campId,this.GetPosition().x,hasNoHideEffect());
                  }
                  if(param1.locatePostionType == 15)
                  {
                     _loc11_ = param2.clone();
                     _loc20_ = GameFrame.battleModelManager.getManInNearView(_loc11_,this.userVo.campId,false,this.hasNoHideEffect());
                  }
                  if(param1.locatePostionType == 31)
                  {
                     _loc11_ = param2.clone();
                     _loc20_ = GameFrame.battleModelManager.getManInNearView(_loc11_,this.userVo.campId == 1 ? 2 : 1,false,this.hasNoHideEffect(),[this.gameObject]);
                  }
                  if(!_loc20_ && this.gameObject.getComponent(ManFrameControl))
                  {
                     _loc20_ = GameFrame.battleModelManager.getManInFrontNearNoMeCamp(this.GetDirection().x,this.campId,this.GetPosition().x,hasNoHideEffect());
                  }
                  if(!_loc20_ && this is MagicWeaponEntity)
                  {
                     _loc20_ = GameFrame.battleModelManager.getManInFrontNearNoMeCamp(this.GetDirection().x,this.campId,this.GetPosition().x,hasNoHideEffect());
                     if(!_loc20_)
                     {
                        _loc9_ = GameFrame.battleModelManager.getManNoMeCamp(this.campId,hasNoHideEffect());
                        if(_loc9_ && _loc9_.length > 0)
                        {
                           _loc20_ = _loc9_[0];
                        }
                     }
                     if(_loc20_)
                     {
                        BattleModelManager.getIns().addHatredEntity(this.gameObject,_loc20_,1);
                     }
                  }
                  if(_loc20_)
                  {
                     if(param1.fixedTarget)
                     {
                        if(!param1.skillConfig.custom2)
                        {
                           param1.skillConfig.custom2 = {};
                        }
                        if(!param1.skillConfig.custom2.fixedTarget)
                        {
                           param1.skillConfig.custom2.fixedTarget = _loc20_;
                        }
                     }
                     _loc8_ = _loc20_.Position.clone();
                     _loc8_.y = _loc8_.y - 60;
                     _loc6_ = _loc20_.getComponent(ManEntity) as ManEntity;
                     if(_loc6_)
                     {
                        if(_loc6_.userVo && _loc6_.userVo.configVo && _loc6_.userVo.configVo.bodyRec)
                        {
                           _loc8_.y += 60;
                           _loc8_.y += _loc6_.userVo.configVo.bodyRec.y;
                           _loc8_.y += _loc6_.userVo.configVo.bodyRec.height / 2;
                        }
                     }
                     if(param1.useTargetOffset)
                     {
                        _loc8_ = _loc20_.Position.clone();
                        _loc8_.x = _loc8_.x + param1.targetOffset.x * this.GetDirection().x;
                        _loc8_.y += param1.targetOffset.y;
                        _loc21_ = _loc8_.subtract(this.GetPosition());
                        if(param1.isToTarget == false && param1.isToTargetNewest == false)
                        {
                           param1.shootTime = Math.abs(_loc21_.length / param1.shootSpeed);
                        }
                     }
                     _loc23_ = param2.clone();
                     _loc25_ = Vector2D.weak(_loc23_.x + param3.x * param1.x,_loc23_.y + param1.y);
                     _loc13_ = _loc8_.subtract(_loc25_);
                     _loc15_.angle = _loc13_.angle;
                     if(param1.turnDirectionByTarget)
                     {
                        _loc25_ = Vector2D.weak(_loc23_.x,_loc23_.y);
                        _loc13_ = _loc8_.subtract(_loc25_);
                        this.SetDirection(new Vector2D(_loc13_.x > 0 ? 1 : -1,0));
                     }
                     param1.toTargetDistance = Math.abs(_loc13_.x);
                     _loc7_ = _loc8_.subtract(_loc25_).x / (param1.shootSpeed / 5 + _loc20_.Velocity.length);
                     onGetTargetPos(param1,_loc20_,_loc8_);
                     param1.targetPostion = _loc8_.clone();
                     param1.targetPostion.x += _loc20_.Velocity.x * _loc7_;
                     param1.targetPostion.y += _loc20_.Velocity.y * _loc7_;
                  }
                  else
                  {
                     if(param1.useDefaultAngle)
                     {
                        _loc15_.angle = param1.defaultAngle * 3.141592653589793 / 180;
                        Debug.Log("找不到目标，用skp.defaultAngle度代替");
                     }
                     else
                     {
                        _loc15_.angle = -0.7853981633974483;
                        Debug.Log("找不到目标，用-45度代替");
                     }
                     param1.targetPostion = new Vector2D(this.GetPosition().x + 200,this.GetPosition().y);
                     param1.toTargetDistance = param1.targetPostion.x - (this.GetPosition().x + param3.x * param1.x);
                  }
               }
               else if(param1.toTargetPoint)
               {
                  _loc17_ = 0;
                  param1.targetPostion = new Vector2D(param1.toTargetPoint.x,param1.toTargetPoint.y);
                  this.onCalTargetPosition(param1.targetPostion);
                  param1.toTargetDistance = param1.targetPostion.x - (this.GetPosition().x + param3.x * param1.x);
               }
               else if(param1.toTargetSummonRec)
               {
                  if(param1.summonCoord)
                  {
                     _loc12_ = param1.summonCoord.x + this.gameObject.screenRangeConfigVo.x;
                     _loc19_ = param1.summonCoord.y + this.gameObject.screenRangeConfigVo.y;
                     _loc12_ += GameFrame.battleModelManager.getRandom("a") * param1.summonCoord.width;
                     _loc19_ += GameFrame.battleModelManager.getRandom("a") * param1.summonCoord.height;
                     _loc17_ = 0;
                     param1.targetPostion = new Vector2D(_loc12_,_loc19_);
                     this.onCalTargetPosition(param1.targetPostion);
                     param1.toTargetDistance = param1.targetPostion.x - (this.GetPosition().x + param3.x * param1.x);
                  }
               }
               if(param1.type == 12)
               {
                  _loc5_ = this.gameObject.parentGameObject;
                  if(_loc5_)
                  {
                     _loc14_ = _loc5_.Position.clone();
                     _loc14_.x = _loc14_.x + param1.backTomeOffse.x * _loc5_.DirectionX;
                     _loc14_.y += param1.backTomeOffse.y;
                     _loc14_ = _loc14_.subtract(this.GetPosition());
                     _loc15_.angle = _loc14_.angle;
                     _loc10_ = _loc14_.length / param1.shootSpeed;
                     param1.shootTime = _loc10_;
                  }
               }
               else if(param1.type == 23)
               {
                  _loc13_ = new Vector2D();
                  param1.CalSummonPos();
                  if(param1.targetPostion)
                  {
                     _loc13_ = param1.targetPostion.clone();
                  }
                  else if(param1.summonCoord)
                  {
                     _loc13_.x = param1.summonCoord.x + param1.summonCoord.width * Math.random();
                     _loc13_.y = param1.summonCoord.y + param1.summonCoord.height * Math.random();
                     param1.targetPostion = new Vector2D(_loc13_.x,_loc13_.y);
                  }
                  _loc13_ = _loc13_.subtract(_loc11_);
                  if(param1.turnDirectionByTarget)
                  {
                     _loc15_ = new Vector2D(_loc13_.x > 0 ? 1 : -1,0);
                     _loc11_ = param2.clone();
                     _loc11_.x = _loc11_.x + _loc15_.x * param1.x;
                     _loc11_.y += param1.y;
                  }
               }
               addSkillEntity(param1,_loc11_,_loc15_,null,_loc4_);
               _loc17_ = _loc22_ += param1.arrowDisAngle;
               _loc4_ += param1.arrowDisTime;
               _loc24_++;
            }
         }
         else
         {
            _loc15_ = param3.clone();
            if(param1.lockDirection > 0)
            {
               if(param1.lockDirection == 1)
               {
                  _loc15_.x = 1;
                  _loc15_.y = 0;
               }
               else if(param1.lockDirection == -1)
               {
                  _loc15_.x = -1;
                  _loc15_.y = 0;
               }
            }
            addSkillEntity(param1,_loc11_,_loc15_,null,_loc4_);
         }
      }
      
      protected function onCalTargetPosition(param1:Vector2D) : void
      {
      }
      
      protected function getAttackFromDir(param1:Vector2D) : Vector2D
      {
         return param1;
      }
      
      protected function getAttackDir() : Number
      {
         return this.GetDirection().x;
      }
      
      public function onGetTargetPos(param1:SkillParam, param2:GameObject, param3:Vector2D) : void
      {
      }
      
      private function calPos(param1:SkillParam, param2:Vector2D) : void
      {
         var _loc11_:GameObject = null;
         var _loc9_:Vector2D = null;
         var _loc4_:UserVOBase = null;
         var _loc3_:Vector.<GameObject> = undefined;
         _loc3_ = undefined;
         var _loc14_:Point = null;
         var _loc13_:Rectangle = null;
         _loc14_ = null;
         _loc13_ = null;
         _loc14_ = null;
         _loc13_ = null;
         _loc14_ = null;
         _loc13_ = null;
         _loc14_ = null;
         _loc13_ = null;
         _loc14_ = null;
         _loc13_ = null;
         _loc14_ = null;
         _loc13_ = null;
         _loc14_ = null;
         _loc13_ = null;
         var _loc7_:int = 0;
         _loc7_ = 0;
         var _loc12_:Number = NaN;
         var _loc10_:Rectangle = null;
         var _loc8_:int = 0;
         var _loc5_:int = 0;
         if(param1.type == 5)
         {
            return;
         }
         _loc11_ = GameFrame.battleModelManager.getHatredEntity(this.gameObject);
         var _loc6_:int = 0;
         switch(param1.locatePostionType)
         {
            case 2:
               param2.x = this.gameObject.screenRangeConfigVo.x;
               param2.y = this.gameObject.screenRangeConfigVo.y;
               break;
            case 5:
               if(!_loc11_)
               {
                  _loc3_ = BattleModelManager.getIns().getManNoMeCampHatred(this.gameObject);
                  if(_loc3_ && _loc3_.length > 0)
                  {
                     _loc11_ = _loc3_[0];
                  }
               }
               param1.selectMonsters ||= [];
               if(_loc11_)
               {
                  _loc9_ = _loc11_.Position.clone();
                  param2.x = _loc9_.x;
                  param2.y = _loc9_.y;
                  param1.selectMonsters.push(_loc11_);
               }
               break;
            case 16:
               _loc3_ = GameFrame.battleModelManager.getManNoMeCamp(this.campId,hasNoHideEffect());
               _loc6_ = 0;
               while(_loc6_ < _loc3_.length)
               {
                  _loc11_ = _loc3_[_loc6_];
                  if(_loc11_)
                  {
                     _loc14_ = new Point(0,0);
                     _loc14_ = _loc11_.localToGlobal(_loc14_);
                     _loc13_ = new Rectangle(0,0,940,600);
                     if(GameFrame.battleModelManager.levelInfo && GameFrame.battleModelManager.levelInfo.isMultiplayer)
                     {
                        break;
                     }
                     if(_loc13_.containsPoint(_loc14_))
                     {
                        break;
                     }
                     _loc11_ = null;
                  }
                  _loc6_++;
               }
               if(_loc11_)
               {
                  param2.x = _loc11_.Position.x;
                  param2.y = _loc11_.Position.y;
               }
               break;
            case 26:
               _loc3_ = GameFrame.battleModelManager.getManNoMeCampPlayerPriority(this.gameObject);
               _loc6_ = 0;
               while(_loc6_ < _loc3_.length)
               {
                  _loc11_ = _loc3_[_loc6_];
                  if(_loc11_)
                  {
                     _loc14_ = new Point(0,0);
                     _loc14_ = _loc11_.localToGlobal(_loc14_);
                     _loc13_ = new Rectangle(0,0,940,600);
                     if(GameFrame.battleModelManager.levelInfo && GameFrame.battleModelManager.levelInfo.isMultiplayer)
                     {
                        break;
                     }
                     if(GameFrame.battleModelManager.levelInfo.Config.shareScreen == false)
                     {
                        break;
                     }
                     if(_loc13_.containsPoint(_loc14_))
                     {
                        break;
                     }
                     _loc11_ = null;
                  }
                  _loc6_++;
               }
               if(_loc11_)
               {
                  param2.x = _loc11_.Position.x;
                  param2.y = _loc11_.Position.y;
               }
               break;
            case 261:
               _loc3_ = GameFrame.battleModelManager.getManNoMeCampPlayerPriority(this.gameObject);
               _loc6_ = 0;
               while(_loc6_ < _loc3_.length)
               {
                  _loc11_ = _loc3_[_loc6_];
                  if(_loc11_)
                  {
                     _loc14_ = new Point(0,0);
                     _loc14_ = _loc11_.localToGlobal(_loc14_);
                     _loc13_ = new Rectangle(0,0,940,600);
                     if(GameFrame.battleModelManager.levelInfo && GameFrame.battleModelManager.levelInfo.isMultiplayer)
                     {
                        break;
                     }
                     if(_loc13_.containsPoint(_loc14_))
                     {
                        break;
                     }
                     _loc11_ = null;
                  }
                  _loc6_++;
               }
               param2.y = 0;
               param2.y = param1.y;
               if(_loc11_)
               {
                  param2.x = _loc11_.Position.x;
               }
               break;
            case 263:
               _loc3_ = GameFrame.battleModelManager.getManNoMeCampPlayerPriority(this.gameObject);
               _loc6_ = 0;
               while(_loc6_ < _loc3_.length)
               {
                  _loc11_ = _loc3_[_loc6_];
                  if(_loc11_)
                  {
                     _loc14_ = new Point(_loc11_.Position.x,_loc11_.Position.y);
                     _loc13_ = new Rectangle(this.gameObject.screenRangeConfigVo.x,this.gameObject.screenRangeConfigVo.y,this.gameObject.screenRangeConfigVo.width,this.gameObject.screenRangeConfigVo.height);
                     if(_loc13_.containsPoint(_loc14_))
                     {
                        break;
                     }
                     _loc11_ = null;
                  }
                  _loc6_++;
               }
               param2.y = 0;
               param2.y = param1.y;
               if(_loc11_)
               {
                  param2.x = _loc11_.Position.x;
               }
               break;
            case 266:
               _loc3_ = GameFrame.battleModelManager.getManNoMeCampPlayerPriority(this.gameObject);
               _loc6_ = 0;
               while(_loc6_ < _loc3_.length)
               {
                  _loc11_ = _loc3_[_loc6_];
                  if(_loc11_)
                  {
                     _loc14_ = new Point(_loc11_.Position.x,_loc11_.Position.y);
                     _loc13_ = new Rectangle(this.gameObject.screenRangeConfigVo.x,this.gameObject.screenRangeConfigVo.y,this.gameObject.screenRangeConfigVo.width,this.gameObject.screenRangeConfigVo.height);
                     if(_loc13_.containsPoint(_loc14_))
                     {
                        break;
                     }
                     _loc11_ = null;
                  }
                  _loc6_++;
               }
               param2.y = 0;
               param2.y = param1.y;
               if(_loc11_)
               {
                  param2.x = this.gameObject.screenRangeConfigVo.x + param1.x;
                  param2.y = _loc11_.Position.y;
               }
               break;
            case 264:
               _loc3_ = GameFrame.battleModelManager.getManNoMeCampPlayerPriority(this.gameObject);
               _loc6_ = 0;
               while(_loc6_ < _loc3_.length)
               {
                  _loc11_ = _loc3_[_loc6_];
                  if(_loc11_)
                  {
                     _loc14_ = new Point(_loc11_.Position.x,_loc11_.Position.y);
                     _loc13_ = new Rectangle(this.gameObject.screenRangeConfigVo.x,this.gameObject.screenRangeConfigVo.y,this.gameObject.screenRangeConfigVo.width,this.gameObject.screenRangeConfigVo.height);
                     if(_loc13_.containsPoint(_loc14_))
                     {
                        break;
                     }
                     _loc11_ = null;
                  }
                  _loc6_++;
               }
               if(_loc11_)
               {
                  param2.x = _loc11_.Position.x;
                  param2.y = _loc11_.Position.y;
               }
               break;
            case 262:
               _loc3_ = GameFrame.battleModelManager.getManNoMeCampPlayerPriority(this.gameObject);
               _loc6_ = 0;
               while(_loc6_ < _loc3_.length)
               {
                  _loc11_ = _loc3_[_loc6_];
                  if(_loc11_)
                  {
                     _loc14_ = new Point(0,0);
                     _loc14_ = _loc11_.localToGlobal(_loc14_);
                     _loc13_ = new Rectangle(0,0,940,600);
                     if(GameFrame.battleModelManager.levelInfo && GameFrame.battleModelManager.levelInfo.isMultiplayer)
                     {
                        break;
                     }
                     if(_loc13_.containsPoint(_loc14_))
                     {
                        break;
                     }
                     _loc11_ = null;
                  }
                  _loc6_++;
               }
               param2.x = 0;
               param2.x = param1.x;
               if(_loc11_)
               {
                  param2.y = _loc11_.Position.y;
               }
               break;
            case 265:
               _loc3_ = GameFrame.battleModelManager.getManNoMeCampPlayerPriority(this.gameObject);
               _loc6_ = 0;
               while(_loc6_ < _loc3_.length)
               {
                  _loc11_ = _loc3_[_loc6_];
                  if(_loc11_)
                  {
                     _loc14_ = new Point(0,0);
                     _loc14_ = _loc11_.localToGlobal(_loc14_);
                     _loc13_ = new Rectangle(0,0,940,600);
                     if(GameFrame.battleModelManager.levelInfo && GameFrame.battleModelManager.levelInfo.isMultiplayer)
                     {
                        break;
                     }
                     if(_loc13_.containsPoint(_loc14_))
                     {
                        break;
                     }
                     _loc11_ = null;
                  }
                  _loc6_++;
               }
               if(_loc11_)
               {
                  param2.x = _loc11_.Position.x + param1.summonCoord.x;
                  param2.y = _loc11_.Position.y + param1.summonCoord.y;
                  if(param1.useTargetOffsetLimitScreen)
                  {
                     try
                     {
                        if(param2.x <= this.gameObject.screenRangeConfigVo.x + 100)
                        {
                           param2.x = this.gameObject.screenRangeConfigVo.x + 100;
                        }
                        else if(param2.x >= this.gameObject.screenRangeConfigVo.x + this.gameObject.screenRangeConfigVo.width - 100)
                        {
                           param2.x = this.gameObject.screenRangeConfigVo.x + this.gameObject.screenRangeConfigVo.width - 100;
                        }
                        if(param2.y <= this.gameObject.screenRangeConfigVo.y + 100)
                        {
                           param2.y = this.gameObject.screenRangeConfigVo.y + 100;
                        }
                        else if(param2.y >= this.gameObject.screenRangeConfigVo.y + this.gameObject.screenRangeConfigVo.height - 100)
                        {
                           param2.y = this.gameObject.screenRangeConfigVo.y + this.gameObject.screenRangeConfigVo.height - 100;
                        }
                     }
                     catch(error:Error)
                     {
                     }
                  }
               }
               break;
            case 10:
            case 11:
               if(GameFrame.battleModelManager.levelInfo)
               {
                  _loc7_ = 0;
                  while(_loc7_ < GameFrame.battleModelManager.levelInfo.users.length)
                  {
                     _loc4_ = GameFrame.battleModelManager.levelInfo.users[_loc7_];
                     if(_loc4_ && _loc4_.isDie == false && _loc4_.isNotJoinBattle == false)
                     {
                        _loc11_ = GameFrame.battleModelManager.getEntityByUserVo(_loc4_);
                        break;
                     }
                     _loc7_++;
                  }
               }
               if(!_loc11_)
               {
                  _loc11_ = UserModelManager.getIns().getPlayerHorses();
               }
               if(_loc11_)
               {
                  _loc9_ = _loc11_.Position.clone();
                  param2.x = _loc9_.x;
                  param2.y = _loc9_.y;
               }
               break;
            case 17:
               if(GameFrame.battleModelManager.levelInfo)
               {
                  _loc7_ = 0;
                  while(_loc7_ < GameFrame.battleModelManager.levelInfo.users.length)
                  {
                     _loc4_ = GameFrame.battleModelManager.levelInfo.users[_loc7_];
                     if(_loc4_ && _loc4_.isDie == false && _loc4_.isNotJoinBattle == false)
                     {
                        _loc11_ = GameFrame.battleModelManager.getEntityByUserVo(_loc4_);
                        break;
                     }
                     _loc7_++;
                  }
               }
               if(!_loc11_)
               {
                  _loc11_ = UserModelManager.getIns().getPlayerHorses();
               }
               if(_loc11_)
               {
                  _loc9_ = _loc11_.Position.clone();
                  param2.x = _loc9_.x;
                  param2.y = 0;
               }
               break;
            case 6:
               _loc11_ = GameFrame.battleModelManager.getManInFrontNearNoMeCamp(this.GetDirection().x,this.campId,this.GetPosition().x,this.hasNoHideEffect());
               if(_loc11_)
               {
                  param2.x = _loc11_.Position.x;
                  param2.y = _loc11_.Position.y;
               }
               break;
            case 61:
               _loc11_ = GameFrame.battleModelManager.getManInFrontNearNoMeCamp(this.GetDirection().x,this.campId,this.GetPosition().x,this.hasNoHideEffect());
               if(_loc11_)
               {
                  param2.x = _loc11_.Position.x;
                  if(param1.useTargetOffset)
                  {
                     param2.y = _loc11_.Position.y;
                     if(isNaN(param1.targetOffset.x))
                     {
                        param1.targetOffset.x = 0;
                     }
                     if(isNaN(param1.targetOffset.y))
                     {
                        param1.targetOffset.y = 0;
                     }
                     param2.x += param1.targetOffset.x;
                     param2.y += param1.targetOffset.y;
                  }
               }
               break;
            case 64:
               param2 = TargetPosition.getPos(param1.locatePostionType,param1,this.gameObject);
               break;
            case 62:
               _loc11_ = GameFrame.battleModelManager.getManInFrontNearNoMeCamp(this.GetDirection().x,this.campId,this.GetPosition().x,this.hasNoHideEffect());
               if(_loc11_)
               {
                  if(isNaN(param1.limitXDistanceChangeX) == false)
                  {
                     _loc12_ = Math.abs(this.GetPosition().x - _loc11_.Position.x);
                     if(_loc12_ < param1.limitXDistanceChangeX)
                     {
                        if(!param1.targetOffset)
                        {
                           param1.targetOffset = new Point();
                        }
                        param1.x = 0 + param1.targetOffset.x;
                        param2.x = _loc11_.Position.x;
                     }
                  }
                  else
                  {
                     param2.x = _loc11_.Position.x;
                  }
               }
               break;
            case 71:
               _loc11_ = GameFrame.battleModelManager.getManInFrontFarNoMeCamp(this.GetDirection().x,this.campId,this.GetPosition().x,this.hasNoHideEffect());
               if(_loc11_)
               {
                  param2.x = _loc11_.Position.x;
               }
               break;
            case 18:
               _loc10_ = param1.skillConfig.atkRange.clone();
               _loc10_.y = _loc10_.y + this.GetPosition().y;
               if(this.GetDirection().x == -1)
               {
                  _loc10_.x = this.GetPosition().x - _loc10_.right;
               }
               else
               {
                  _loc10_.x = _loc10_.left + this.GetPosition().x;
               }
               _loc11_ = GameFrame.battleModelManager.getManInRectNearNoMeCamp(_loc10_,this.campId,this.GetPosition().x,this.hasNoHideEffect());
               if(_loc11_)
               {
                  param2.x = _loc11_.Position.x;
                  param2.y = _loc11_.Position.y;
               }
               else
               {
                  param2.x += param1.skillConfig.atkRange.x * this.GetDirection().x;
               }
               break;
            case 19:
               param2.y = this.gameObject.screenRangeConfigVo.y;
               break;
            case 9:
               _loc3_ = GameFrame.battleModelManager.getManNoMeCamp(this.campId,hasNoHideEffect());
               _loc6_ = 0;
               if(_loc6_ < _loc3_.length)
               {
                  _loc11_ = _loc3_[_loc6_];
               }
               if(_loc11_)
               {
                  if(!(param1.isToTarget && param1.useLocateFixedPostion))
                  {
                     param2.x = _loc11_.Position.x;
                     param2.y = param1.y;
                  }
               }
               break;
            case 91:
               _loc3_ = GameFrame.battleModelManager.getManNoMeCamp(this.campId,hasNoHideEffect());
               _loc6_ = 0;
               if(_loc6_ < _loc3_.length)
               {
                  _loc11_ = _loc3_[_loc6_];
               }
               if(_loc11_)
               {
                  if(!(param1.isToTarget && param1.useLocateFixedPostion))
                  {
                     param2.x = _loc11_.Position.x;
                     param2.y = param1.y;
                  }
               }
               break;
            case 92:
               _loc3_ = GameFrame.battleModelManager.getManNoMeCampPlayerPriority(this.gameObject);
               if(_loc3_.length > 0 && _loc3_[0])
               {
                  _loc11_ = _loc3_[0];
               }
               param2.y = 0;
               param2.y = param1.y;
               if(_loc11_)
               {
                  param2.x = _loc11_.Position.x;
               }
               break;
            case 21:
               _loc11_ = param1.lastHurtGameObject;
               if(_loc11_)
               {
                  _loc9_ = _loc11_.Position.clone();
                  param2.x = _loc9_.x;
                  param2.y = _loc9_.y;
               }
               break;
            case 22:
               _loc11_ = param1.lastHurtGameObject;
               if(_loc11_)
               {
                  _loc9_ = _loc11_.Position.clone();
                  param2.x = _loc9_.x;
               }
               param2.y = param1.y;
               break;
            case 25:
               _loc8_ = param1.summonCoord.x + this.gameObject.screenRangeConfigVo.x;
               _loc5_ = param1.summonCoord.y + this.gameObject.screenRangeConfigVo.y;
               _loc8_ += GameFrame.battleModelManager.getRandom("a") * param1.summonCoord.width;
               _loc5_ += GameFrame.battleModelManager.getRandom("a") * param1.summonCoord.height;
               param2.x = _loc8_;
               param2.y = _loc5_;
               break;
            case 24:
               param2.y = param1.y;
               break;
            case 8:
               if(param1.type == 2)
               {
                  param1.summonCoordType = 8;
                  param1.CalSummonPos();
                  param2.x = this.gameObject.screenRangeConfigVo.x;
                  param2.y = this.gameObject.screenRangeConfigVo.y;
                  param2.x += param1.summonCoord.x;
                  param2.y += param1.summonCoord.y;
               }
               break;
            case 112:
               _loc11_ = BattleModelManager.getIns().getManMeCampByMinHp(this.campId);
               if(_loc11_)
               {
                  param2.x = _loc11_.Position.x;
                  param2.y = _loc11_.Position.y;
               }
               else
               {
                  param2.x = this.GetPosition().x;
                  param2.y = this.GetPosition().y;
               }
         }
      }
      
      public function SetBodyVelocity(param1:Number, param2:Number) : void
      {
         if(this.body.allowMovement == false)
         {
            param1 = param2 = 0;
         }
         this._body.Velocity = new Vector2D(param1,param2);
         if(param2 > 0)
         {
         }
      }
      
      protected function ReleaseMyBuff(param1:SkillConfigVO) : void
      {
         var _loc3_:int = 0;
         var _loc2_:Array = param1.getMybuff();
         param1.name;
         if(_loc2_)
         {
            _loc3_ = 0;
            while(_loc3_ < _loc2_.length)
            {
               BuffManager.getIns().createBuffs(_loc2_[_loc3_],this,null);
               _loc3_++;
            }
         }
      }
      
      override public function ReleaseBuffToSelf(param1:SkillParam) : void
      {
         var _loc4_:int = 0;
         var _loc3_:BuffConfigVO = null;
         super.ReleaseBuffToSelf(param1);
         var _loc2_:Array = param1.attackedBuffTo1Ids;
         if(_loc2_)
         {
            _loc4_ = 0;
            for(; _loc4_ < _loc2_.length; _loc4_++)
            {
               _loc3_ = BuffManager.getIns().getBuffConfigById(_loc2_[_loc4_]);
               if(_loc3_.summonCanAdd == false)
               {
                  if(CharEntity(this) && CharEntity(this).summonSkill)
                  {
                     continue;
                  }
               }
               BuffManager.getIns().createBuffs(_loc2_[_loc4_],this,this,param1.attPos);
            }
         }
      }
      
      protected function ReleaseOtherBuff(param1:SkillParam, param2:IBuff) : void
      {
         var _loc10_:int = 0;
         var _loc5_:Array = null;
         var _loc7_:int = 0;
         _loc7_ = 0;
         var _loc9_:int = 0;
         var _loc8_:BuffConfigVO = null;
         if(param2.userVo.campId == this.userVo.campId)
         {
            return;
         }
         var _loc6_:SkillConfigVO = param1.skillConfig;
         var _loc4_:Array = getOtherBuff(_loc6_);
         if(!_loc4_)
         {
            _loc4_ = [];
         }
         var _loc3_:Array = param1.buffTo2Ids;
         if(_loc3_)
         {
            _loc10_ = _loc6_.getRealLevel();
            if(_loc10_ >= CommonConfig.maxSkillLevel)
            {
               _loc10_ = CommonConfig.maxSkillLevel;
            }
            _loc5_ = param1.buffTo2LevInterval;
            if(_loc5_)
            {
               _loc7_ = 0;
               while(_loc7_ < _loc3_.length)
               {
                  _loc4_.push(_loc3_[_loc7_] * 100 + int((_loc10_ - 1) / _loc5_[_loc7_]) + 1);
                  _loc7_++;
               }
            }
            else
            {
               _loc7_ = 0;
               while(_loc7_ < _loc3_.length)
               {
                  _loc4_.push(_loc3_[_loc7_]);
                  _loc7_++;
               }
            }
         }
         if(_loc4_)
         {
            _loc9_ = 0;
            for(; _loc9_ < _loc4_.length; _loc9_++)
            {
               _loc8_ = BuffManager.getIns().getBuffConfigById(_loc4_[_loc9_]);
               if(_loc8_.summonCanAdd == false)
               {
                  if(CharEntity(param2) && CharEntity(param2).summonSkill && CharEntity(param2).manConfig.summonCanAdd == false)
                  {
                     continue;
                  }
               }
               BuffManager.getIns().createBuffs(_loc4_[_loc9_],this,param2,param1.attPos);
               if(_loc4_[_loc9_] == 74000401 && this is WJ)
               {
                  WJ(this).checkDU_74Full(param2 as EntityBase);
               }
            }
         }
      }
      
      protected function ReleaseOther1Buff(param1:SkillParam, param2:IBuff) : void
      {
         var _loc3_:Array = null;
         var _loc4_:Array = null;
         var _loc10_:int = 0;
         var _loc7_:int = 0;
         var _loc9_:int = 0;
         var _loc8_:BuffConfigVO = null;
         if(param2.userVo.campId != this.userVo.campId)
         {
            return;
         }
         var _loc6_:SkillConfigVO = param1.skillConfig;
         var _loc5_:Array = param1.buffTo1Ids;
         if(_loc5_)
         {
            if(!_loc3_)
            {
               _loc3_ = [];
            }
            _loc3_ = _loc3_.concat(_loc5_);
            _loc4_ = param1.buffTo1LevInterval;
            _loc10_ = _loc6_.getRealLevel();
            if(_loc10_ >= CommonConfig.maxSkillLevel)
            {
               _loc10_ = CommonConfig.maxSkillLevel;
            }
            if(_loc4_)
            {
               _loc7_ = 0;
               while(_loc7_ < _loc3_.length)
               {
                  _loc3_[_loc7_] = _loc3_[_loc7_] * 100 + int((_loc10_ - 1) / _loc4_[_loc7_]) + 1;
                  _loc7_++;
               }
            }
         }
         if(_loc3_)
         {
            _loc9_ = 0;
            for(; _loc9_ < _loc3_.length; _loc9_++)
            {
               _loc8_ = BuffManager.getIns().getBuffConfigById(_loc3_[_loc9_]);
               if(_loc8_.summonCanAdd == false)
               {
                  if(CharEntity(param2) && CharEntity(param2).summonSkill)
                  {
                     continue;
                  }
               }
               BuffManager.getIns().createBuffs(_loc3_[_loc9_],this,param2);
            }
         }
      }
      
      protected function getOtherBuff(param1:SkillConfigVO) : Array
      {
         return param1.getOtherBuff();
      }
      
      override public function ReleaseBuff(param1:SkillParam, param2:EntityBase) : void
      {
         var _loc7_:int = 0;
         var _loc4_:CheatVO = null;
         var _loc3_:Array = null;
         var _loc6_:int = 0;
         var _loc5_:BuffConfigVO = null;
         super.ReleaseBuff(param1,param2);
         if(param2.userVo.campId != this.userVo.campId)
         {
         }
         ReleaseOtherBuff(param1,param2);
         ReleaseOther1Buff(param1,param2);
         if(param1.takeSecretSkills && param1.takeSecretSkills.length > 0)
         {
            _loc7_ = 0;
            while(_loc7_ < param1.takeSecretSkills.length)
            {
               _loc4_ = param1.takeSecretSkills[_loc7_];
               if(_loc4_.onAttackedBuffs && _loc4_.onAttackedBuffs.length > 0)
               {
                  _loc3_ = _loc4_.onAttackedBuffs.concat();
                  if(_loc3_)
                  {
                     _loc6_ = 0;
                     for(; _loc6_ < _loc3_.length; _loc6_++)
                     {
                        _loc5_ = BuffManager.getIns().getBuffConfigById(_loc3_[_loc6_]);
                        if(_loc5_.summonCanAdd == false)
                        {
                           if(CharEntity(param2) && CharEntity(param2).summonSkill && CharEntity(param2).manConfig.summonCanAdd == false)
                           {
                              continue;
                           }
                        }
                        BuffManager.getIns().createBuffs(_loc3_[_loc6_],this,param2,param1.attPos);
                     }
                  }
               }
               _loc7_++;
            }
         }
      }
      
      public function addSkillEntity(param1:SkillParam, param2:Vector2D, param3:Vector2D, param4:Vector.<String>, param5:Number) : void
      {
         var _loc11_:ResourceVO = null;
         var _loc8_:String = null;
         _loc11_ = null;
         _loc8_ = null;
         if(!param1.shootAssetLink && param1.type != 5 && param1.type != 9 && param1.type != 6 && param1.type != 8 && param1.type != 11 && param1.type != 14)
         {
            return;
         }
         var _loc12_:ManResourceVO = this._manRes;
         if(param1.skillConfig && param1.skillConfig.owner == "wing")
         {
            _loc11_ = ResourceManager.getIns().getResourceByID(param1.skillConfig.resourceId);
            if(_loc11_.battle != null)
            {
               _loc8_ = _loc11_.getManBattleURL();
               _loc12_ = ManResourceManager.getIns().getResourceByURL(_loc8_);
            }
         }
         else if(param1.skillConfig && param1.skillConfig.owner == "weaponSpirit")
         {
            _loc11_ = ResourceManager.getIns().getResourceByID(param1.skillConfig.resourceId);
            if(_loc11_.battle != null)
            {
               _loc8_ = _loc11_.getManBattleURL();
               _loc12_ = ManResourceManager.getIns().getResourceByURL(_loc8_);
            }
         }
         else if(param1.skillConfig && param1.skillConfig.owner == "magicWeapon_tg")
         {
         }
         param1.playerDirectionX = this.gameObject.DirectionX;
         var _loc6_:SkillEntity = new SkillEntity(this,param1.shootAssetLink,param1,_loc12_,param2,param3,param4,this.gameObject.campId);
         param1.id = EID.getId();
         var _loc9_:int = CollisionGroup.SKILL_MONSTER;
         var _loc7_:int = 2;
         var _loc10_:int = this.campId;
         if(param1.campId > 0)
         {
            _loc10_ = param1.campId;
         }
         if(param1.type == 7 || param1.type == 14)
         {
            if(_loc10_ == 2)
            {
               _loc9_ = CollisionGroup.SKILL_ROLE;
               _loc7_ = 128;
               if(this.userVo.isQc || this.userVo.isPk || this.userVo.isPvP)
               {
                  _loc7_ = 1048576;
               }
            }
            else if(_loc10_ == 3)
            {
               _loc9_ = CollisionGroup.SKILL_3;
               _loc7_ = 4194304;
            }
            else if(_loc10_ == 4)
            {
               _loc9_ = CollisionGroup.SKILL_4;
               _loc7_ = 4;
            }
            _loc6_.collionGroup = _loc9_;
            _loc6_.collionMask = _loc7_;
         }
         else
         {
            if(_loc10_ == 1)
            {
               _loc9_ = CollisionGroup.SKILL_ROLE;
            }
            else if(_loc10_ == 2)
            {
               _loc9_ = CollisionGroup.SKILL_MONSTER;
            }
            else if(_loc10_ == 3)
            {
               _loc9_ = CollisionGroup.SKILL_3;
            }
            else if(_loc10_ == 4)
            {
               _loc9_ = CollisionGroup.SKILL_4;
            }
            if(param1.shield)
            {
               if(_loc10_ == 1)
               {
                  _loc9_ = 33554432;
               }
               else if(_loc10_ == 2)
               {
                  _loc9_ = 67108864;
               }
               else if(_loc10_ == 3)
               {
                  _loc9_ = 134217728;
               }
               else if(_loc10_ == 4)
               {
                  _loc9_ = 16;
               }
            }
            _loc7_ = getSKillMask(param1);
            _loc6_.collionGroup = _loc9_;
            _loc6_.collionMask = _loc7_;
            _loc6_.controlScript = getSkillControl(param1.control);
            _loc6_.damageScript = getDamageControl(param1);
         }
         _loc6_.timeScale = this.gameObject.timeScale;
         _loc6_.start(param5,currentStateID);
         if(_loc6_.deleted == false)
         {
            GameFrame.juggler.add(_loc6_);
            if(_loc6_.isInStart1)
            {
               GameFrame.juggler.remove(_loc6_);
            }
         }
         this.onAddSkillEntity(_loc6_);
      }
      
      protected function onAddSkillEntity(param1:SkillEntity) : void
      {
      }
      
      protected function getSKillMask(param1:SkillParam) : int
      {
         var _loc3_:int = this.campId;
         var _loc2_:int = _loc3_ == 1 ? 1048576 : 2;
         if(param1.campId > 0)
         {
            _loc3_ = param1.campId;
         }
         if(_loc3_ == 1)
         {
            _loc2_ = 0x100000 | 0x01000000 | 4;
         }
         else if(_loc3_ == 2)
         {
            _loc2_ = 2 | 0x01000000 | 4;
         }
         else if(_loc3_ == 3)
         {
            _loc2_ = 2 | 0x100000 | 4;
         }
         else if(_loc3_ == 4)
         {
            _loc2_ = 2 | 0x100000 | 0x01000000;
         }
         if(param1.bullet)
         {
            _loc2_ = _loc2_ | 0x0100 | 0x0200 | 0x0400;
            if(_loc3_ == 1)
            {
               _loc2_ = _loc2_ | 0x04000000 | 0x08000000 | 0x4000;
            }
            else if(_loc3_ == 2)
            {
               _loc2_ = _loc2_ | 0x02000000 | 0x08000000;
            }
            else if(_loc3_ == 3)
            {
               _loc2_ = _loc2_ | 0x02000000 | 0x04000000;
            }
         }
         if(param1.bullet3)
         {
            _loc2_ = _loc2_ | 0x0100 | 0x0200;
            if(_loc3_ == 1)
            {
               _loc2_ = _loc2_ | 0x04000000 | 0x08000000;
            }
            else if(_loc3_ == 2)
            {
               _loc2_ = _loc2_ | 0x02000000 | 0x08000000;
            }
            else if(_loc3_ == 3)
            {
               _loc2_ = _loc2_ | 0x02000000 | 0x04000000;
            }
         }
         if(param1.bullet4)
         {
            _loc2_ |= 256;
            if(_loc3_ == 1)
            {
               _loc2_ = _loc2_ | 0x04000000 | 0x08000000;
            }
            else if(_loc3_ == 2)
            {
               _loc2_ = _loc2_ | 0x02000000 | 0x08000000;
            }
            else if(_loc3_ == 3)
            {
               _loc2_ = _loc2_ | 0x02000000 | 0x04000000;
            }
         }
         else if(param1.bullet5)
         {
            _loc2_ |= 1024;
            if(_loc3_ == 1)
            {
               _loc2_ = _loc2_ | 0x04000000 | 0x08000000;
            }
            else if(_loc3_ == 2)
            {
               _loc2_ = _loc2_ | 0x02000000 | 0x08000000;
            }
            else if(_loc3_ == 3)
            {
               _loc2_ = _loc2_ | 0x02000000 | 0x04000000;
            }
         }
         if(param1.bullet2 && param1.skillConfig.id == 1103020 && param1.sensor == false)
         {
            _loc2_ = 0x0100 | 0x0200 | 0x0400 | 0x4000;
         }
         if(param1.bullet2 && param1.skillConfig.id == 1105040 && param1.sensor == false)
         {
            _loc2_ = 0x0100 | 0x0200 | 0x0400 | 0x4000;
         }
         if(param1.shield)
         {
            if(_loc3_ == 1)
            {
               _loc2_ |= CollisionGroup.SKILL_MONSTER | CollisionGroup.SKILL_3 | CollisionGroup.SKILL_4;
            }
            else if(_loc3_ == 2)
            {
               _loc2_ |= CollisionGroup.SKILL_ROLE | CollisionGroup.SKILL_3 | CollisionGroup.SKILL_4;
            }
            else if(_loc3_ == 3)
            {
               _loc2_ |= CollisionGroup.SKILL_ROLE | CollisionGroup.SKILL_MONSTER | CollisionGroup.SKILL_4;
            }
            else if(_loc3_ == 4)
            {
               _loc2_ |= CollisionGroup.SKILL_ROLE | CollisionGroup.SKILL_MONSTER | CollisionGroup.SKILL_3;
            }
         }
         return _loc2_;
      }
      
      protected function getDamageControl(param1:SkillParam) : Class
      {
         if(param1.type == 10 || param1.type == 8 || param1.type == 5)
         {
            return null;
         }
         return DamageControl;
      }
      
      protected function getSkillControl(param1:String) : Class
      {
         var _loc3_:String = null;
         var _loc2_:* = null;
         if(param1)
         {
            _loc3_ = "com.wdcgame.engine.entitys.controls.";
            try
            {
            }
            catch(error:Error)
            {
            }
            SkillSeekControl;
            return getDefinitionByName(_loc3_ + param1) as Class;
         }
         return getDefaultSkillControl();
      }
      
      protected function getDefaultSkillControl() : Class
      {
         return SkillControl;
      }
      
      public function GetFlySpeed() : Number
      {
         return this._flySpeed + this._flySpeed * this.userVo.getBuffProperty("speed");
      }
      
      override public function GetWalkSpeed() : Number
      {
         return MaxSpeed;
      }
      
      override public function GetRunSpeed() : Number
      {
         return _runSpeed;
      }
      
      override public function GetCurrentActionState() : String
      {
         return CurrentState;
      }
      
      override public function GetManInAttackRangeView(param1:String) : Vector.<IAIUnit>
      {
         var _loc9_:int = 0;
         var _loc6_:IViewControl = null;
         var _loc11_:int = 0;
         var _loc5_:IComponent = null;
         var _loc4_:CharEntity = null;
         var _loc8_:Boolean = false;
         var _loc10_:int = 0;
         var _loc7_:SkillConfigVO = this.getSkillConfigVo(param1);
         var _loc2_:Vector.<IAIUnit> = new Vector.<IAIUnit>();
         var _loc3_:Vector.<IComponent> = this.gameObject.getComponents(IAttackControl);
         _loc9_ = 0;
         while(_loc9_ < _loc3_.length)
         {
            _loc6_ = _loc3_[_loc9_] as IViewControl;
            if(_loc6_ && IAttackControl(_loc6_).GetAcName() == param1)
            {
               _loc6_.Check();
               _loc11_ = 0;
               while(_loc11_ < _loc6_.views.length)
               {
                  _loc5_ = _loc6_.views[_loc11_].getComponent(CharEntity);
                  if(_loc5_)
                  {
                     _loc4_ = _loc5_ as CharEntity;
                     _loc8_ = true;
                     if(_loc7_)
                     {
                        if(_loc7_.containSummoned == false)
                        {
                           if(_loc4_ && _loc4_.summonSkill)
                           {
                              _loc8_ = false;
                           }
                        }
                     }
                     if(_loc4_ && _loc4_.manConfig && _loc4_.manConfig.isHatredZero)
                     {
                        _loc8_ = false;
                     }
                     if(_loc8_)
                     {
                        _loc2_.push(_loc5_);
                     }
                  }
                  _loc11_++;
               }
            }
            _loc9_++;
         }
         if(_loc2_.length > 0)
         {
            _loc10_ = 0;
            while(_loc10_ < _loc2_.length)
            {
               if(!(_loc2_[_loc10_].gameObject && (_loc2_[_loc10_].gameObject.deleted || _loc2_[_loc10_].gameObject.isDie)))
               {
                  GameFrame.battleModelManager.addHatredEntity(this.gameObject,_loc2_[_loc10_].gameObject,1);
               }
               _loc10_++;
            }
         }
         return _loc2_;
      }
      
      override public function GetEnemyManOnView() : Boolean
      {
         var _loc2_:CharEntity = null;
         var _loc4_:int = 0;
         var _loc1_:Vector.<IAIUnit> = new Vector.<IAIUnit>();
         var _loc3_:IViewControl = this.gameObject.getComponent(IPatrolViewControl) as IViewControl;
         if(_loc3_)
         {
            _loc3_.Check();
            _loc4_ = 0;
            while(_loc4_ < _loc3_.views.length)
            {
               _loc2_ = _loc3_.views[_loc4_].getComponent(CharEntity) as CharEntity;
               if(_loc2_)
               {
                  _loc1_.push(_loc2_);
                  if(_loc2_.isHatred)
                  {
                     GameFrame.battleModelManager.addHatredEntity(this.gameObject,_loc3_.views[_loc4_],-1);
                  }
                  else
                  {
                     GameFrame.battleModelManager.addHatredEntity(this.gameObject,_loc3_.views[_loc4_],1);
                  }
               }
               _loc4_++;
            }
            GameFrame.battleModelManager.reHatredEntity(this.gameObject,_loc3_.views);
         }
         return _loc1_.length > 0;
      }
      
      public function ImmeGetEnemyManOnView() : Boolean
      {
         var _loc1_:Vector.<IAIUnit> = new Vector.<IAIUnit>();
         var _loc2_:IViewControl = this.gameObject.getComponent(IPatrolViewControl) as IViewControl;
         if(_loc2_)
         {
            _loc2_.Refresh();
            this.GetEnemyManOnView();
         }
         return _loc1_.length > 0;
      }
      
      override public function get isHide() : Boolean
      {
         if(buff_hide)
         {
            return true;
         }
         if(this._buff_hides.length > 0)
         {
            return true;
         }
         return false;
      }
      
      override public function GetManInRange(param1:Rectangle, param2:IAIUnit) : Boolean
      {
         var _loc4_:Boolean = false;
         if(param2 && param2.hasNoHideEffect)
         {
            _loc4_ = param2.hasNoHideEffect();
         }
         var _loc3_:Boolean = GameFrame.battleModelManager.checkInRanceByRectangle(this.gameObject.Position,this.gameObject.rect,this.gameObject.Direction,param1);
         if(_loc3_)
         {
            if(this.isHide && !_loc4_)
            {
               _loc3_ = false;
            }
         }
         return _loc3_;
      }
      
      override public function hasNoHideEffect() : Boolean
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < this._buffs.length)
         {
            if(_buffs[_loc1_].type == 120)
            {
               return true;
            }
            _loc1_++;
         }
         return false;
      }
      
      override public function GetManOnView() : Boolean
      {
         return super.GetManOnView();
      }
      
      override public function getHatredEntity() : IAIUnit
      {
         var _loc1_:CharEntity = null;
         var _loc2_:GameObject = null;
         if(this.userVo && (this.userVo.isUnionBoss || this.userVo.isWorldBoss))
         {
            try
            {
               _loc2_ = GameFrame.battleModelManager.getEntityByUserVo(GameFrame.battleModelManager.levelInfo.users[0]);
               if(_loc2_)
               {
                  _loc1_ = _loc2_.getComponent(CharEntity) as CharEntity;
               }
               if(_loc1_)
               {
                  return _loc1_;
               }
            }
            catch(error:Error)
            {
            }
         }
         var _loc3_:IViewControl = this.gameObject.getComponent(IPatrolViewControl) as IViewControl;
         if(_loc3_)
         {
            if(_loc3_.views.length < 1)
            {
            }
            GetEnemyManOnView();
         }
         if(this.userVo.charId == 170831201)
         {
            _loc2_;
         }
         _loc2_ = GameFrame.battleModelManager.getHatredEntity(this.gameObject);
         if(_loc2_)
         {
            _loc1_ = _loc2_.getComponent(CharEntity) as CharEntity;
         }
         if(_loc1_ == null)
         {
            if(_loc1_)
            {
            }
         }
         return _loc1_;
      }
      
      override public function getAtkPointV() : Vector2D
      {
         return Vector2D.zero;
      }
      
      override public function getHitPointV() : Vector2D
      {
         return Vector2D.zero;
      }
      
      override public function GetIsInAttackIng() : Boolean
      {
         return isInAttacking;
      }
      
      override public function GetNoWaiting() : Boolean
      {
         return false;
      }
      
      override public function GetIsInBlockIng() : Object
      {
         var _loc2_:Object = null;
         var _loc5_:Object = null;
         var _loc3_:Array = null;
         var _loc9_:int = 0;
         var _loc4_:Array = null;
         var _loc1_:String = null;
         var _loc7_:Boolean = false;
         var _loc6_:int = 0;
         var _loc8_:int = 0;
         if(this.manConfig.blockState)
         {
            if(this.manConfig.blockState is String)
            {
               this.manConfig.blockState = JSON.parse(this.manConfig.blockState as String);
            }
            _loc5_ = this.manConfig.blockState.block;
            if(_loc5_.hasOwnProperty(CurrentState))
            {
               if(_loc5_[CurrentState] is Array)
               {
                  _loc3_ = _loc5_[CurrentState];
               }
               else
               {
                  _loc3_ = [_loc5_[CurrentState]];
               }
               _loc9_ = 0;
               while(_loc9_ < _loc3_.length)
               {
                  _loc4_ = String(_loc3_[_loc9_]).split("_");
                  _loc1_ = _loc4_[2];
                  if(_loc1_ != null)
                  {
                     _loc1_ = StringUtil.replace(_loc1_,"-","_");
                  }
                  _loc2_ = {
                     "scaleX":_loc4_[0],
                     "atkMove":_loc5_.atkMove,
                     "stiff":_loc5_.stiff,
                     "nextAction":_loc1_,
                     "atkAddBuff":_loc5_.atkAddBuff,
                     "subDamage":1 - _loc5_.blockSubDamage,
                     "hurtPlayerCompleteToNextAction":_loc5_.hurtPlayerCompleteToNextAction
                  };
                  if(_loc5_.hasOwnProperty("noBlockMids"))
                  {
                     _loc2_.noBlockMids = _loc5_.noBlockMids;
                  }
                  if(_loc5_.hasOwnProperty("noBlockPet"))
                  {
                     _loc2_.noBlockPet = _loc5_.noBlockPet;
                  }
                  if(_loc5_.hasOwnProperty("noBlockFairy"))
                  {
                     _loc2_.noBlockFairy = _loc5_.noBlockFairy;
                  }
                  if(_loc5_.hasOwnProperty("noBlockPetelf"))
                  {
                     _loc2_.noBlockPetelf = _loc5_.noBlockPetelf;
                  }
                  if(!_loc4_[3])
                  {
                  }
                  _loc4_ = String(_loc4_[1]).split(";");
                  if(_loc4_.length > 1)
                  {
                     _loc6_ = this._animator.currentFrame;
                     _loc8_ = 0;
                     while(_loc8_ < _loc4_.length)
                     {
                        if(_loc6_ >= _loc4_[_loc8_] && _loc6_ < _loc4_[_loc8_ + 1])
                        {
                           _loc7_ = true;
                           break;
                        }
                        _loc8_ += 2;
                     }
                     if(!_loc7_)
                     {
                        _loc2_ = null;
                     }
                  }
                  if(_loc7_)
                  {
                     break;
                  }
                  _loc9_++;
               }
            }
         }
         return _loc2_;
      }
      
      override public function OnSensorEnter(param1:Collision2D) : void
      {
         super.OnSensorEnter(param1);
      }
      
      override public function onHurtBackToBirth(param1:Number, param2:Vector2D) : void
      {
         if(_hurtBackToBirthTimer)
         {
            GameFrame.juggler.remove(_hurtBackToBirthTimer);
            _hurtBackToBirthTimer = null;
         }
         _hurtBackToBirthTimer = new DelayedCall(onHurtBackToBirthComplete,param1,[param2]);
         GameFrame.juggler.add(_hurtBackToBirthTimer);
      }
      
      private function onHurtBackToBirthComplete(param1:Vector2D) : void
      {
         this.gameObject.setPosition(param1);
         if(this.userVo && this.userVo.type == "role")
         {
            GameFrame.battleModelManager.SetP2Position(this.gameObject);
         }
      }
      
      override public function Stiff(param1:Number, param2:SkillParam) : void
      {
         if(CurrentState == "aoyiSkill")
         {
         }
         if(userVo.configVo.superArmor || isDie)
         {
            return;
         }
         CanAI = false;
         _isInStiff = true;
         PauseCurrentAI();
         if(isInHurtDelay == false)
         {
            ToPlayHurt();
         }
         if(_stiffTimer)
         {
            GameFrame.juggler.remove(_stiffTimer);
            _stiffTimer = null;
         }
         _stiffTimer = new DelayedCall(onStiffComplete,param1);
         if(param2)
         {
            _stiffPriority = param2.skillConfig.stiffPriority;
         }
         GameFrame.juggler.add(_stiffTimer);
         onStiff();
      }
      
      override public function StiffBlock(param1:Number, param2:String) : void
      {
         if(userVo.configVo.superArmor || isDie)
         {
            return;
         }
         CanAI = false;
         _isInStiff = true;
         PauseCurrentAI();
         if(isInHurtDelay == false)
         {
            ToPlayBlock();
         }
         if(_stiffTimer)
         {
            GameFrame.juggler.remove(_stiffTimer);
            _stiffTimer = null;
         }
         _stiffTimer = new DelayedCall(onStiffComplete2,param1,[param2]);
         GameFrame.juggler.add(_stiffTimer);
         onStiff();
      }
      
      protected function onStiff() : void
      {
      }
      
      override public function HurtDelay(param1:Number, param2:Boolean) : void
      {
         super.HurtDelay(param1,param2);
         if(userVo.configVo.superArmor || isDie)
         {
            return;
         }
         CanAI = false;
         _isInStiff = true;
         SetHurtDelay(true);
         if(param2)
         {
            ToPlayHurt();
         }
         PauseCurrentAI();
         if(_hurtDelayTimer)
         {
            GameFrame.juggler.remove(_hurtDelayTimer);
            _hurtDelayTimer = null;
         }
         _hurtDelayTimer = new DelayedCall(onHurtDelayTimerComplete,param1);
         GameFrame.juggler.add(_hurtDelayTimer);
      }
      
      private function onHurtDelayTimerComplete() : void
      {
         _isInStiff = false;
         SetHurtDelay(false);
         CanAI = true;
         StartCurrentAI();
      }
      
      public function SetHurtDelay(param1:Boolean) : void
      {
         _isInHurtDelay = param1;
      }
      
      override public function TargetMove(param1:SkillParam, param2:int, param3:int) : void
      {
         var _loc5_:Number = NaN;
         var _loc6_:int = 0;
         var _loc4_:Vector2D = null;
         if(userVo.configVo.superArmor)
         {
            return;
         }
         super.TargetMove(param1,param2,param3);
         if(param1.targetMove)
         {
            _loc5_ = param1.stiff;
            if(param1.pvpStiff > 0)
            {
               if(this.userVo.isPvP || this.userVo.isPvP2)
               {
                  _loc5_ = param1.pvpStiff;
               }
            }
            if(_loc5_ <= 0)
            {
               _loc5_ = 1;
            }
            if(isNaN(param1.targetMoveTime) == false && param1.targetMoveTime > 0)
            {
               _loc5_ = param1.targetMoveTime;
            }
            _loc6_ = getMoveDir(param1);
            _loc4_ = new Vector2D(param2 == -1 ? param1.targetMove.x * _loc6_ : param2,param3 == -1 ? -param1.targetMove.y : param3);
            SetBodyVelocity(0,_loc4_.y);
            if(!param1.targetMoveNoClearY)
            {
               _loc4_.y = 0;
            }
            if(param1.targetMoveUseSpeed)
            {
               _walkHurtVelo = _loc4_;
            }
            else
            {
               _hurtVelo = _loc4_;
            }
            if(_targetMoveTimer)
            {
               GameFrame.juggler.remove(_targetMoveTimer);
               _targetMoveTimer = null;
            }
            _targetMoveTimer = new DelayedCall(onMoveComplete,_loc5_,[_loc4_]);
            GameFrame.juggler.add(_targetMoveTimer);
         }
      }
      
      override public function AtkMove(param1:Number, param2:int, param3:int) : void
      {
         if(userVo.configVo.superArmor)
         {
            return;
         }
         super.AtkMove(param1,param2,param3);
         if(param1 <= 0)
         {
            param1 = 1;
         }
         var _loc4_:Vector2D = new Vector2D(param2,param3);
         SetBodyVelocity(0,_loc4_.y);
         _loc4_.y = 0;
         _hurtVelo = _loc4_;
         if(_targetMoveTimer)
         {
            GameFrame.juggler.remove(_targetMoveTimer);
            _targetMoveTimer = null;
         }
         _targetMoveTimer = new DelayedCall(onMoveComplete,param1,[_loc4_]);
         GameFrame.juggler.add(_targetMoveTimer);
      }
      
      private function targetMove(param1:Number, param2:Number) : void
      {
         var _loc3_:Vector2D = new Vector2D(-param1 * this.gameObject.DirectionX,param2);
         SetBodyVelocity(_loc3_.x,_loc3_.y);
      }
      
      private function onMoveComplete(param1:Vector2D) : void
      {
         if(isDie == false)
         {
            _hurtVelo.setXY(0,0);
         }
         if(_walkHurtVelo)
         {
            _walkHurtVelo.setXY(0,0);
         }
      }
      
      private function getMoveDir(param1:SkillParam) : int
      {
         var _loc2_:int = 1;
         if(param1.attackedMoveDir == 1 || param1.attackedMoveDir == 11)
         {
            _loc2_ = param1.attDir;
         }
         else if(param1.attackedMoveDir == -1)
         {
            _loc2_ = -param1.attDir;
         }
         else if(param1.attackedMoveDir == 2)
         {
            if(this.GetPosition().x > param1.attPos.x)
            {
               _loc2_ = 1;
            }
            else
            {
               _loc2_ = -1;
            }
         }
         else if(param1.attackedMoveDir == 3)
         {
            if(this.GetPosition().x > param1.attPos.x)
            {
               _loc2_ = -1;
            }
            else
            {
               _loc2_ = 1;
            }
         }
         else if(param1.attackedMoveDir == 12)
         {
            if(this.GetPosition().x > param1.attSkillPos.x)
            {
               _loc2_ = 1;
            }
            else
            {
               _loc2_ = -1;
            }
         }
         else if(param1.attackedMoveDir == 13)
         {
            if(this.GetPosition().x > param1.attSkillPos.x)
            {
               _loc2_ = -1;
            }
            else
            {
               _loc2_ = 1;
            }
         }
         return _loc2_;
      }
      
      override public function ClearCurrentAI() : void
      {
         super.ClearCurrentAI();
         var _loc1_:AIControl = this.gameObject.getComponent(AIControl) as AIControl;
         if(_loc1_)
         {
            _loc1_.ClearCurrentAI();
         }
      }
      
      override public function StartCurrentAI() : void
      {
         super.StartCurrentAI();
         var _loc1_:AIControl = this.gameObject.getComponent(AIControl) as AIControl;
         if(_loc1_)
         {
            _loc1_.StartCurrentAI();
         }
      }
      
      override public function PauseCurrentAI() : void
      {
         super.PauseCurrentAI();
         var _loc1_:AIControl = this.gameObject.getComponent(AIControl) as AIControl;
         if(_loc1_)
         {
            _loc1_.PauseCurrentAI();
         }
      }
      
      public function OnStiffComplete() : void
      {
         this.onStiffComplete();
      }
      
      protected function onStiffComplete() : void
      {
         _isInStiff = false;
         GameFrame.juggler.remove(_stiffTimer);
         _stiffTimer = null;
         if(isDie)
         {
            return;
         }
         ToPlayIdle();
         CanAI = true;
         StartCurrentAI();
      }
      
      protected function onStiffComplete2(param1:String) : void
      {
         _isInStiff = false;
         GameFrame.juggler.remove(_stiffTimer);
         _stiffTimer = null;
         if(isDie)
         {
            return;
         }
         ToPlayIdle();
         if(param1)
         {
            ClearCurrentAI();
            ToAttack(param1);
            _nextCurrent = param1;
         }
         else
         {
            CanAI = true;
            StartCurrentAI();
         }
      }
      
      public function clearStiffTimer() : void
      {
         if(_stiffTimer)
         {
            GameFrame.juggler.remove(_stiffTimer);
            _stiffTimer = null;
         }
         _isInStiff = false;
      }
      
      override public function ToPlayHurt() : void
      {
         setCurrentState("hurtStand");
      }
      
      override public function ToPlayBlock() : void
      {
         setCurrentState("blockStand");
      }
      
      override public function GetHurting() : Boolean
      {
         return CurrentState == "hurtStand" || CurrentState == "blockStand";
      }
      
      override public function CalHurtDamage(param1:Number) : void
      {
         var _loc7_:int = 0;
         var _loc14_:BuffVO = null;
         var _loc11_:CharEntity = null;
         var _loc12_:CharEntity = null;
         var _loc9_:Number = NaN;
         var _loc6_:int = 0;
         var _loc10_:ExpConfigVO = null;
         var _loc3_:ExpConfigVO = null;
         var _loc5_:Number = NaN;
         var _loc4_:Number = NaN;
         var _loc8_:Number = NaN;
         var _loc13_:Number = NaN;
         var _loc2_:int = 0;
         if(this.buff_hurt_damage_to_trigger_dm && this.buff_hurt_damage_to_trigger_dm.length > 0)
         {
            _loc7_ = 0;
            while(_loc7_ < buff_hurt_damage_to_trigger_dm.length)
            {
               _loc14_ = buff_hurt_damage_to_trigger_dm[_loc7_];
               if(isNaN(_loc14_.value))
               {
                  _loc14_.value = 0;
               }
               _loc14_.value += Math.abs(param1);
               if(_loc14_.value >= _loc14_.config.attributeV2)
               {
                  _loc14_.flagDeleteAndPlayEff("ef_dead");
                  _loc11_ = _loc14_.sendEntity as CharEntity;
                  _loc12_ = this;
                  if(_loc11_.userVo && _loc12_.userVo)
                  {
                     _loc9_ = 0;
                     _loc6_ = _loc12_.userVo.level;
                     if(_loc6_ < 1)
                     {
                        _loc6_ = 1;
                     }
                     _loc10_ = ItemVoManager.getIns().getExpConfigVO(_loc6_);
                     _loc3_ = ItemVoManager.getIns().getExpConfigVO(100);
                     _loc5_ = _loc11_.userVo.allcritical / _loc10_.criticalMax - 0.15;
                     _loc4_ = 0.85 + _loc11_.userVo.alllucky / _loc10_.luckyMax;
                     _loc8_ = (_loc10_.criticalMax / _loc3_.criticalMax - 1) * (_loc11_.userVo.allcritical + _loc11_.userVo.alllucky) / 65000 + 1;
                     if(_loc8_ > 1.33)
                     {
                        _loc8_ = 1.33;
                     }
                     if(_loc8_ < 1)
                     {
                        _loc8_ = 1;
                     }
                     _loc13_ = (1 + _loc5_ * _loc4_) * _loc8_;
                     if(_loc13_ < 1)
                     {
                        _loc13_ = 1;
                     }
                     if(_loc13_ > 2.5725)
                     {
                        _loc13_ = 2.5725;
                     }
                     _loc2_ = _loc14_.attributeV1 * _loc13_;
                     _loc2_ = Math.abs(_loc2_);
                     SimpleTextLog.getIns().log2("dmg=" + _loc2_,"ra1=" + _loc5_,"ra2=" + _loc4_,"ra3=" + _loc8_);
                     this.onDamage(-_loc2_);
                     if(!_loc14_.config.numOffset)
                     {
                        _loc14_.config.numOffset = new Point();
                     }
                     CommandModelManager.showAddHpNumber(this,-_loc2_,_loc14_.config.numOffset);
                     if(isNaN(_loc14_.attributeV3) == false && _loc14_.attributeV3 > 0)
                     {
                        BuffManager.getIns().createBuffs(_loc14_.attributeV3,_loc14_.sendEntity,this);
                     }
                  }
               }
               _loc7_++;
            }
         }
      }
      
      override public function onDamage(param1:Number) : void
      {
         this.userVo.updateHP(param1,false,"onDamage");
         if(this.userVo.useHurtNum > 0)
         {
            this.userVo.currHurtNum++;
            setCurrentState("idle" + this.userVo.currHurtNum);
            if(this.userVo.currHurtNum >= this.userVo.useHurtNum)
            {
               this.userVo.SetHp(0);
            }
         }
         this.userVo.totalHurtDamage += param1;
         ApplicationFacade.getInstance().sendNotification("nfEntityHurt",{
            "hurtMan":this.userVo,
            "damage":param1
         });
      }
      
      override public function GoToDie() : void
      {
         SimpleTextLog.getIns().log2("GoToDie.isDie=" + isDie,"manid=" + this.userVo.configVo.id,QCOnServerFrame.cliCurrFrame);
         if(this.body)
         {
            this.body.removeCollisionMask(CollisionGroup.SKILL_MONSTER);
            this.body.removeCollisionMask(CollisionGroup.SKILL_ROLE);
            this.body.removeCollisionMask(2);
            this.body.removeCollisionMask(128);
            this.body.sensorMask = 0;
         }
         if(this.gameObject.parentGameObject)
         {
            this.gameObject.parentGameObject.removeChildrenGameObject(this.gameObject);
         }
         isDie = true;
         CanAI = false;
         SetBodyVelocity(0,0);
         ClearCurrentAI();
         ToPlayDead();
         if(this.manConfig && this.manConfig.dieVelocity)
         {
            targetMove(this.manConfig.dieVelocity.x,this.manConfig.dieVelocity.y);
         }
         GameFrame.battleModelManager.removeMeHatredEntity(this.gameObject);
         GameFrame.juggler.delayCall(deadFade,this.userVo.configVo.dieOpen);
         GameFrame.battleModelManager.levelInfo.removeMonsterUvo(this.userVo);
         SkillEntity.RemoveByParId(this.Id);
      }
      
      protected function deadFade() : void
      {
         var _loc1_:Tween = new Tween(this.gameObject,1);
         _loc1_.fadeTo(0);
         _loc1_.onComplete = onDeadFadeComplete;
         GameFrame.juggler.add(_loc1_);
      }
      
      protected function onDeadFadeComplete(param1:*) : void
      {
      }
      
      override public function OnSensorExit(param1:Collision2D) : void
      {
         super.OnSensorExit(param1);
      }
      
      override public function OnCollisionEnter(param1:Collision2D) : void
      {
         super.OnCollisionEnter(param1);
         if(param1 && param1.body == this._body && param1.normal && param1.normal.y > 0)
         {
            this._currCollisionStandBody = param1.otherBody.body;
         }
      }
      
      public function PickUp(param1:DropConfigVO) : void
      {
         var _loc2_:int = 0;
         switch(param1.type - 20)
         {
            case 0:
               _loc2_ = int(param1.value.w);
               pickWeapon(_loc2_);
         }
      }
      
      private function pickWeapon(param1:int) : void
      {
         changeWeapon(param1);
      }
      
      public function changeWeapon(param1:int) : void
      {
         var _loc4_:* = null;
      }
      
      public function TestAction(param1:String, param2:Boolean) : void
      {
         setCurrentState("idle");
         if(param2)
         {
            _animator.GodAndPlay(param1,1);
            return;
         }
         setCurrentState(param1);
         var _loc3_:SkillConfigVO = getSkillConfigVo(param1);
         RelaseSkill(_loc3_,this.GetPosition().clone(),this.GetDirection().clone());
      }
      
      protected function getSkillConfigVo(param1:String) : SkillConfigVO
      {
         var _loc2_:SkillConfigVO = null;
         var _loc3_:Array = null;
         if(manConfig)
         {
            _loc2_ = manConfig.skills[param1];
            if(!_loc2_)
            {
               _loc3_ = param1.split("_");
               _loc2_ = manConfig.skills[_loc3_[0]];
               if(_loc2_)
               {
                  if(_loc2_.subs)
                  {
                     _loc2_ = _loc2_.subs[_loc3_[1] - 1];
                  }
               }
            }
            return _loc2_;
         }
         return null;
      }
      
      protected function getKeyBySkillConfig(param1:SkillConfigVO) : String
      {
         var _loc5_:int = 0;
         var _loc4_:TakeSkillParam = null;
         var _loc2_:SkillConfigVO = null;
         var _loc3_:Array = ["skill1","skill2","skill3","skill4","skill5"];
         _loc5_ = 0;
         while(_loc5_ < _loc3_.length)
         {
            _loc4_ = this.userVo.getTakeSkillByAc(_loc3_[_loc5_]);
            if(_loc4_ && _loc4_.isSkill())
            {
               _loc2_ = this.userVo.getSkillConfigByID(_loc4_.skid);
               if(_loc2_.actionName == param1.actionName)
               {
                  return _loc3_[_loc5_];
               }
            }
            _loc5_++;
         }
         return null;
      }
      
      public function TestSkill(param1:String, param2:SkillConfigVO, param3:Vector2D, param4:Vector2D) : void
      {
         setCurrentState("idle");
         setCurrentState(param1);
         if(!param2)
         {
            return;
         }
         RelaseSkill(param2,this.GetPosition().clone(),this.GetDirection().clone());
      }
      
      override public function setMaxVelocity(param1:Vector2D) : void
      {
         super.setMaxVelocity(param1);
         MaxSpeed = param1.x;
      }
      
      override public function AddOtherVelocity(param1:Vector2D) : void
      {
         if(this.canAddOtherVelo())
         {
            super.AddOtherVelocity(param1);
            _otherVelo = _otherVelo.add(param1);
         }
      }
      
      public function ClearOtherVelocity() : void
      {
         _otherVelo.setXY(0,0);
      }
      
      override public function GoToPlay(param1:String, param2:int) : void
      {
         super.GoToPlay(param1,param2);
         _animator.GodAndPlay(param1,param2);
      }
      
      override public function SetWalkVelocity(param1:Vector2D) : void
      {
         super.SetWalkVelocity(param1);
         _walkVelocity.setXY(0,0);
         if(canWalk())
         {
            _walkVelocity.setXY(param1.x,NaN);
         }
      }
      
      public function getCurrentAnimationTime() : Number
      {
         return _animator.CurrentTime;
      }
      
      public function ToPlay(param1:String) : void
      {
         if(param1 == "idle")
         {
            this.ToPlayIdle();
         }
         else
         {
            setCurrentState(param1);
         }
      }
      
      override public function updateBuffVo(param1:BuffVO) : void
      {
         var _loc3_:ManEntity = null;
         var _loc10_:int = 0;
         var _loc5_:BuffVO = null;
         _loc10_ = 0;
         _loc10_ = 0;
         var _loc8_:Number = NaN;
         var _loc4_:Vector2D = null;
         var _loc9_:Number = NaN;
         var _loc6_:Number = NaN;
         var _loc7_:ScreenRangeConfigVO = null;
         super.updateBuffVo(param1);
         if(this.summonSkill && summonSkill.isSummonItem)
         {
            return;
         }
         var _loc2_:Number = param1.config.attributeV3;
         if(param1.config.type == 2)
         {
            if(this._buffs_mian_yi_yun_xian.length == 0)
            {
               this._buff_yun_xian.push(param1);
               _loc3_ = param1.sendEntity as ManEntity;
               if(_loc3_)
               {
                  if(_loc3_.gameObject.tags.indexOf("man") == -1)
                  {
                     if(_loc3_.gameObject.parentGameObject && _loc3_.gameObject.parentGameObject.tags.indexOf("man") > -1)
                     {
                        _loc3_ = _loc3_.gameObject.parentGameObject.getComponent(ManEntity) as ManEntity;
                     }
                     else
                     {
                        _loc3_ = null;
                     }
                  }
               }
               if(_loc3_)
               {
                  _loc10_ = 0;
                  while(_loc10_ < _loc3_.buff_yun_addPropertyBuffs.length)
                  {
                     _loc5_ = _loc3_.buff_yun_addPropertyBuffs[_loc10_];
                     BuffManager.getIns().createBuffs(_loc5_.attributeV1,_loc3_,_loc3_);
                     _loc10_++;
                  }
               }
            }
         }
         else if(param1.config.type == 3)
         {
            this._buff_jing_zu = true;
         }
         else if(param1.config.type == 4)
         {
            this._buff_cheng_mo = true;
         }
         else if(param1.config.type == 444)
         {
            this._buff_cheng_mo2 = true;
         }
         else if(param1.config.type == 85)
         {
            this._buff_can_not_attack = true;
         }
         else if(param1.config.type == 10)
         {
            this._buff_huDun = true;
         }
         else if(param1.config.type == 26)
         {
            if(this.userVo.isQc || this.userVo.isPk || this.userVo.isPvP)
            {
               if(this.userVo.isPetPk)
               {
                  _loc2_ *= CommonConfig.petpkHpMaxQualificationIndex;
                  if(this.userVo.isMultiple)
                  {
                     _loc2_ *= param1.config.multiple;
                  }
               }
               else if(this.userVo.isPetBrawl)
               {
                  _loc2_ *= CommonConfig.petBattleHpMaxQualificationIndex;
                  if(this.userVo.isMultiple)
                  {
                     _loc2_ *= param1.config.multiple;
                  }
               }
               else if(this.userVo.isPvP2)
               {
                  _loc2_ *= CommonConfig.PVP2HpMaxQualificationIndex;
                  _loc2_ *= param1.config.multiple;
               }
               else if(this.userVo.isPvP || this.userVo.isPk || this.userVo.isQc)
               {
                  _loc2_ *= CommonConfig.pkHpMaxQualificationIndex;
                  _loc2_ *= param1.config.multiple;
               }
               else
               {
                  _loc2_ *= CommonConfig.pkHpMaxQualificationIndex;
               }
            }
            param1.value = _loc2_;
            this._buff_huDuns.push(param1);
         }
         else if(param1.config.type == 261)
         {
            _loc2_ = this.userVo.allphyDef * param1.config.attributeV2;
            if(this.userVo.isQc || this.userVo.isPk || this.userVo.isPvP)
            {
               if(this.userVo.isPetPk)
               {
                  _loc2_ *= CommonConfig.PVPreHpQualificationIndex;
               }
               else if(this.userVo.isPvP2)
               {
                  if(param1.config.isMulPVPreHp)
                  {
                     _loc2_ *= CommonConfig.PVP2reHpQualificationIndex;
                  }
               }
               else if(this.userVo.isPvP)
               {
                  if(param1.config.isMulPVPreHp)
                  {
                     _loc2_ *= CommonConfig.PVPreHpQualificationIndex;
                  }
               }
               else if(param1.config.isMulPVPreHp)
               {
                  _loc2_ *= CommonConfig.PVPreHpQualificationIndex;
               }
            }
            param1.value = _loc2_;
            this._buff_huDuns.push(param1);
         }
         else if(param1.config.type == 262)
         {
            _loc2_ = param1.config.attributeV1 * this.userVo.allhpMax + param1.config.attributeV3 + param1.config.attributeV2 * this.userVo.allatk;
            SimpleTextLog.getIns().log2("加的护盾生命值1 = " + _loc2_,"this.userVo.allhpMax=" + this.userVo.allhpMax,"buffvo.config.attributeV2=" + param1.config.attributeV2);
            if(this.userVo.isQc || this.userVo.isPk || this.userVo.isPvP)
            {
               if(this.userVo.isPetPk)
               {
                  _loc2_ *= CommonConfig.PVPreHpQualificationIndex;
                  if(this.userVo.isMultiple)
                  {
                     _loc2_ *= param1.config.multiple;
                  }
               }
               else if(this.userVo.isPvP2)
               {
                  if(param1.config.isMulPVPreHp)
                  {
                     _loc2_ *= CommonConfig.PVP2reHpQualificationIndex;
                  }
               }
               else if(this.userVo.isPvP)
               {
                  if(param1.config.isMulPVPreHp)
                  {
                     _loc2_ *= CommonConfig.PVPreHpQualificationIndex;
                  }
               }
               else if(param1.config.isMulPVPreHp)
               {
                  _loc2_ *= CommonConfig.PVPreHpQualificationIndex;
               }
            }
            if(param1.param && param1.param.ratio)
            {
               _loc2_ *= param1.param.ratio;
               SimpleTextLog.getIns().log2("buffvo.param.ratio=" + param1.param.ratio);
            }
            param1.value = _loc2_;
            SimpleTextLog.getIns().log2("加的护盾生命值2 = " + _loc2_);
            this._buff_huDuns.push(param1);
         }
         else if(param1.config.type == 19)
         {
            _loc2_ = param1.attributeV3;
            if(param1.childrens && param1.childrens.length > 0)
            {
               _loc10_ = 0;
               while(_loc10_ < param1.childrens.length)
               {
                  if(param1.childrens[_loc10_].config.type == 19)
                  {
                     _loc2_ += param1.childrens[_loc10_].config.attributeV3;
                  }
                  _loc10_++;
               }
            }
            _loc2_ = MathUtils.decimal(_loc2_,2);
            param1.value = _loc2_;
            this.userVo.updatePropertyByBuff(_loc2_,"dmgRate");
            SimpleTextLog.getIns().log2("updatePropertyByBuff dmgRate=",_loc2_,this.userVo.getBuffProperty("dmgRate"));
         }
         else if(param1.config.type == 191)
         {
            _loc2_ = param1.attributeV3;
            if(param1.childrens && param1.childrens.length > 0)
            {
               _loc10_ = 0;
               while(_loc10_ < param1.childrens.length)
               {
                  if(param1.childrens[_loc10_].config.type == 191)
                  {
                     _loc2_ += param1.childrens[_loc10_].config.attributeV3;
                  }
                  _loc10_++;
               }
            }
            if(param1.otherData && param1.otherData.skc)
            {
               _loc8_ = _loc2_ * (Math.log(param1.otherData.skc.level + 6) / Math.log(Math.ceil(this.userVo.level / 5) + 6));
               SimpleTextLog.getIns().log2("v3=",_loc2_,"hurDmgRate2=" + _loc8_);
               _loc2_ = _loc8_;
            }
            else
            {
               _loc2_ = 0;
            }
            _loc2_ = MathUtils.decimal(_loc2_,2);
            param1.value = _loc2_;
            this.userVo.updatePropertyByBuff(_loc2_,"dmgRate");
            SimpleTextLog.getIns().log2("updatePropertyByBuff dmgRate=",_loc2_,this.userVo.getBuffProperty("dmgRate"));
         }
         else if(param1.config.type == 15)
         {
            _loc2_ = param1.config.attributeV1;
            param1.value = _loc2_;
            this.userVo.updatePropertyByBuff(_loc2_,"fangShang");
         }
         else if(param1.config.type == 151)
         {
            _loc2_ = param1.config.attributeV1;
            param1.value = _loc2_;
            this._buff_fang_shangs.push(param1);
         }
         else if(param1.config.type == 152)
         {
            _loc2_ = param1.config.attributeV1;
            param1.value = _loc2_;
            this._buff_fang_shangs.push(param1);
         }
         else if(param1.config.type == 51)
         {
            this._buff_hide = param1;
            this.userVo.isHide = true;
            GameFrame.battleModelManager.removeMeHatredEntity(this.gameObject);
         }
         else if(param1.config.type == 511)
         {
            this._buff_hides.push(param1);
            this.userVo.isHide = true;
            removeMeHatredEntity = GameFrame.battleModelManager.removeMeHatredEntity(this.gameObject);
         }
         else if(param1.config.type == 201)
         {
            this._buff_still = true;
            BuffManager.getIns().removeEntityBuffsByStill(this,param1);
            this.body.allowMove(false);
            GameFrame.juggler.remove(this.gameObject);
            GameFrame.juggler.add(this);
         }
         else if(param1.config.type == 202)
         {
            if(RoleConfigVO(this.manConfig) && RoleConfigVO(manConfig).isMigration == false)
            {
               return;
            }
            this._buff_hold = true;
            _loc4_ = Vector2D.weak(param1.config.offset.x * CharEntity(param1.sendEntity).GetDirection().x + CharEntity(param1.sendEntity).GetPosition().x,param1.config.offset.y + CharEntity(param1.sendEntity).GetPosition().y);
            _loc9_ = _loc4_.x;
            _loc6_ = _loc4_.y;
            _loc7_ = BattleModelManager.getIns().levelInfo.Config.screenStart[BattleModelManager.getIns().levelInfo.nowScreen - 1];
            if(param1.sendEntity && param1.sendEntity.gameObject && param1.sendEntity.gameObject.screenRangeConfigVo)
            {
               _loc7_ = param1.sendEntity.gameObject.screenRangeConfigVo;
            }
            if(_loc9_ <= _loc7_.x + 100)
            {
               _loc9_ = _loc7_.x + 100;
            }
            else if(_loc9_ >= _loc7_.x + _loc7_.width - 100)
            {
               _loc9_ = _loc7_.x + _loc7_.width - 100;
            }
            if(_loc6_ <= _loc7_.y + 100)
            {
               _loc6_ = _loc7_.y + 100;
            }
            else if(_loc6_ >= _loc7_.y + _loc7_.height - 100)
            {
               _loc6_ = _loc7_.y + _loc7_.height - 100;
            }
            _loc4_.x = _loc9_;
            _loc4_.y = _loc6_;
            this.gameObject.setPosition(_loc4_);
            this.body.allowMove(false);
            GameFrame.juggler.remove(this.gameObject);
            CanAI = false;
            ClearCurrentAI();
         }
         else if(param1.config.type == 20)
         {
            BuffManager.getIns().removeEntityBuffIsDebuff(this);
         }
         else if(param1.config.type == 27)
         {
            this._buff_mian_yi = param1;
         }
         else if(param1.config.type == 271)
         {
            this._buffs_mian_yi_yun_xian.push(param1);
         }
         else if(param1.config.type == 272)
         {
            this._buffs_mian_yi2.push(param1);
         }
         else if(param1.config.type == 273)
         {
            this._buffs_mian_yi3.push(param1);
         }
         else if(param1.config.type == 125)
         {
            if(!this._buffs_mian_yi5)
            {
               this._buffs_mian_yi5 = new Vector.<BuffVO>();
            }
            this._buffs_mian_yi5.push(param1);
         }
         else if(param1.config.type == 274)
         {
            if(!this._buffs_mian_yi274)
            {
               this._buffs_mian_yi274 = new Vector.<BuffVO>();
            }
            this._buffs_mian_yi274.push(param1);
         }
         else if(param1.config.type == 54)
         {
            BuffManager.getIns().removeEntityBuffsByStill(this,param1);
         }
         else if(param1.config.type == 541)
         {
            BuffManager.getIns().removeEntityBuffsByType2(this,param1.config.attributeV1,param1.config.attributeV2);
         }
         else if(param1.config.type == 57)
         {
            this._buff_add_to_attack = param1;
         }
         else if(param1.config.type == 126 || param1.config.type == 132)
         {
            if(!this._buff_add_to_hurts)
            {
               this._buff_add_to_hurts = new Vector.<BuffVO>();
            }
            this._buff_add_to_hurts.push(param1);
         }
         else if(param1.config.type == 75)
         {
            this._buff_dodge_after.push(param1);
         }
         else if(param1.config.type == 24)
         {
            this.userVo.canAddHp = false;
         }
         else if(param1.config.type == 39)
         {
            if(this.userVo)
            {
               this.userVo.reduceHPBuff.push(param1);
            }
         }
         else if(param1.config.type == 98)
         {
            this._jumpNum = 0;
         }
         else
         {
            if(this._buffs.indexOf(param1) == -1)
            {
               this._buffs.push(param1);
            }
            if(!this.userVo.buffs)
            {
               this.userVo.buffs = new Vector.<BuffVO>();
            }
            if(this.userVo.buffs.indexOf(param1) == -1)
            {
               this.userVo.buffs.push(param1);
            }
         }
      }
      
      override public function get CanAI() : Boolean
      {
         if(buff_yun_xian)
         {
            return false;
         }
         if(_isInHpProtect)
         {
            return false;
         }
         return super.CanAI;
      }
      
      override public function delBuffVo(param1:BuffVO) : void
      {
         var _loc4_:int = 0;
         var _loc7_:int = 0;
         _loc7_ = 0;
         _loc4_ = 0;
         var _loc6_:int = 0;
         var _loc2_:CharEntity = null;
         var _loc5_:int = 0;
         SimpleTextLog.getIns().log2("delBuffVo name=",param1.config.name,"buffvo.config.id=" + param1.config.id,"eid=" + param1.id);
         super.delBuffVo(param1);
         var _loc3_:Number = param1.value;
         if(isNaN(_loc3_))
         {
            _loc3_ = 0;
         }
         if(param1.config.type == 2)
         {
            _loc4_ = _buff_yun_xian.indexOf(param1);
            if(_loc4_ > -1)
            {
               _buff_yun_xian.splice(_loc4_,1);
            }
         }
         else if(param1.config.type == 3)
         {
            _buff_jing_zu = false;
         }
         else if(param1.config.type == 4)
         {
            _buff_cheng_mo = false;
         }
         else if(param1.config.type == 444)
         {
            _buff_cheng_mo2 = false;
         }
         else if(param1.config.type == 85)
         {
            _buff_can_not_attack = false;
         }
         else if(param1.config.type == 10)
         {
            this._buff_huDun = false;
         }
         else if(param1.config.type == 26 || param1.config.type == 261 || param1.config.type == 262)
         {
            _loc4_ = this._buff_huDuns.indexOf(param1);
            if(_loc4_ > -1)
            {
               this._buff_huDuns.splice(_loc4_,1);
            }
         }
         else if(param1.config.type == 19)
         {
            param1.value = _loc3_;
            this.userVo.updatePropertyByBuff(-_loc3_,"dmgRate");
         }
         else if(param1.config.type == 191)
         {
            param1.value = _loc3_;
            this.userVo.updatePropertyByBuff(-_loc3_,"dmgRate");
         }
         else if(param1.config.type == 15)
         {
            param1.value = _loc3_;
            this.userVo.updatePropertyByBuff(-_loc3_,"fangShang");
         }
         else if(param1.config.type == 151)
         {
            _loc7_ = 0;
            while(_loc7_ < _buff_fang_shangs.length)
            {
               if(_buff_fang_shangs[_loc7_] == param1)
               {
                  _buff_fang_shangs.splice(_loc7_,1);
                  break;
               }
               _loc7_++;
            }
         }
         else if(param1.config.type == 152)
         {
            _loc7_ = 0;
            while(_loc7_ < _buff_fang_shangs.length)
            {
               if(_buff_fang_shangs[_loc7_] == param1)
               {
                  _buff_fang_shangs.splice(_loc7_,1);
                  break;
               }
               _loc7_++;
            }
         }
         else if(param1.config.type == 51)
         {
            _buff_hide = null;
            this.userVo.isHide = this._buff_hides.length > 0 ? true : false;
         }
         else if(param1.config.type == 511)
         {
            _loc4_ = this._buff_hides.indexOf(param1);
            if(_loc4_ > -1)
            {
               this._buff_hides.splice(_loc4_,1);
            }
            if(!this._buff_hide)
            {
               this.userVo.isHide = this._buff_hides.length > 0 ? true : false;
            }
            if(this.userVo.type == "pet")
            {
               if(removeMeHatredEntity && removeMeHatredEntity.length > 0)
               {
                  _loc6_ = 0;
                  while(_loc6_ < removeMeHatredEntity.length)
                  {
                     BattleModelManager.getIns().addHatredEntity(removeMeHatredEntity[_loc6_],this.gameObject,1);
                     _loc2_ = CharEntity(removeMeHatredEntity[_loc6_].getComponent(CharEntity));
                     if(_loc2_)
                     {
                        _loc2_.ImmeGetEnemyManOnView();
                     }
                     _loc6_++;
                  }
               }
            }
         }
         else if(param1.config.type == 201)
         {
            _buff_still = false;
            this.body.allowMove(true);
            GameFrame.juggler.add(this.gameObject);
            GameFrame.juggler.remove(this);
            ToIdle();
         }
         else if(param1.config.type == 202)
         {
            _buff_hold = false;
            this.body.allowMove(true);
            GameFrame.juggler.add(this.gameObject);
            CanAI = true;
            ToIdle();
         }
         else if(param1.config.type == 27)
         {
            this._buff_mian_yi = null;
         }
         else if(param1.config.type == 271)
         {
            _loc4_ = this._buffs_mian_yi_yun_xian.indexOf(param1);
            if(_loc4_ > -1)
            {
               this._buffs_mian_yi_yun_xian.splice(_loc4_,1);
            }
         }
         else if(param1.config.type == 272)
         {
            _loc4_ = this._buffs_mian_yi2.indexOf(param1);
            if(_loc4_ > -1)
            {
               this._buffs_mian_yi2.splice(_loc4_,1);
            }
         }
         else if(param1.config.type == 273)
         {
            _loc4_ = this._buffs_mian_yi3.indexOf(param1);
            if(_loc4_ > -1)
            {
               this._buffs_mian_yi3.splice(_loc4_,1);
            }
         }
         else if(param1.config.type == 125)
         {
            if(this._buffs_mian_yi5)
            {
               _loc4_ = this._buffs_mian_yi5.indexOf(param1);
               if(_loc4_ > -1)
               {
                  this._buffs_mian_yi5.splice(_loc4_,1);
               }
            }
         }
         else if(param1.config.type == 274)
         {
            if(this._buffs_mian_yi274)
            {
               _loc4_ = this._buffs_mian_yi274.indexOf(param1);
               if(_loc4_ > -1)
               {
                  this._buffs_mian_yi274.splice(_loc4_,1);
               }
            }
         }
         else if(param1.config.type == 57)
         {
            this._buff_add_to_attack = null;
         }
         else if(param1.config.type == 126 || param1.config.type == 132)
         {
            if(!this._buff_add_to_hurts)
            {
               this._buff_add_to_hurts = new Vector.<BuffVO>();
            }
            _loc4_ = this._buff_add_to_hurts.indexOf(param1);
            if(_loc4_ > -1)
            {
               this._buff_add_to_hurts.splice(_loc4_,1);
            }
         }
         else if(param1.config.type == 75)
         {
            _loc4_ = this._buff_dodge_after.indexOf(param1);
            if(_loc4_ > -1)
            {
               this._buff_dodge_after.splice(_loc4_,1);
            }
         }
         else if(param1.config.type == 24)
         {
            this.userVo.canAddHp = true;
         }
         if(param1.config.type == 39)
         {
            if(this.userVo)
            {
               _loc4_ = this.userVo.reduceHPBuff.indexOf(param1);
               if(_loc4_ > -1)
               {
                  this.userVo.reduceHPBuff.splice(_loc4_,1);
               }
            }
         }
         if(this._buffs.length > 0)
         {
            _loc5_ = this._buffs.indexOf(param1);
            if(_loc5_ > -1)
            {
               this._buffs.splice(_loc5_,1);
            }
            if(!this.userVo.buffs)
            {
               this.userVo.buffs = new Vector.<BuffVO>();
            }
            _loc5_ = this.userVo.buffs.indexOf(param1);
            if(_loc5_ > -1)
            {
               this.userVo.buffs.splice(_loc5_,1);
            }
         }
      }
      
      public function GotoPosition(param1:Vector2D, param2:Boolean) : void
      {
         _walkByMouse = true;
         if(param2)
         {
            _walkToAI = new RunToAI(this,param1);
            _walkToAI.start();
         }
         else
         {
            _walkToAI = new WalkToAI(this,param1);
            _walkToAI.start();
         }
         _iskeyDirDouble = param2;
      }
      
      private function removeWalkToAI() : void
      {
         _walkToAI.destroy();
         _walkToAI = null;
      }
      
      public function toWushuan() : void
      {
      }
      
      public function toMagicWeapon() : void
      {
      }
      
      public function ChangeEquipment(param1:Object) : void
      {
      }
      
      public function onRaySkill(param1:Object, param2:Object) : void
      {
      }
      
      public function onRaySkillBefore(param1:Object, param2:Object) : void
      {
      }
      
      public function onRaySkillDestroy(param1:Object) : void
      {
      }
      
      protected function getMpEnough(param1:SkillConfigVO) : Boolean
      {
         return true;
      }
      
      protected function getCdEnough(param1:SkillConfigVO) : Boolean
      {
         return true;
      }
      
      protected function getMp(param1:SkillConfigVO) : int
      {
         return 0;
      }
      
      protected function getHPEnough(param1:SkillConfigVO) : Boolean
      {
         return true;
      }
      
      protected function getHp(param1:SkillConfigVO) : int
      {
         return 0;
      }
      
      override public function OnDestroy() : void
      {
         super.OnDestroy();
         if(!(this is ManDispEntity))
         {
            if(this.manConfig && this.manConfig.skills)
            {
               for each(var _loc1_:SkillConfigVO in this.manConfig.skills)
               {
                  _loc1_.inUsing = false;
               }
            }
         }
         if(removeMeHatredEntity)
         {
            removeMeHatredEntity.length = 0;
            removeMeHatredEntity = null;
         }
         if(_currentStateSound)
         {
            _currentStateSound = null;
         }
      }
      
      override public function OnDestroyBefore() : void
      {
         super.OnDestroyBefore();
         BuffManager.getIns().removeEntityBuffs(this,null);
         try
         {
            GameFrame.battleModelManager.levelInfo.removeTransingMonster(this.userVo as UserVO);
         }
         catch(error:Error)
         {
         }
      }
      
      public function setSummon(param1:SkillParam) : void
      {
         var _loc2_:Number = NaN;
         _summonSkill = param1;
         if(_summonSkill && _summonSkill.summonDeadWay_Idle > 0)
         {
            GameFrame.juggler.delayCall(onSummonIdleTimeUp,_summonSkill.summonDeadWay_Idle);
         }
         else if(_summonSkill && _summonSkill.summonSurvivalTime > 0)
         {
            _loc2_ = _summonSkill.summonSurvivalTime;
            GameFrame.juggler.delayCall(onSummonIdleTimeUp,_loc2_);
            _monsterTransformingTime = GameFrame.time;
         }
      }
      
      protected function onSummonIdleTimeUp() : void
      {
         if(this._summonSkill)
         {
            if(this._summonSkill.summonDeadWay_AttackAfter)
            {
               if(isInAttacking)
               {
                  return;
               }
            }
            if(isDie)
            {
               return;
            }
            inSummonIdleTimeUp();
            if(this.manConfig.showDead == false)
            {
               this.gameObject.visible = false;
            }
            if(this.gameObject.parentGameObject)
            {
               this.gameObject.parentGameObject.removeChildrenGameObject(this.gameObject);
            }
            GoToDie();
            if(this.manConfig && manConfig.id == 2044)
            {
            }
            if(this.userVo.parent)
            {
               this.userVo.parent.RemoveChildren(this.userVo);
            }
         }
      }
      
      protected function inSummonIdleTimeUp() : void
      {
      }
      
      public function OnSkillControlDestroy(param1:String) : void
      {
         if(!(this._isInStiff && this.CurrentState == "hurtStand"))
         {
            this.ToPlay(param1);
         }
         if(!this.userVo.isMonsterTransforming)
         {
            onSummonIdleTimeUp();
         }
      }
      
      public function OnSkillControlBaseDestroy(param1:SkillParam, param2:GameObject) : void
      {
      }
      
      override public function isBati() : Boolean
      {
         if(this.userVo.configVo.superArmor)
         {
            return true;
         }
         if(this.userVo.configVo.actionSuperArmor)
         {
            if(this.userVo.configVo.actionSuperArmor.indexOf(this.CurrentState) > -1)
            {
               return true;
            }
         }
         for each(var _loc1_:BuffVO in BuffManager.getIns().getEntityBuffs(this))
         {
            if(_loc1_.type == 6)
            {
               return true;
            }
         }
         if(this._buff_pan_shi)
         {
            return true;
         }
         return false;
      }
      
      override public function isWudi() : Boolean
      {
         if(this.manConfig && this.manConfig.superMan)
         {
            return true;
         }
         if(this.userVo.configVo.actionWuDi)
         {
            if(this.userVo.configVo.actionWuDi.indexOf(this.CurrentState) > -1)
            {
               return true;
            }
         }
         for each(var _loc1_:BuffVO in BuffManager.getIns().getEntityBuffs(this))
         {
            if(_loc1_.type == 1 || _loc1_.type == 134)
            {
               return true;
            }
         }
         if(this._summonSkill && this._summonSkill.summonWuDi)
         {
            return true;
         }
         if(this.wudiObjec.length > 0)
         {
            return true;
         }
         return false;
      }
      
      override public function isRealWuDi() : Boolean
      {
         for each(var _loc1_:BuffVO in BuffManager.getIns().getEntityBuffs(this))
         {
            if(_loc1_.type == 134)
            {
               return true;
            }
         }
         return false;
      }
      
      override public function isYunXian() : Boolean
      {
         return this._buff_yun_xian.length > 0;
      }
      
      public function OnSummon(param1:GameObject) : void
      {
      }
      
      public function OnSummonBefore(param1:int) : int
      {
         return param1;
      }
      
      override public function addHurtColorEffect() : void
      {
         super.addHurtColorEffect();
         if(this.userVo.configVo.hitEffColor)
         {
            new ColorShake(this.gameObject,this.userVo.configVo.hitEffColor,0.1,0.15,true);
         }
      }
      
      public function get protectSkillConfig() : SkillConfigVO
      {
         return getSkillByAc("protect");
      }
      
      public function get dieSkillConfig() : SkillConfigVO
      {
         return getSkillByAc("dead");
      }
      
      public function get appearSkillConfig() : SkillConfigVO
      {
         return getSkillByAc("appear");
      }
      
      public function get isHatred() : Boolean
      {
         if(this._summonSkill && this._summonSkill.hatre == -1)
         {
            return true;
         }
         return false;
      }
      
      override public function getParentDamage() : Number
      {
         if(_summonSkill && _summonSkill.hurtAfterParHurtRatio)
         {
            return _summonSkill.hurtAfterParHurtRatio;
         }
         return super.getParentDamage();
      }
      
      public function Transforming(param1:Object, param2:Object, param3:int, param4:UserVO = null) : void
      {
      }
      
      public function OnSensorEnterBySkill10(param1:SkillParam, param2:GameObject) : void
      {
         OnSensorEnterBySkill10;
      }
      
      public function OnSensorEnterBySkill15(param1:SkillParam, param2:GameObject) : void
      {
      }
      
      public function OnSensorExitBySkill15(param1:SkillParam, param2:GameObject) : void
      {
      }
      
      public function OnSkill10DestroyOnAnimationComplete() : void
      {
      }
      
      public function HandSkillKeyUp(param1:Boolean, param2:Boolean, param3:Boolean, param4:Boolean, param5:Boolean) : void
      {
      }
      
      public function ShowTimeBuff(param1:DisplayObject) : void
      {
         Display.addChild(param1);
         _headMcs.push(param1);
         resetHeadMcsPos();
         this.Display.scaleX = this.gameObject.scaleX;
      }
      
      protected function resetHeadMcsPos() : void
      {
         var _loc2_:int = 0;
         if(!this._animator)
         {
            return;
         }
         if(isNaN(this._bodyHeight))
         {
            this._bodyHeight = this._animator.Display.height;
         }
         var _loc1_:int = -this._bodyHeight;
         if(isNaN(_nameY) == false)
         {
            _loc1_ = _nameY - 10;
         }
         if(_loc1_ > -100)
         {
            _loc1_ = -100;
         }
         _loc2_ = 0;
         while(_loc2_ < _headMcs.length)
         {
            _headMcs[_loc2_].y = _loc1_;
            _loc1_ -= _headMcs[_loc2_].height;
            _loc2_++;
         }
      }
      
      public function ClearTimeBuff(param1:DisplayObject) : void
      {
         var _loc2_:int = 0;
         Display.removeChild(param1);
         _loc2_ = 0;
         while(_loc2_ < _headMcs.length)
         {
            if(_headMcs[_loc2_] == param1)
            {
               _headMcs.splice(_loc2_,1);
               break;
            }
            _loc2_++;
         }
         resetHeadMcsPos();
      }
      
      public function addEnvTimeBuff(param1:EnvTimeBuff) : void
      {
         _envTimeBuffs.push(param1);
      }
      
      public function onSkill11ResetPos(param1:Number, param2:Number) : void
      {
      }
      
      override public function GetCanTurnBack(param1:String) : Boolean
      {
         if(manConfig && manConfig.actionNotTurnBack && manConfig.actionNotTurnBack.indexOf(param1) > -1)
         {
            return false;
         }
         return true;
      }
      
      public function OnSkillPos(param1:Vector2D, param2:SkillParam) : void
      {
      }
      
      override public function getSeekY() : int
      {
         if(manConfig)
         {
            return manConfig.seekY;
         }
         return 0;
      }
      
      override public function get GetOnGround() : Boolean
      {
         return this.onGround;
      }
      
      public function SwitchFly(param1:GameObject, param2:RigidBody, param3:*, param4:Number, param5:Number) : void
      {
         this._fly = new Fly(param2,param3,param4,param2.collisionGroup);
         param1.addComponent(this._fly);
         this._fly.Awake();
         this._flySpeed = param5;
      }
      
      public function OnCreateSkill(param1:GameObject, param2:RigidBody, param3:SkillParam) : void
      {
      }
      
      public function toWingSkill() : void
      {
         var _loc1_:PetUserVO = null;
         var _loc2_:SkillConfigVO = null;
         var _loc3_:Object = this.userVo.getWingSkill();
         if(this.userVo.type == "horse")
         {
            _loc1_ = this.userVo as PetUserVO;
            if(_loc1_ && _loc1_.playerUserVo)
            {
               _loc3_ = _loc1_.playerUserVo.getWingSkill();
            }
         }
         if(_loc3_ && _loc3_.cdPer >= 1)
         {
            _loc2_ = SkillModelManager.getIns().getSkillConfigVOByID(_loc3_.skillId,true);
            _loc2_.level = 1;
            _loc2_.isWing = true;
            _loc2_.owner = "wing";
            RelaseSkill(_loc2_,this.gameObject.Position.clone(),this.gameObject.Direction.clone());
            _loc3_.currCd = _loc3_.cd;
            ApplicationFacade.getInstance().sendNotification(BattleConst.NF_RELEASE_WING_SKILL,this.userVo);
         }
      }
      
      public function toWeaponSpiritSkill(param1:SkillConfigVO) : void
      {
         RelaseSkill(param1,this.gameObject.Position.clone(),this.gameObject.Direction.clone());
      }
      
      public function getJumpPercent() : Number
      {
         var _loc2_:int = 0;
         var _loc1_:Number = NaN;
         _loc2_ = 0;
         while(_loc2_ < this._buffs.length)
         {
            if(this._buffs[_loc2_].type == 109)
            {
               return this._buffs[_loc2_].attributeV1;
            }
            _loc2_++;
         }
         return 1;
      }
      
      override public function getBuffBy192V1_V2() : Array
      {
         var _loc3_:IBuff = null;
         var _loc5_:int = 0;
         var _loc1_:Number = 0;
         var _loc4_:Number = 0;
         var _loc2_:Array = [];
         _loc5_ = 0;
         while(_loc5_ < this._buffs.length)
         {
            if(this._buffs[_loc5_].type == 192)
            {
               _loc1_ = this._buffs[_loc5_].getAddAttributeV1();
               _loc4_ = this._buffs[_loc5_].getAddAttributeV2();
               _loc3_ = this._buffs[_loc5_].sendEntity;
               _loc2_.push([_loc3_,_loc1_,_loc4_]);
            }
            _loc5_++;
         }
         return _loc2_;
      }
      
      public function canAddOtherVelo() : Boolean
      {
         return true;
      }
      
      public function scaleTo(param1:Number) : void
      {
         var _loc2_:Rectangle = null;
         this._scale = param1;
         var _loc4_:int = this.manConfig.bodySize * this._scale;
         this._body.reCreateBodyCircle(_loc4_ * 2);
         this._animator.Display.scaleX = param1;
         this._animator.Display.scaleY = param1;
         var _loc3_:HBRigidBody = this.gameObject.getComponent(HBRigidBody) as HBRigidBody;
         if(_loc3_)
         {
            _loc2_ = this.manConfig.bodyRec.clone();
            _loc2_.setTo(_loc2_.x * param1,_loc2_.y * param1,_loc2_.width * param1,_loc2_.height * param1);
            _loc3_.setBodyRec(_loc2_);
         }
      }
      
      public function getSecretSkillBuffToMyCamp(param1:SkillParam) : Array
      {
         var _loc11_:int = 0;
         var _loc7_:CheatVO = null;
         var _loc8_:Object = null;
         var _loc4_:Array = null;
         var _loc6_:Array = null;
         var _loc10_:int = 0;
         var _loc9_:int = 0;
         var _loc3_:int = 0;
         var _loc5_:Array = [];
         var _loc2_:Array = param1.takeSecretSkills || [];
         SimpleTextLog.getIns().log2("skills=",_loc2_.length);
         _loc11_ = 0;
         while(_loc11_ < _loc2_.length)
         {
            _loc7_ = _loc2_[_loc11_];
            _loc8_ = _loc7_.custom || {};
            _loc4_ = _loc8_.skillIds || [];
            if(_loc8_.buffToMyCamp && (_loc8_.skillId == param1.skillConfig.id || _loc4_.indexOf(param1.skillConfig.id) > -1))
            {
               _loc6_ = [];
               _loc10_ = param1.skillConfig.getRealLevel();
               if(_loc10_ >= CommonConfig.maxSkillLevel)
               {
                  _loc10_ = CommonConfig.maxSkillLevel;
               }
               _loc9_ = 0;
               while(_loc9_ < _loc8_.buffToMyCamp.length)
               {
                  _loc3_ = _loc8_.buffToMyCamp[_loc9_] * 100 + int((_loc10_ - 1) / _loc8_.buffLevInterval[_loc9_]) + 1;
                  _loc5_.push(_loc3_);
                  _loc9_++;
               }
            }
            _loc11_++;
         }
         return _loc5_;
      }
      
      public function getSecretSkillBuffToMyCamp14(param1:SkillParam, param2:Boolean) : Array
      {
         var _loc9_:int = 0;
         var _loc6_:CheatVO = null;
         var _loc12_:Object = null;
         var _loc5_:Array = null;
         var _loc8_:Object = null;
         var _loc11_:Array = null;
         var _loc14_:int = 0;
         var _loc13_:int = 0;
         var _loc10_:int = 0;
         var _loc4_:Array = [];
         var _loc3_:Array = param1.takeSecretSkills || [];
         SimpleTextLog.getIns().log2("skills=",_loc3_.length);
         var _loc7_:String = "mybuff14";
         if(param2)
         {
            _loc7_ = "pvpMybuff14";
         }
         _loc9_ = 0;
         while(_loc9_ < _loc3_.length)
         {
            _loc6_ = _loc3_[_loc9_];
            _loc12_ = _loc6_.custom || {};
            _loc5_ = _loc12_.skillIds || [];
            _loc8_ = _loc12_[_loc7_];
            if(_loc8_ && (_loc12_.skillId == param1.skillConfig.id || _loc5_.indexOf(param1.skillConfig.id) > -1))
            {
               _loc11_ = [];
               _loc14_ = param1.skillConfig.getRealLevel();
               if(_loc14_ >= CommonConfig.maxSkillLevel)
               {
                  _loc14_ = CommonConfig.maxSkillLevel;
               }
               _loc13_ = 0;
               while(_loc13_ < _loc8_.length)
               {
                  _loc10_ = _loc8_[_loc13_] * 100 + int((_loc14_ - 1) / _loc12_.buffLevInterval[_loc13_]) + 1;
                  _loc4_.push(_loc10_);
                  _loc13_++;
               }
            }
            _loc9_++;
         }
         return _loc4_;
      }
      
      public function getSecretSkillRangeBuff(param1:SkillParam, param2:int) : Array
      {
         return [];
      }
      
      public function addArmature(param1:Armature) : void
      {
         var _loc2_:DragonBoneAnimator = new DragonBoneAnimator();
         _loc2_.addArmature(param1);
         this._armatures.push(_loc2_);
         this.Display.addChild(param1.display as DisplayObject);
      }
      
      public function reSetFloor(param1:Vector.<RigidBody>) : void
      {
         _floorOpen = param1;
      }
      
      public function getProtectBuffs() : Array
      {
         var _loc5_:int = 0;
         var _loc3_:BuffVO = null;
         var _loc1_:Array = null;
         var _loc4_:int = 0;
         var _loc2_:Array = [];
         _loc5_ = 0;
         while(_loc5_ < this.allBuffs.length)
         {
            _loc3_ = this.allBuffs[_loc5_];
            _loc1_ = _loc3_.attributeVs || [];
            _loc4_ = 0;
            while(_loc4_ < _loc1_.length)
            {
               _loc2_.push(Number(_loc1_[_loc4_]));
               _loc4_++;
            }
            _loc5_++;
         }
         return _loc2_;
      }
      
      public function OnCalFollowTargetPos(param1:Vector2D) : Boolean
      {
         return true;
      }
      
      public function onRaySkillByAwake(param1:Object, param2:Object) : void
      {
      }
   }
}

