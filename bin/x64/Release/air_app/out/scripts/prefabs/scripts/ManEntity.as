package prefabs.scripts
{
   import com.greensock.TweenMax;
   import com.wdcgame.engine.actions.man.ActionState;
   import com.wdcgame.engine.ai.actions.XiYingEffect;
   import com.wdcgame.engine.ai.vo.IAIUnit;
   import com.wdcgame.engine.animation.Animator;
   import com.wdcgame.engine.animation.DelayedCall;
   import com.wdcgame.engine.animation.DragonBoneAnimator;
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.display.MovieClipAni;
   import com.wdcgame.engine.entitys.AIControl;
   import com.wdcgame.engine.entitys.CharEntity;
   import com.wdcgame.engine.entitys.EntityBase;
   import com.wdcgame.engine.error.NullError;
   import com.wdcgame.engine.managers.ManModelManager;
   import com.wdcgame.engine.managers.ManResourceManager;
   import com.wdcgame.engine.managers.ResourceManager;
   import com.wdcgame.engine.managers.SkillModelManager;
   import com.wdcgame.engine.model.ABRectConfigVO;
   import com.wdcgame.engine.model.AttackInfoVO;
   import com.wdcgame.engine.model.LevelParam;
   import com.wdcgame.engine.model.ManConfigVO;
   import com.wdcgame.engine.model.ManResourceVO;
   import com.wdcgame.engine.model.ResourceVO;
   import com.wdcgame.engine.model.ReviveParam;
   import com.wdcgame.engine.model.RoleConfigVO;
   import com.wdcgame.engine.model.SkillConfigVO;
   import com.wdcgame.engine.model.SkillParam;
   import com.wdcgame.engine.model.TakeSkillParam;
   import com.wdcgame.engine.model.UserVOBase;
   import com.wdcgame.engine.model.buff.BuffConfigVO;
   import com.wdcgame.engine.model.buff.BuffManager;
   import com.wdcgame.engine.model.buff.BuffVO;
   import com.wdcgame.engine.model.proxy.MonsterRoleProxy;
   import com.wdcgame.engine.phys.HBRigidBody;
   import com.wdcgame.engine.phys.RigidBody;
   import com.wdcgame.engine.textures.Texture;
   import com.wdcgame.filters.ColorFilterAnimation;
   import com.wdcgame.filters.ColorTransformAnimation;
   import com.wdcgame.filters.ColorTransformEffect;
   import com.wdcgame.filters.Filter;
   import com.wdcgame.filters.FilterVO;
   import com.wdcgame.frame.ApplicationFacade;
   import com.wdcgame.net.AssetItem;
   import com.wdcgame.net.AssetManager;
   import com.wdcgame.net.AssetsURL;
   import com.wdcgame.utils.MathUtils;
   import com.wdcgame.utils.SimpleTextLog;
   import com.wdcgame.utils.Vector2D;
   import com.ywxgame.models.manager.BagModelManager;
   import com.ywxgame.models.manager.EventManager;
   import com.ywxgame.models.manager.MagicweaponManager;
   import com.ywxgame.models.manager.TSManager;
   import controllers.battle.qc.QCOnServerFrame;
   import dragonBones.Armature;
   import dragonBones.Bone;
   import dragonBones.factories.NativeFactory;
   import flash.display.BitmapData;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.filters.GlowFilter;
   import flash.geom.Matrix;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import flash.media.SoundChannel;
   import flash.text.TextField;
   import flash.utils.clearTimeout;
   import flash.utils.setTimeout;
   import models.DragonParamLoader;
   import models.EquipmentParam;
   import models.EquipmentParamLoader;
   import models.GameData;
   import models.configs.CommonConfig;
   import models.constants.BattleConst;
   import models.constants.ResistType;
   import models.managers.BattleModelManager;
   import models.managers.CommandModelManager;
   import models.managers.DragonBoneManager;
   import models.managers.ModelManager;
   import models.managers.MusicManager;
   import models.managers.UserModelManager;
   import models.proxys.DragonBone13Loader;
   import models.proxys.FashionEffectsProxy;
   import models.vo.GameDataSystemData;
   import models.vo.MazeUserVO;
   import models.vo.PetUserVO;
   import models.vo.UserVO;
   import models.vo.module.EquipmentVo;
   import models.vo.module.FashionVo;
   import models.vo.module.ItemVoManager;
   import models.vo.module.MagicweaponEffectVo;
   import models.vo.module.PropVo;
   import models.vo.players.ItemVo;
   import modules.utils.CreateComponent;
   import modules.utils.prop.ItemClass;
   import prefabs.Petelf;
   import prefabs.VelocitySide2;
   import prefabs.controls.DamageControl;
   import prefabs.controls.ManFrameControl;
   import prefabs.controls.ManTransingFrameControl;
   import prefabs.controls.WKFrameControl;
   import prefabs.scripts.roles.Ts;
   import prefabs.scripts.roles.wjs.WJ;
   import viewers.component.DragonBoneDisplayComponent;
   import viewers.component.FootBuffsViewer;
   import viewers.component.HurtEffect;
   import viewers.component.IconBase;
   import viewers.component.IconSprite;
   import viewers.component.WuShuanImage;
   import viewers.container.BattleMapBase;
   import viewers.container.layers.BattleTopLayer;
   import viewers.container.layers.BattleTopLayerMediator;
   import viewers.entitys.weapons.Tg;
   import xingdou.MazeDungeonManager;
   import xingdou.MazePropVO;
   
   public class ManEntity extends CharEntity
   {
      
      private static const openFootBuffIcon:Boolean = true;
      
      private var _bleedBar:MovieClip;
      
      private var _protectedArmorBar:MovieClip;
      
      private var _bleedBarInter:uint;
      
      private var _wushuanNowTime:Number;
      
      private var _buff_no_jump:Array = [];
      
      private var _grayFilterCount:int = 0;
      
      private var _tind:int = 0;
      
      private var _glowStep:int = 0;
      
      private var _glowdir:int = 1;
      
      private var _prev1:Animator;
      
      protected var _TransformingTimeUpDelay:DelayedCall;
      
      private var _prev2:ManResourceVO;
      
      private var _colorFilterBuffs:Vector.<BuffVO>;
      
      private var _batiEffect:ColorFilterAnimation;
      
      private var _needWuShuanEffect:Boolean;
      
      private var _showHeadTimer:DelayedCall;
      
      public var hasReleaseSkill:Boolean;
      
      private var _attackCountToDead:int = 0;
      
      private var _zhaoHuanEffect:Boolean;
      
      private var _needWudiEffect:Boolean = true;
      
      private var _hitp:Vector2D;
      
      private var _manTitle:IconSprite;
      
      private var _manTitle2:DragonBoneDisplayComponent;
      
      private var _loadingUse:Boolean;
      
      private var _protectScoreLabel:TextField;
      
      private var _wingResId:int;
      
      private var _addDamage:Number = 0;
      
      private var _skillDefaultBuff:Vector.<BuffVO> = new Vector.<BuffVO>();
      
      private var mc_wj1ui:MovieClip;
      
      private var mc_buffui:MovieClip;
      
      private var mc_buffuis:Array = [{
         "link":"mc_buffui1",
         "buffid":99001301,
         "mc":null
      },{
         "link":"mc_buffui2",
         "buffid":90000101,
         "mc":null
      },{
         "link":"mc_buffui3",
         "buffid":90000201,
         "mc":null
      },{
         "link":"mc_buffui3",
         "buffid":90000501,
         "mc":null
      },{
         "link":"mc_buffui3",
         "buffid":90000601,
         "mc":null
      },{
         "link":"mc_buffui4",
         "buffid":99001901,
         "mc":null
      },{
         "link":"mc_buffui11",
         "buffid":21007001,
         "mc":null
      },{
         "link":"mc_buffui12",
         "buffid":8038001,
         "mc":null
      },{
         "link":"mc_buffui13",
         "buffid":8038101,
         "mc":null
      },{
         "link":"mc_buffui14",
         "buffid":8038201,
         "mc":null
      },{
         "link":"mc_buffui15",
         "buffid":8038301,
         "mc":null
      },{
         "link":"mc_buffui16",
         "buffid":8038401,
         "mc":null
      },{
         "link":"mc_buffui17",
         "buffid":8038501,
         "mc":null
      },{
         "link":"mc_buffui18",
         "buffid":8038601,
         "mc":null
      },{
         "link":"mc_buffui19",
         "buffid":8038701,
         "mc":null
      },{
         "link":"mc_buffui20",
         "buffid":8038801,
         "mc":null
      },{
         "link":"mc_buffui21",
         "buffid":99002001,
         "mc":null
      },{
         "link":"mc_buffui26",
         "buffid":19005301,
         "mc":null
      },{
         "link":"mc_buffui26",
         "buffid":19005302,
         "mc":null
      },{
         "link":"mc_buffui26",
         "buffid":19005303,
         "mc":null
      },{
         "link":"mc_buffui26",
         "buffid":19005304,
         "mc":null
      },{
         "link":"mc_buffui26",
         "buffid":19005305,
         "mc":null
      },{
         "link":"mc_buffui27",
         "buffid":19005201,
         "mc":null
      },{
         "link":"mc_buffui27",
         "buffid":19005202,
         "mc":null
      },{
         "link":"mc_buffui27",
         "buffid":19005203,
         "mc":null
      },{
         "link":"mc_buffui27",
         "buffid":19005204,
         "mc":null
      },{
         "link":"mc_buffui27",
         "buffid":19005205,
         "mc":null
      },{
         "link":"mc_buffui28",
         "buffid":8039901,
         "mc":null
      },{
         "link":"mc_buffui29",
         "buffid":99002301,
         "mc":null
      },{
         "link":"mc_buffui30",
         "buffid":8039801,
         "mc":null
      },{
         "link":"mc_buffui31",
         "buffid":8042001,
         "mc":null
      },{
         "link":"mc_buffui32",
         "buffid":99002701,
         "mc":null
      },{
         "link":"mc_buffui33",
         "buffid":99002801,
         "mc":null
      },{
         "link":"mc_buffui33",
         "buffid":21010101,
         "mc":null
      },{
         "link":"mc_buffui34",
         "buffid":99002901,
         "mc":null
      },{
         "link":"mc_buffui35",
         "buffid":90000401,
         "mc":null
      },{
         "link":"mc_buffui35",
         "buffid":90000402,
         "mc":null
      },{
         "link":"mc_buffui35",
         "buffid":90000403,
         "mc":null
      },{
         "link":"mc_buffui35",
         "buffid":90000404,
         "mc":null
      },{
         "link":"mc_buffui35",
         "buffid":90000405,
         "mc":null
      },{
         "link":"mc_buffui36",
         "buffid":19006101,
         "mc":null
      },{
         "link":"mc_buffui37",
         "buffid":90000701,
         "mc":null
      },{
         "link":"mc_buffui37",
         "buffid":90000702,
         "mc":null
      },{
         "link":"mc_buffui37",
         "buffid":90000703,
         "mc":null
      },{
         "link":"mc_buffui37",
         "buffid":90000704,
         "mc":null
      },{
         "link":"mc_buffui37",
         "buffid":90000705,
         "mc":null
      },{
         "link":"mc_buffui38",
         "buffid":23002601,
         "mc":null
      },{
         "link":"mc_buffui39",
         "buffid":8066701,
         "mc":null
      },{
         "link":"mc_buffui39",
         "buffid":8066702,
         "mc":null
      },{
         "link":"mc_buffui39",
         "buffid":8066703,
         "mc":null
      },{
         "link":"mc_buffui39",
         "buffid":8066704,
         "mc":null
      },{
         "link":"mc_buffui39",
         "buffid":8066705,
         "mc":null
      },{
         "link":"mc_buffui40",
         "buffid":90000901,
         "mc":null
      },{
         "link":"mc_buffui41",
         "buffid":99004001,
         "mc":null
      }];
      
      private var _ignoreBuffs:Array = [];
      
      private var _otherData:Object;
      
      private var _transEff:MovieClipAni;
      
      private var _transMids:Array;
      
      private var _summonIcon:MovieClip;
      
      private var _huDunMonster:GameObject;
      
      private var _nowSkillArr:Array;
      
      public var petBadgeBuffids:Array;
      
      private var _mcShade:MovieClip;
      
      private var _haloMc0:MovieClip;
      
      private var _haloMc1:MovieClip;
      
      private var _huDunTwoHurt:Array = [];
      
      protected var _startBuffY:Number = 0;
      
      protected var _fashionEff0:GameObject;
      
      protected var _fashionEff1:GameObject;
      
      private var _lastFashionIds:Array;
      
      private var _colorTransformEffect:ColorTransformEffect;
      
      private var cbdisplay:Object = {};
      
      private var is_mc_wj1uiReady:Boolean;
      
      private var is_mc_buffuisReady:Boolean;
      
      private var _assaUrl:String;
      
      private var _assaArmature:Armature;
      
      private var wqEquipmentParam:EquipmentParam;
      
      private var mzEquipmentParam:EquipmentParam;
      
      private var yf1EquipmentParam:EquipmentParam;
      
      private var yf2EquipmentParam:EquipmentParam;
      
      private var _buffuis_container:FootBuffsViewer;
      
      private var currUseItemTakeSKill:TakeSkillParam;
      
      private var _prevBodyHeight:Number;
      
      public var isRoleIdle:Boolean;
      
      private var _buff_damage_to_friend:Array = [];
      
      protected var _currEquips:Object;
      
      private var _oldTs:DragonBoneDisplayComponent;
      
      public function ManEntity(param1:Boolean, param2:ManConfigVO, param3:ManResourceVO, param4:Boolean, param5:Boolean, param6:int)
      {
         super(param1,param2,param3,param4,param5,param6);
      }
      
      public function get buff_damage_to_friend() : Array
      {
         return _buff_damage_to_friend;
      }
      
      override public function get huDunTwoHurt() : Array
      {
         return _huDunTwoHurt;
      }
      
      public function get otherData() : Object
      {
         return _otherData;
      }
      
      public function set needWudiEffect(param1:Boolean) : void
      {
         _needWudiEffect = param1;
      }
      
      override public function ShowShade() : void
      {
         var _loc2_:Class = null;
         var _loc1_:MovieClip = null;
         super.ShowShade();
         if(!this._mcShade)
         {
            _loc2_ = ModelManager.getMissionClass("manshade");
            _loc1_ = new _loc2_();
            _loc1_.cacheAsBitmap = true;
            this._mcShade = _loc1_;
            this.gameObject.Display.addChildAt(_loc1_,0);
         }
      }
      
      override public function ToPlayIdle() : void
      {
         var _loc1_:SkillConfigVO = getSkillByAc(CurrentState);
         if(_loc1_)
         {
            if(_loc1_.subPowerMax > 0 && _loc1_.currPowerNum < 1)
            {
               UserVO(this.userVo).UpdatePower(-_loc1_.subPowerMax);
               if(UserVO(this.userVo).currPowerNum < 0)
               {
                  UserVO(this.userVo).currPowerNum = 0;
               }
            }
         }
         super.ToPlayIdle();
      }
      
      override protected function onCanNotUseInSky(param1:SkillConfigVO) : void
      {
         super.onCanNotUseInSky(param1);
         if(param1 && !GameFrame.battleModelManager.tipSkill[param1.id])
         {
            if(this.userVo.isTeam)
            {
               if(this.userVo.isMe)
               {
                  CreateComponent.createAutoWarnBar("该技能只可在空中使用");
                  GameFrame.battleModelManager.tipSkill[param1.id] = true;
               }
            }
            else
            {
               CreateComponent.createAutoWarnBar("该技能只可在空中使用");
               GameFrame.battleModelManager.tipSkill[param1.id] = true;
            }
         }
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         var _loc2_:Array = null;
         var _loc5_:int = 0;
         var _loc4_:Vector2D = null;
         super.doInAdvance(param1);
         createWuDiEffect(param1);
         createWuShuanEffect(param1);
         createWuShuanEffect2();
         createBaiTiEffect(param1);
         createHideEffect(param1);
         createZhaoHuanEffect(param1);
         createDuEffect(param1);
         ShowprotectedArmor(param1);
         followParent();
         checkMoveDistance(param1);
         if(_fashionEff0)
         {
            _fashionEff0.advanceTime(param1);
         }
         if(_fashionEff1)
         {
            _fashionEff1.advanceTime(param1);
         }
         if(this._transEff)
         {
            if(this._transEff.display.currentFrame >= 22)
            {
               if(this.isDie == false)
               {
                  this._transEff.display.x = this.GetPosition().x;
                  this._transEff.display.y = this.GetPosition().y;
                  GameFrame.scene.addChild(this._transEff.display);
                  this.gameObject.FlagDelete();
                  _loc2_ = this._transMids;
                  _loc5_ = 0;
                  BuffManager.getIns().removeEntityBuffs(this,null);
                  _loc5_ = 0;
                  while(_loc5_ < _loc2_.length)
                  {
                     _loc4_ = this.gameObject.Position.clone();
                     _loc4_.y -= 2;
                     if(_loc2_[_loc5_] is UserVOBase)
                     {
                        BattleMapBase.Ins.createTransing(-1,this.userVo as UserVO,_loc4_,this.GetDirection().x,_loc2_[_loc5_],currUseItemTakeSKill);
                     }
                     else
                     {
                        BattleMapBase.Ins.createTransing(Number(_loc2_[_loc5_]),this.userVo as UserVO,_loc4_,this.GetDirection().x,null,currUseItemTakeSKill);
                     }
                     _loc5_++;
                  }
               }
            }
         }
         if(this.userVo is MazeUserVO)
         {
            ApplicationFacade.getInstance().sendNotification("CMD_ON_DAMAGE_XingDou",{
               "attinfo":null,
               "att":this,
               "hur":this
            },"do1Second");
         }
         if(this.gameObject && this.gameObject.monsterBirthVo)
         {
            if(this.gameObject.monsterBirthVo.properties && this.gameObject.monsterBirthVo.properties.hasOwnProperty("deleteByStageClear"))
            {
               if(GameFrame.battleModelManager.levelInfo && GameFrame.battleModelManager.levelInfo.isWin)
               {
                  this.gameObject.Destroy();
               }
            }
         }
         var _loc3_:Number = GameFrame.time;
         if(this.manConfig.useProtectAsArmor == false && _loc3_ - userVo.lastHurtedTime >= 3)
         {
            userVo.nowProScore = 0;
            userVo.passiveProScore = 0;
            GameFrame.battleModelManager.clearProtectPointSKill(this.userVo);
         }
         if(this._assaArmature)
         {
            this._assaArmature.advanceTime(param1);
         }
      }
      
      private function checkMoveDistance(param1:Number) : void
      {
         var _loc5_:int = 0;
         var _loc2_:BuffVO = null;
         var _loc3_:Vector2D = null;
         var _loc4_:int = 0;
         if(this._buff_move_addBuffs.length > 0)
         {
            _loc5_ = 0;
            while(_loc5_ < _buff_move_addBuffs.length)
            {
               _loc2_ = _buff_move_addBuffs[_loc5_];
               if(!_loc2_.data)
               {
                  _loc2_.data = this.GetPosition().clone();
               }
               if(isNaN(_loc2_.value2))
               {
                  _loc2_.value2 = 0;
               }
               _loc3_ = this.GetPosition().subtract(_loc2_.data as Vector2D);
               _loc2_.value2 += int(_loc3_.length);
               _loc2_.data = this.GetPosition().clone();
               if(_loc2_.value2 >= _loc2_.attributeV1)
               {
                  _loc2_.value2 = 0;
                  _loc4_ = 0;
                  while(_loc4_ < _loc2_.attributeVs.length)
                  {
                     BuffManager.getIns().createBuffs(_loc2_.attributeVs[_loc4_],this,this);
                     _loc4_++;
                  }
               }
               _loc5_++;
            }
         }
      }
      
      protected function createDuEffect(param1:Number) : void
      {
         var _loc4_:* = null;
         var _loc5_:int = 0;
         var _loc2_:* = null;
         var _loc3_:* = null;
      }
      
      protected function createZhaoHuanEffect(param1:Number) : void
      {
         if(_zhaoHuanEffect && _batiEffect)
         {
            return;
         }
         _zhaoHuanEffect = true;
         if(this.summonSkill && this.summonSkill.summonAIid > 0)
         {
            this._animator.Display.filters = [new GlowFilter(16776960)];
         }
      }
      
      private function followParent() : void
      {
         var _loc6_:Number = Number(NaN);
         var _loc1_:GameObject = null;
         var _loc5_:ManEntity = null;
         var _loc4_:Object = null;
         var _loc3_:Array = null;
         var _loc8_:int = 0;
         var _loc7_:Array = null;
         _loc3_ = null;
         _loc8_ = 0;
         _loc7_ = null;
         if(summonSkill && summonSkill.otherdata)
         {
            if(this.body)
            {
               if(summonSkill.otherdata.followRole == 1)
               {
                  this.gameObject.setPosition(this.gameObject.parentGameObject.Position.clone());
               }
               else if(summonSkill.otherdata.hasOwnProperty("followMid"))
               {
                  _loc6_ = Number(summonSkill.otherdata.followMid);
                  _loc1_ = GameFrame.battleModelManager.getEntityByCharId(_loc6_);
                  if(_loc1_)
                  {
                     this.gameObject.setPosition(_loc1_.Position.clone());
                  }
               }
               if(summonSkill.otherdata.followRoleDir == 1)
               {
                  this.gameObject.SetDirection(this.gameObject.parentGameObject.Direction);
               }
               if(summonSkill.otherdata.hasOwnProperty("releaseAcByMid"))
               {
                  _loc4_ = summonSkill.otherdata.releaseAcByMid;
                  for(var _loc2_:String in _loc4_)
                  {
                     _loc6_ = Number(_loc2_);
                     _loc1_ = GameFrame.battleModelManager.getEntityByCharId(_loc6_);
                     if(_loc1_)
                     {
                        _loc5_ = _loc1_.getComponent(ManEntity) as ManEntity;
                     }
                     if(!_loc5_)
                     {
                        _loc3_ = _loc4_[_loc6_];
                        _loc8_ = 0;
                        while(_loc8_ < _loc3_.length)
                        {
                           _loc7_ = _loc3_[_loc8_];
                           if(_loc7_[1] == "dead" && _loc7_[0] == "isDie" && this.CurrentState != _loc7_[1])
                           {
                              this.GoToDie();
                           }
                           _loc8_++;
                        }
                     }
                     else
                     {
                        _loc3_ = _loc4_[_loc6_];
                        _loc8_ = 0;
                        while(_loc8_ < _loc3_.length)
                        {
                           _loc7_ = _loc3_[_loc8_];
                           if(_loc5_.CurrentState == _loc7_[0])
                           {
                              if(_loc7_[1] == "dead" && this.CurrentState != _loc7_[1])
                              {
                                 this.GoToDie();
                              }
                              if(_loc7_[1] == "dead" && _loc7_[0] == "isDie" && _loc1_.isDie)
                              {
                                 this.GoToDie();
                              }
                           }
                           _loc8_++;
                        }
                     }
                  }
               }
            }
         }
      }
      
      override public function SetDirection(param1:Vector2D) : void
      {
         super.SetDirection(param1);
         this.Display.scaleX = this.gameObject.scaleX;
         if(_bleedBar)
         {
            _bleedBar.x = manConfig.hpBarOffset.x * this.Display.scaleX;
         }
         if(_protectedArmorBar)
         {
            _protectedArmorBar.x = manConfig.hpBarOffset.x * this.Display.scaleX;
         }
         if(this._buffuis_container)
         {
            _buffuis_container.scaleX = this.Display.scaleX;
         }
      }
      
      override public function Awake() : void
      {
         var _loc2_:Object = null;
         var _loc3_:RigidBody = null;
         var _loc4_:Class = null;
         var _loc1_:MovieClip = null;
         _loc4_ = null;
         _loc1_ = null;
         super.Awake();
         if(manConfig == null)
         {
            return;
         }
         if(RoleConfigVO(manConfig).showHP)
         {
            ShowBleedBar();
            if(_bleedBar && RoleConfigVO(manConfig).alwaysShowHP == false)
            {
               _bleedBar.visible = false;
            }
         }
         manConfig.useProtectAsArmor = false;
         if(manConfig.custom)
         {
            if(typeof manConfig.custom == "string")
            {
               _loc2_ = JSON.parse(manConfig.custom as String);
               manConfig.custom = _loc2_.s;
            }
            manConfig.useProtectAsArmor = manConfig.custom.useProtectAsArmor;
            if(manConfig.custom.isBullet)
            {
               _loc3_ = this.gameObject.getComponent(RigidBody) as RigidBody;
               if(_loc3_)
               {
                  _loc3_.isBullet = true;
               }
            }
         }
         startToAttackAppear();
         if(summonSkill)
         {
            if(summonSkill.summonToAttack != null)
            {
               ToAttack(summonSkill.summonToAttack);
            }
         }
         this.gameObject.addEventListener("mouseOver",onMouserOver);
         checkPassive();
         showHurtHead(false);
         if(isNaN(this._bodyHeight) && this._animator)
         {
            this._bodyHeight = this._animator.Display.height;
         }
         showEquip();
         resetHeadMcsPos();
         if(this.userVo.configVo.powerMax > 0 && this.userVo.configVo.powericonLink)
         {
            ApplicationFacade.getInstance().sendNotification("NF_CREATE_POWER_ICON",this.userVo);
         }
         SetDirection(new Vector2D(this.gameObject.DirectionX,0));
         if(this.userVo && this.userVo.type == "pet" && this.userVo.isPk == true && this.userVo.isMe && !this.userVo.isPetBrawl)
         {
            _loc4_ = AssetManager.getIns().getClass("petpk","petArrow");
            _loc1_ = new _loc4_();
            _loc1_.mouseChildren = _loc1_.mouseEnabled = false;
            _loc1_.y = -170;
            this.Display.addChild(_loc1_);
         }
         if(this.userVo && this.userVo.isPetBrawl && this.userVo.isPetBrawlMe)
         {
            _loc4_ = AssetManager.getIns().getClass("petpk","petArrow");
            _loc1_ = new _loc4_();
            _loc1_.mouseChildren = _loc1_.mouseEnabled = false;
            _loc1_.y = -170;
            this.Display.addChild(_loc1_);
         }
         initWingSkill();
         this.createPetelf();
         _buffuis_container = new FootBuffsViewer();
         if(this.gameObject && this.gameObject.Display)
         {
            this.gameObject.Display.addChild(_buffuis_container);
         }
         else
         {
            this.Display.addChild(_buffuis_container);
         }
      }
      
      protected function startToAttackAppear() : void
      {
         var _loc1_:SkillConfigVO = getSkillByAc("appear");
         if(_loc1_)
         {
            ToAttack("appear");
         }
      }
      
      private function ShowprotectedArmor(param1:Number) : void
      {
         var _loc5_:Class = null;
         var _loc3_:int = 0;
         var _loc2_:Number = Number(NaN);
         if(!this.manConfig)
         {
            return;
         }
         if(!this.manConfig.custom)
         {
            return;
         }
         var _loc4_:Boolean = Boolean(this.manConfig.custom.useProtectAsArmor);
         if(!_loc4_)
         {
            return;
         }
         if(!_protectedArmorBar)
         {
            _loc5_ = AssetManager.getIns().getClass("mission","protectedArmorBar") as Class;
            _protectedArmorBar = new _loc5_();
            if(!manConfig.hpBarOffset)
            {
               manConfig.hpBarOffset = new Point(0,-100);
            }
            _protectedArmorBar.x += manConfig.hpBarOffset.x;
            _protectedArmorBar.y += manConfig.hpBarOffset.y;
            _protectedArmorBar.mcMask.scaleX = 1;
            Display.addChild(_protectedArmorBar);
         }
         else
         {
            _loc3_ = this.manConfig.protectPoint;
            if(this.userVo.campId == 2)
            {
               if(GameFrame.battleModelManager.levelInfo.isMultiplayer)
               {
                  _loc3_ += _loc3_ * CommonConfig.doubleProtectPoint;
               }
               else if(GameFrame.battleModelManager.levelInfo.isP2_doubleProtectPoint)
               {
                  _loc3_ += _loc3_ * CommonConfig.doubleProtectPoint;
               }
            }
            _loc2_ = 1 - this.userVo.nowProScore / _loc3_;
            if(_loc2_ > 1)
            {
               _loc2_ = 1;
            }
            else if(_loc2_ < 0)
            {
               _loc2_ = 0;
            }
            _protectedArmorBar.mcMask.scaleX = _loc2_;
         }
         var _loc6_:Number = GameFrame.time;
         if(this.userVo.isInUseProtectArmor == false)
         {
            if(_loc6_ - userVo.lastHurtedTime >= manConfig.custom.noHurtTime)
            {
               this.userVo.nowProScore += -manConfig.custom.perSecondAdd * param1;
               if(this.userVo.nowProScore < 0)
               {
                  this.userVo.nowProScore = 0;
               }
            }
         }
         else
         {
            this.userVo.nowProScore += -manConfig.custom.inProtectRePerSecond * param1;
            if(this.userVo.nowProScore <= 0)
            {
               this.userVo.nowProScore = 0;
               this.userVo.isInUseProtectArmor = false;
            }
         }
         if(_protectScoreLabel)
         {
            _protectScoreLabel.text = String(this.userVo.nowProScore);
         }
      }
      
      private function showNormalEquip() : void
      {
         var _loc1_:int = 0;
         var _loc2_:EquipmentParam = null;
         if(userVo && UserVO(userVo).equipments)
         {
            _loc1_ = -1;
            _loc2_ = new EquipmentParam();
            if(UserVO(userVo).equipments.armor)
            {
               _loc1_ = UserVO(userVo).equipments.armor.resourceId;
            }
            _loc2_.ChangeYf_Mz_Wp_Cb(this.userVo.userId,this.userVo.ps,"armor",_loc1_);
            ChangeEquipment(_loc2_);
            _loc2_ = new EquipmentParam();
            _loc1_ = -1;
            if(UserVO(userVo).equipments.helmet)
            {
               _loc1_ = UserVO(userVo).equipments.helmet.resourceId;
            }
            _loc2_.ChangeYf_Mz_Wp_Cb(this.userVo.userId,this.userVo.ps,"helmet",_loc1_);
            ChangeEquipment(_loc2_);
            _loc2_ = new EquipmentParam();
            _loc1_ = -1;
            if(UserVO(userVo).equipments.weapon)
            {
               _loc1_ = UserVO(userVo).equipments.weapon.resourceId;
            }
            _loc2_.ChangeYf_Mz_Wp_Cb(this.userVo.userId,this.userVo.ps,"weapon",_loc1_);
            ChangeEquipment(_loc2_);
         }
      }
      
      private function showFashionEquip() : void
      {
         var _loc1_:EquipmentParam = null;
         if(userVo && UserVO(userVo).equipments)
         {
            if(UserVO(userVo).equipments.fashionArmor)
            {
               _loc1_ = new EquipmentParam();
               _loc1_.ChangeYf_Mz_Wp_Cb(this.userVo.userId,this.userVo.ps,"fashionArmor",UserVO(userVo).equipments.fashionArmor.resourceId);
               ChangeEquipment(_loc1_);
            }
            if(UserVO(userVo).equipments.fashionHelmet)
            {
               _loc1_ = new EquipmentParam();
               _loc1_.ChangeYf_Mz_Wp_Cb(this.userVo.userId,this.userVo.ps,"fashionHelmet",UserVO(userVo).equipments.fashionHelmet.resourceId);
               ChangeEquipment(_loc1_);
            }
            if(UserVO(userVo).equipments.fashionWeapon)
            {
               _loc1_ = new EquipmentParam();
               _loc1_.ChangeYf_Mz_Wp_Cb(this.userVo.userId,this.userVo.ps,"fashionWeapon",UserVO(userVo).equipments.fashionWeapon.resourceId);
               ChangeEquipment(_loc1_);
            }
         }
      }
      
      private function checkPassive() : void
      {
         var _loc1_:SkillConfigVO = getSkillConfigVo(ActionState.SkillPassive);
         if(!_loc1_)
         {
         }
      }
      
      private function testaaa() : void
      {
         if(this.manConfig.id == 11300)
         {
            toAttack("skill2",null);
         }
         if(this.manConfig.id == 11201)
         {
            toAttack("skill3",null);
         }
      }
      
      protected function onMouserOver(param1:MouseEvent) : void
      {
      }
      
      override protected function canWalk() : Boolean
      {
         var _loc1_:Boolean = false;
         if(_isInStiff)
         {
            return false;
         }
         return canWalkByState();
      }
      
      protected function canWalkByState() : Boolean
      {
         if(!CurrentState)
         {
            return true;
         }
         if(CurrentState == "idle" || CurrentState == "walk" || CurrentState == "runNormal" || CurrentState == "jumpNormal" || CurrentState == "jumpTwo")
         {
            return true;
         }
         var _loc1_:SkillConfigVO = getSkillConfigVoByAnimationName(CurrentState);
         if(_loc1_)
         {
            return _loc1_.canWalk;
         }
         return true;
      }
      
      override protected function canJump() : Boolean
      {
         var _loc5_:SkillConfigVO = null;
         var _loc4_:Array = null;
         var _loc6_:int = 0;
         var _loc2_:String = null;
         var _loc1_:Array = null;
         var _loc3_:Boolean = super.canJump();
         if(_loc3_ && GetIsInAttackIng())
         {
            _loc5_ = getSkillConfigVoByAnimationName(CurrentState);
            _loc3_ = false;
            if(_loc5_ && _loc5_.breakByActionNames && _loc5_.breakByActionNames.indexOf("jumpNormal") > -1)
            {
               _loc3_ = true;
            }
            if(_loc5_ && _loc5_.breakByActionFrameNames)
            {
               _loc4_ = _loc5_.breakByActionFrameNames;
               _loc6_ = 0;
               while(_loc6_ < _loc4_.length)
               {
                  _loc2_ = _loc4_[_loc6_];
                  _loc1_ = _loc2_.split("-");
                  if(_loc1_[0] == "jumpNormal" && this._animator.currentFrame >= int(_loc1_[1]))
                  {
                     _loc3_ = true;
                     break;
                  }
                  _loc6_++;
               }
            }
         }
         if(_loc3_ && this._buff_no_jump.length > 0)
         {
            _loc3_ = false;
         }
         return _loc3_;
      }
      
      override public function ToAttack(param1:String, param2:String = null) : void
      {
         for each(var _loc3_:UserVO in this.userVo.childrens)
         {
            _loc3_.syncParentCDMP();
         }
         super.ToAttack(param1,param2);
      }
      
      override protected function onBefore_toAttack(param1:String, param2:SkillConfigVO) : void
      {
         var _loc3_:ManEntity = null;
         super.onBefore_toAttack(param1,param2);
         if(getTgac(param1) && param2)
         {
            if(this.userVo.charId == 2062 || this.userVo.charId == 2034)
            {
               if(this.gameObject && this.gameObject.parentGameObject)
               {
                  _loc3_ = this.gameObject.parentGameObject.getComponent(CharEntity) as ManEntity;
                  if(_loc3_)
                  {
                     _loc3_.resetMagicWeapon_tgSkill(param2.id);
                     return;
                  }
               }
            }
            resetMagicWeapon_tgSkill(param2.id);
         }
      }
      
      override public function toAttack(param1:String, param2:SkillConfigVO) : void
      {
         var _loc14_:String = null;
         var _loc7_:Array = null;
         var _loc11_:UserVO = null;
         var _loc12_:Vector.<BuffConfigVO> = undefined;
         var _loc4_:GameObject = null;
         var _loc5_:ManEntity = null;
         var _loc8_:int = 0;
         var _loc9_:Number = Number(NaN);
         var _loc6_:BuffConfigVO = null;
         var _loc10_:Number = Number(NaN);
         var _loc3_:* = undefined;
         var _loc15_:int = 0;
         this.userVo.nowSkillHit = 0;
         super.toAttack(param1,param2);
         playSound(param1);
         if(param2.custom)
         {
            if(param2.custom.addSkillCd)
            {
               _loc14_ = param2.custom.addSkillCd;
               _loc7_ = _loc14_.split(";");
               for each(var _loc13_:SkillConfigVO in this.manConfig.skills)
               {
                  if(_loc13_.id == int(_loc7_[0]))
                  {
                     _loc13_.addCDTimeByPer(_loc7_[1]);
                     break;
                  }
               }
            }
         }
         if(GameFrame.battleModelManager.levelInfo.isXingDou && this.gameObject.tags.indexOf("player") > -1)
         {
            _loc11_ = this.userVo as UserVO;
            _loc12_ = MazeDungeonManager.getIns().GetBattleBuffs(_loc11_.charId,"appear",-1);
            _loc4_ = this.gameObject;
            if(_loc4_)
            {
               _loc5_ = this;
               _loc8_ = 0;
               while(_loc8_ < _loc12_.length)
               {
                  _loc9_ = _loc12_[_loc8_].id;
                  _loc6_ = BuffManager.getIns().getBuffConfigById(_loc9_);
                  if(_loc6_.releaseBySkill == param2.id)
                  {
                     BuffManager.getIns().createBuffs(_loc9_,_loc5_,_loc5_);
                  }
                  _loc8_++;
               }
               ApplicationFacade.getInstance().sendNotification("CMD_ON_DAMAGE_XingDou",{
                  "attinfo":null,
                  "att":this,
                  "hur":this
               },"toAttack");
            }
         }
         if(ActionState.SKILL_NAMES.indexOf(this.CurrentState) > -1)
         {
            this.checkMaigcPassive();
         }
         if(!(ActionState.isAttack(this.CurrentState) || ActionState.isAttack2(this.CurrentState)))
         {
            _loc10_ = 0;
            _loc15_ = 0;
            while(_loc15_ < this.userVo.buffs.length)
            {
               if(this.userVo.buffs[_loc15_].type == 124)
               {
                  _loc10_ = this.userVo.buffs[_loc15_].attributeV1;
                  BuffManager.getIns().createBuffs(_loc10_,this,this);
               }
               _loc15_++;
            }
         }
      }
      
      override public function ToUserItem(param1:TakeSkillParam) : void
      {
         var _loc5_:SkillConfigVO = null;
         var _loc6_:Boolean = false;
         _loc5_ = null;
         _loc6_ = false;
         var _loc3_:ItemVo = null;
         var _loc2_:PropVo = null;
         super.ToUserItem(param1);
         var _loc4_:Object = ItemVoManager.getIns().getConfigVoById(param1.itemId);
         if(_loc4_ && _loc4_.propType == 2100)
         {
            if(param1)
            {
               _loc5_ = UserVO(this.userVo).getSkillConfigByPropID(param1.itemId);
               if(_loc5_)
               {
                  _loc6_ = getCdEnough(_loc5_);
                  if(!_loc6_)
                  {
                     return;
                  }
               }
            }
            UseItem({
               "useItem":true,
               "itemId":param1.itemId,
               "teamPs":this.userVo.teamPs,
               "userId":this.userVo.userId,
               "isEmoji":true
            });
            return;
         }
         if(this.buff_yun_xian || this.buff_still || this.buff_hold || !this.canManual)
         {
            return;
         }
         if(this.buff_cheng_mo || this.isOnlyCanWalk || this.buff_cheng_mo2)
         {
            return;
         }
         if(GameFrame.battleModelManager.levelInfo.isMultiplayer)
         {
            if(this.userVo.isMe == false)
            {
               return;
            }
         }
         if(GameFrame.battleModelManager.levelInfo.Config.isPk())
         {
            return;
         }
         if(GameFrame.battleModelManager.levelInfo.Config.isPvP())
         {
            return;
         }
         if(ModelManager.getCanUseItem() == false)
         {
            return;
         }
         if(this._loadingUse)
         {
            SimpleTextLog.getIns().log("正在使用中..");
            return;
         }
         if(param1)
         {
            _loc5_ = UserVO(this.userVo).getSkillConfigByPropID(param1.itemId);
            if(_loc5_)
            {
               _loc6_ = getCdEnough(_loc5_);
               if(GameData.isDebug)
               {
                  _loc6_ = true;
               }
               if(!_loc6_)
               {
                  return;
               }
            }
         }
         if(ItemClass.isCardYw(param1.itemId))
         {
            if(GameFrame.battleModelManager.levelInfo.Config.canTakeMonsterCard)
            {
               UseItem({"itemId":param1.itemId});
            }
            return;
         }
         if(UserModelManager.getIns().getUseItemNum(param1.itemId) > 0)
         {
            _loc3_ = BagModelManager.getIns().getUseItemVoById(param1.itemId);
            _loc2_ = ItemVoManager.getIns().getPropVoById(param1.itemId);
            if(_loc2_.propType == 1009)
            {
               if(Math.abs(this.userVo.hp - this.userVo.allhpMax) < 2 && Math.abs(this.userVo.mp - this.userVo.allmpMax) < 2)
               {
                  return;
               }
            }
            if(_loc2_.propType == 1017)
            {
               onUseItem({"itemId":param1.itemId});
            }
            else if(_loc2_.propType == 1043)
            {
               if(!TSManager.getIns().teacherUid)
               {
                  SimpleTextLog.getIns().log2("没有师傅");
                  return;
               }
               if(GameFrame.battleModelManager.levelInfo.Config.canTakeMaster)
               {
                  if(!_loadingUse)
                  {
                     _loadingUse = true;
                     ApplicationFacade.getInstance().sendNotification("CMD_USE_ITEM",{
                        "itemVo":_loc3_,
                        "callBack":onUseItem,
                        "count":1
                     });
                  }
               }
            }
            else if(!_loadingUse)
            {
               _loadingUse = true;
               ApplicationFacade.getInstance().sendNotification("CMD_USE_ITEM",{
                  "itemVo":_loc3_,
                  "callBack":onUseItem,
                  "count":1
               });
            }
         }
      }
      
      private function onUseItem(param1:Object) : void
      {
         _loadingUse = false;
         if(GameFrame.battleModelManager.levelInfo.isMultiplayer)
         {
            ApplicationFacade.getInstance().sendNotification("qcSendKey",{
               "keyCode":84,
               "down":1,
               "objs":[{
                  "useItem":true,
                  "itemId":param1.itemId,
                  "teamPs":this.userVo.teamPs
               }]
            });
            return;
         }
         UseItem(param1);
      }
      
      public function UseItem(param1:Object) : void
      {
         var _loc11_:SkillConfigVO = null;
         var _loc12_:Array = null;
         var _loc9_:SkillParam = null;
         var _loc13_:Array = null;
         var _loc5_:int = 0;
         var _loc2_:Object = null;
         var _loc6_:ResourceVO = null;
         var _loc7_:String = null;
         if(param1 && param1.isEmoji)
         {
            useEmoji(param1);
            return;
         }
         removeHide();
         if(!SimpleTextLog.Close)
         {
            SimpleTextLog.getIns().log2("onUseItem" + JSON.stringify(param1));
         }
         var _loc3_:Number = Number(param1.itemId);
         var _loc10_:Object = ItemVoManager.getIns().getConfigVoById(_loc3_);
         var _loc4_:TakeSkillParam = this.userVo.getTakeSkillByItemId(_loc3_);
         if(_loc4_)
         {
            _loc11_ = UserVO(this.userVo).getSkillConfigByPropID(_loc3_);
            _loc11_.curCd = _loc11_.cd[0];
         }
         this.currUseItemTakeSKill = _loc4_;
         var _loc8_:int = 0;
         if(GameData.isDebug || GameData.isDevelopLocal && GameData.uid == 100)
         {
         }
         switch(_loc10_.propType)
         {
            case 1050:
            case 1009:
               _loc13_ = _loc10_.attributeV1.split(";");
               _loc5_ = 0;
               while(_loc5_ < _loc13_.length)
               {
                  BuffManager.getIns().createBuffs(_loc13_[_loc5_],this,null);
                  _loc5_++;
               }
               break;
            case 1010:
               if(this.isInAttacking == false)
               {
                  ToPlay("throwItem");
               }
               _loc12_ = _loc10_.attributeV1.split(";");
               _loc8_ = 0;
               while(_loc8_ < _loc12_.length)
               {
                  _loc9_ = new SkillParam();
                  _loc9_.x = _loc9_.y = 0;
                  _loc9_.type = 9;
                  _loc9_.arrowNum = 1;
                  _loc9_.shootFrame = 0;
                  _loc9_.summonMonster = _loc12_[_loc8_];
                  _loc9_.summonCoord = new Rectangle(0,0,0,0);
                  _loc9_.summonCoordType = 1;
                  _loc9_.summonDeadWay_AttackAfter = true;
                  _loc9_.summonToAttack = "skill1";
                  _loc9_.summonWuDi = true;
                  _loc9_.isSummonItem = true;
                  addSkillEntity(_loc9_,this.GetPosition().clone(),this.GetDirection().clone(),null,0);
                  _loc8_++;
               }
               break;
            case 1043:
               if(!this.wudiObjec)
               {
                  this.wudiObjec = [1];
               }
               else
               {
                  this.wudiObjec.push(1);
               }
               this.canManual = false;
               this._transEff = ModelManager.getTransMonsterEffectAll(Vector2D.zero);
               this._transEff.display.mc.removeChildren();
               _loc4_.master.Init();
               _loc4_.master.Id = this.userVo.Id;
               this.Display.addChild(this._transEff.display);
               this._transMids = [_loc4_.master];
               this.needWudiEffect = false;
               break;
            case 1017:
               _loc12_ = _loc10_.attributeV1.split(";");
               _loc8_ = 0;
               while(_loc8_ < _loc12_.length)
               {
                  _loc9_ = new SkillParam();
                  _loc9_.x = _loc9_.y = 0;
                  _loc9_.type = 9;
                  _loc9_.arrowNum = 1;
                  _loc9_.shootFrame = 0;
                  _loc9_.summonMonster = _loc12_[_loc8_];
                  _loc9_.summonCoord = new Rectangle(0,0,0,0);
                  _loc9_.summonCoordType = 1;
                  _loc9_.summonDeadWay_AttackAfter = true;
                  _loc9_.summonToAttack = "skill1";
                  _loc9_.skillid = _loc3_;
                  addSkillEntity(_loc9_,this.GetPosition().clone(),this.GetDirection().clone(),null,0);
                  _loc8_++;
               }
               break;
            case 2000:
               if(!this.wudiObjec)
               {
                  this.wudiObjec = [1];
               }
               else
               {
                  this.wudiObjec.push(1);
               }
               this.canManual = false;
               this._transEff = ModelManager.getTransMonsterEffectAll(Vector2D.zero);
               this._transEff.display.mc.removeChildren();
               _loc2_ = MonsterRoleProxy.getConfigObjectById(_loc3_);
               _loc6_ = ResourceManager.getIns().getResourceByID(_loc2_.resourceId);
               _loc7_ = _loc6_.getIcon2Url();
               this._transEff.display.mc.addChild(new IconBase(_loc7_));
               this.Display.addChild(this._transEff.display);
               this._transMids = [_loc3_];
               this.needWudiEffect = false;
         }
      }
      
      private function useEmoji(param1:Object) : void
      {
         var _loc7_:SkillConfigVO = null;
         if(!SimpleTextLog.Close)
         {
            SimpleTextLog.getIns().log2("useEmoji" + JSON.stringify(param1));
         }
         var _loc10_:Number = Number(param1.itemId);
         var _loc5_:Object = ItemVoManager.getIns().getConfigVoById(_loc10_);
         var _loc9_:TakeSkillParam = this.userVo.getTakeSkillByItemId(_loc10_);
         if(_loc9_)
         {
            _loc7_ = UserVO(this.userVo).getSkillConfigByPropID(_loc10_);
            _loc7_.curCd = _loc7_.cd[0];
         }
         var _loc8_:Boolean = false;
         if(this.userVo.userId != UserModelManager.getIns().getCurretPlayerInfo().uid)
         {
            if(GameDataSystemData.systemData.readSo().hideEmoji == 1)
            {
               _loc8_ = true;
            }
         }
         if(_loc8_)
         {
            return;
         }
         if(_oldTs)
         {
            _oldTs.Destroy();
            _oldTs = null;
         }
         var _loc3_:DragonBoneDisplayComponent = new DragonBoneDisplayComponent();
         _loc3_.playCompleteDestroy = true;
         _loc3_.name = "emoji";
         var _loc11_:String = ResourceManager.getIns().getResourceByID(_loc5_.resourceId).battle;
         _loc11_ = AssetsURL.getAssetsUrl("icon/" + _loc11_ + "");
         _loc3_.load(_loc11_,null);
         var _loc6_:BattleTopLayerMediator = ApplicationFacade.getInstance().retrieveMediator("UIBattleTopLayer") as BattleTopLayerMediator;
         var _loc2_:BattleTopLayer = _loc6_.getViewComponent() as BattleTopLayer;
         _loc2_.addChild(_loc3_);
         var _loc4_:Array = _loc5_.offset || [0,0];
         _loc4_[0] = int(_loc4_[0]);
         _loc4_[1] = int(_loc4_[1]);
         _loc3_.followPlayer(this,_loc4_);
         _oldTs = _loc3_;
      }
      
      override protected function getSkillConfigVo(param1:String) : SkillConfigVO
      {
         var _loc2_:SkillConfigVO = null;
         var _loc5_:TakeSkillParam = null;
         var _loc4_:Array = null;
         var _loc3_:int = 0;
         if(manConfig)
         {
            _loc5_ = this.userVo.takeSkills[param1];
            if(_loc5_)
            {
               _loc2_ = UserVO(this.userVo).getSkillConfigByID(_loc5_.skid);
               if(_loc2_)
               {
                  if(_loc2_.skillType == 1)
                  {
                     if(_loc2_.level <= 0)
                     {
                        return null;
                     }
                  }
               }
            }
            if(!_loc2_)
            {
               _loc4_ = param1.split("_");
               _loc5_ = this.userVo.takeSkills[_loc4_[0]];
               if(_loc5_)
               {
                  _loc2_ = UserVO(this.userVo).getSkillConfigByID(_loc5_.skid);
                  if(_loc2_)
                  {
                     if(_loc2_.skillType == 1)
                     {
                        if(_loc2_.level <= 0)
                        {
                           return null;
                        }
                     }
                  }
                  if(_loc2_)
                  {
                     _loc3_ = int(_loc4_[1]);
                     if(_loc4_[1] == "b")
                     {
                        _loc3_ = 1;
                     }
                     if(_loc2_.subs && _loc2_.subs.length > 0)
                     {
                        _loc2_ = _loc2_.subs[_loc3_ - 1];
                     }
                  }
               }
            }
            if(_loc2_ && _loc2_.level == 0)
            {
               _loc2_.level = 1;
            }
            return _loc2_;
         }
         return null;
      }
      
      override protected function canUpdateDirection() : Boolean
      {
         return !_isInStiff && !GetIsInAttackIng();
      }
      
      override protected function onClick(param1:MouseEvent) : void
      {
         super.onClick(param1);
         if(GameData.isDebug)
         {
            TestDamage();
         }
      }
      
      override public function TestDamage() : void
      {
         super.TestDamage();
         this.userVo.nowProScore += 4000000;
         userVo.lastHurtedTime = GameFrame.time;
         this.CheckProtect(null);
      }
      
      protected function updateManDir() : void
      {
         var _loc3_:IAIUnit = null;
         var _loc2_:Vector2D = this.GetDirection();
         var _loc1_:Vector.<IAIUnit> = new Vector.<IAIUnit>();
         if(_loc1_.length == 0)
         {
            _loc1_.push(this.getHatredEntity());
         }
         if(_loc1_.length > 0 && this.gameObject.getComponent(AIControl))
         {
            _loc3_ = _loc1_[0];
            if(_loc3_)
            {
               if(_loc3_.gameObject.orientation == "scalex")
               {
                  if(_loc3_.GetPosition().x < this.GetPosition().x)
                  {
                     _loc2_.x = -1;
                  }
                  else if(_loc3_.GetPosition().x > this.GetPosition().x)
                  {
                     _loc2_.x = 1;
                  }
               }
               else if(_loc3_.gameObject.orientation == "rotation")
               {
                  _loc2_ = _loc3_.GetPosition().subtract(this.GetPosition());
               }
               this.SetDirection(_loc2_);
            }
         }
      }
      
      protected function testFashion() : void
      {
      }
      
      override public function ChangeEquipment(param1:Object) : void
      {
         var eq:EquipmentParam;
         var ws:Object;
         var sk:SkillConfigVO;
         var r:ResourceVO;
         var u1:String;
         var m:*;
         var func:*;
         var data:Object = param1;
         super.ChangeEquipment(data);
         eq = data as EquipmentParam;
         if(userVo && UserVO(userVo).equipments)
         {
            UserVO(userVo).updateWingSkill();
            ws = userVo.getWingSkill();
            if(ws)
            {
               sk = SkillModelManager.getIns().getSkillConfigVOByID(ws.skillId);
               r = ResourceManager.getIns().getResourceByID(sk.resourceId);
               if(r.battle != null)
               {
                  u1 = r.getManBattleURL();
                  m = ManResourceManager.getIns().getResourceByURL(u1);
                  if(!m)
                  {
                     func = function(param1:*):*
                     {
                        ManResourceManager.getIns().BuildManResourceVOByLoad(u1,param1.data,r.resourceType,null);
                     };
                     AssetManager.getIns().loadAsset(u1,"bytes",func);
                  }
               }
            }
         }
         if(eq.type == 4)
         {
            showEquip();
            return;
         }
         if(eq.type == 6)
         {
            showEquip();
            return;
         }
         if(eq.type == 10)
         {
            showEquip();
            return;
         }
         if(eq.type == 12)
         {
            showEquip();
            return;
         }
         if(eq.getPart() == null)
         {
            return;
         }
         showEquip();
         resetHeadMcsPos();
      }
      
      private function showEquip() : void
      {
         var _loc16_:Array = null;
         var _loc10_:Boolean = false;
         var _loc5_:Object = null;
         var _loc25_:int = 0;
         var _loc19_:SkillConfigVO = null;
         var _loc29_:Array = null;
         var _loc23_:int = 0;
         _loc25_ = 0;
         _loc19_ = null;
         _loc29_ = null;
         _loc23_ = 0;
         var _loc4_:Array = null;
         var _loc1_:FashionVo = null;
         var _loc24_:int = 0;
         var _loc2_:ResourceVO = null;
         var _loc33_:EquipmentParam = null;
         var _loc3_:Object = null;
         var _loc15_:* = undefined;
         var _loc20_:EquipmentParamLoader = null;
         var _loc11_:String = null;
         var _loc18_:Object = null;
         if(!userVo)
         {
            return;
         }
         if(!UserVO(userVo).equipments)
         {
            return;
         }
         if(!UserVO(userVo).type == "role")
         {
            return;
         }
         var _loc22_:Boolean = Boolean(UserVO(this.userVo).showFashion);
         var _loc30_:int = -1;
         var _loc31_:int = -1;
         var _loc32_:int = -1;
         var _loc8_:int = -1;
         var _loc6_:int = -1;
         var _loc7_:int = -1;
         var _loc17_:int = -1;
         var _loc13_:int = -1;
         var _loc12_:int = -1;
         var _loc14_:int = -1;
         var _loc26_:Number = 0;
         var _loc21_:Number = -1;
         if(userVo && UserVO(userVo).equipments)
         {
            _loc16_ = [];
            _loc10_ = true;
            if(userVo.isPvP || userVo.isPvP2)
            {
               _loc10_ = false;
            }
            if(UserVO(userVo).equipments.armor)
            {
               _loc30_ = UserVO(userVo).equipments.armor.resourceId;
               if(_loc10_)
               {
                  _loc5_ = UserVO(userVo).equipments.armor.recastSkill || {};
                  for(var _loc27_ in _loc5_)
                  {
                     if(_loc5_[_loc27_].skillId)
                     {
                        _loc16_.push(_loc5_[_loc27_].skillId);
                     }
                     else
                     {
                        SimpleTextLog.getIns().log("Error---------衣服czskillObj[s].skillId>>",_loc5_[_loc27_].skillId);
                     }
                  }
               }
            }
            if(UserVO(userVo).equipments.helmet)
            {
               _loc8_ = UserVO(userVo).equipments.helmet.resourceId;
               if(_loc10_)
               {
                  _loc5_ = UserVO(userVo).equipments.helmet.recastSkill || {};
                  for(_loc27_ in _loc5_)
                  {
                     if(_loc5_[_loc27_].skillId)
                     {
                        _loc16_.push(_loc5_[_loc27_].skillId);
                     }
                     else
                     {
                        SimpleTextLog.getIns().log("Error---------帽子 czskillObj[s].skillId>>",_loc5_[_loc27_].skillId);
                     }
                  }
               }
            }
            if(UserVO(userVo).equipments.weapon)
            {
               _loc17_ = UserVO(userVo).equipments.weapon.resourceId;
               if(_loc10_)
               {
                  _loc5_ = UserVO(userVo).equipments.weapon.recastSkill || {};
                  for(_loc27_ in _loc5_)
                  {
                     if(_loc5_[_loc27_].skillId)
                     {
                        _loc16_.push(_loc5_[_loc27_].skillId);
                     }
                     else
                     {
                        SimpleTextLog.getIns().log("Error---------武器 czskillObj[s].skillId>>",_loc5_[_loc27_].skillId);
                     }
                  }
               }
            }
            if(UserVO(userVo).equipments.wing)
            {
               _loc14_ = UserVO(userVo).equipments.wing.id;
               _loc26_ = UserVO(userVo).equipments.wing.wingFacade;
               if(_loc10_)
               {
                  _loc5_ = UserVO(userVo).equipments.wing.recast || {};
                  for(_loc27_ in _loc5_)
                  {
                     _loc16_.push(_loc5_[_loc27_].skillId);
                  }
               }
            }
            if(this.isRoleIdle)
            {
               _loc16_ = [];
               _nowSkillArr = [];
            }
            if(this is ManDispEntity == false && this is RoleTownEntity == false)
            {
               if(!this._nowSkillArr)
               {
                  this._nowSkillArr = _loc16_;
               }
               else
               {
                  _loc25_ = 0;
                  while(_loc25_ < this._nowSkillArr.length)
                  {
                     _loc19_ = SkillModelManager.getIns().getSkillConfigVOByID(this._nowSkillArr[_loc25_]);
                     _loc29_ = _loc19_.getMybuff();
                     _loc23_ = 0;
                     while(_loc23_ < _loc29_.length)
                     {
                        BuffManager.getIns().removeEntityBuffByBuffId(this,[_loc29_[_loc23_]]);
                        _loc23_++;
                     }
                     _loc25_++;
                  }
                  this._nowSkillArr = _loc16_;
               }
               _loc25_ = 0;
               while(_loc25_ < this._nowSkillArr.length)
               {
                  _loc19_ = SkillModelManager.getIns().getSkillConfigVOByID(this._nowSkillArr[_loc25_]);
                  _loc29_ = _loc19_.getMybuff();
                  _loc23_ = 0;
                  while(_loc23_ < _loc29_.length)
                  {
                     BuffManager.getIns().createBuffs(_loc29_[_loc23_],this.gameObject,this);
                     _loc23_++;
                  }
                  _loc25_++;
               }
            }
            _loc4_ = [];
            if(UserVO(userVo).equipments.fashionWeapon)
            {
               _loc13_ = UserVO(userVo).equipments.fashionWeapon.resourceId;
               _loc1_ = ItemVoManager.getIns().getConfigVoById(UserVO(userVo).equipments.fashionWeapon.id,"Fashion") as FashionVo;
               _loc4_.push(_loc1_.originalFashionId);
            }
            if(UserVO(userVo).equipments.fashionArmor)
            {
               _loc31_ = UserVO(userVo).equipments.fashionArmor.resourceId;
               _loc1_ = ItemVoManager.getIns().getConfigVoById(UserVO(userVo).equipments.fashionArmor.id,"Fashion") as FashionVo;
               _loc4_.push(_loc1_.originalFashionId);
            }
            if(UserVO(userVo).equipments.fashionHelmet)
            {
               _loc6_ = UserVO(userVo).equipments.fashionHelmet.resourceId;
               _loc1_ = ItemVoManager.getIns().getConfigVoById(UserVO(userVo).equipments.fashionHelmet.id,"Fashion") as FashionVo;
               _loc4_.push(_loc1_.originalFashionId);
            }
            _loc24_ = 0;
            while(_loc24_ < 3)
            {
               if(!_loc4_[_loc24_])
               {
                  _loc4_[_loc24_] = -1;
               }
               _loc24_++;
            }
            if(UserVO(userVo).equipments.wardRobeWeapon > -1)
            {
               _loc12_ = EquipmentVo(ItemVoManager.getIns().getConfigVoById(UserVO(userVo).equipments.wardRobeWeapon)).resourceId;
               _loc1_ = ItemVoManager.getIns().getConfigVoById(UserVO(userVo).equipments.wardRobeWeapon,"Fashion") as FashionVo;
               if(_loc1_ && _loc4_.length == 3)
               {
                  _loc4_[0] = _loc1_.originalFashionId;
               }
            }
            if(UserVO(userVo).equipments.wardRobeArmor > -1)
            {
               _loc32_ = EquipmentVo(ItemVoManager.getIns().getConfigVoById(UserVO(userVo).equipments.wardRobeArmor)).resourceId;
               _loc1_ = ItemVoManager.getIns().getConfigVoById(UserVO(userVo).equipments.wardRobeArmor,"Fashion") as FashionVo;
               if(_loc1_ && _loc4_.length == 3)
               {
                  _loc4_[1] = _loc1_.originalFashionId;
               }
            }
            if(UserVO(userVo).equipments.wardRobeHelmet > -1)
            {
               _loc7_ = EquipmentVo(ItemVoManager.getIns().getConfigVoById(UserVO(userVo).equipments.wardRobeHelmet)).resourceId;
               _loc1_ = ItemVoManager.getIns().getConfigVoById(UserVO(userVo).equipments.wardRobeHelmet,"Fashion") as FashionVo;
               if(_loc1_ && _loc4_.length == 3)
               {
                  _loc4_[2] = _loc1_.originalFashionId;
               }
            }
            if(UserVO(userVo).equipments.wardRobeWing > -1)
            {
               _loc21_ = UserVO(userVo).equipments.wardRobeWing;
            }
            if(!(this is ManDispEntity) && !(this is ManRankDisplayEntity))
            {
               _loc2_ = ResourceManager.getIns().getTitleResourceByUserVo(this.userVo as UserVO);
               if(_loc2_)
               {
                  this.showManTitle(_loc2_.getIcon1Url());
               }
            }
         }
         var _loc28_:int = -1;
         if(UserVO(this.userVo).showFashion)
         {
            _loc28_ = _loc30_;
            if(_loc31_ != -1)
            {
               _loc28_ = _loc31_;
            }
            _loc30_ = _loc28_;
            _loc28_ = _loc8_;
            if(_loc6_ != -1)
            {
               _loc28_ = _loc6_;
            }
            _loc8_ = _loc28_;
            _loc28_ = _loc17_;
            if(_loc13_ != -1)
            {
               _loc28_ = _loc13_;
            }
            _loc17_ = _loc28_;
         }
         if(_loc32_ != -1)
         {
            _loc30_ = _loc32_;
         }
         if(_loc7_ != -1)
         {
            _loc8_ = _loc7_;
         }
         if(_loc12_ != -1)
         {
            _loc17_ = _loc12_;
         }
         if(UserVO(this.userVo).showWing == false)
         {
            _loc14_ = -1;
         }
         if(_loc21_ > 0)
         {
            _loc14_ = 150010001;
            _loc26_ = _loc21_;
         }
         if(this.userVo.isInXingDou)
         {
            _loc3_ = UserModelManager.getIns().getCurrPlayerEquipIds(null,this.userVo.ps);
            _loc30_ = int(_loc3_.yrid1);
            _loc8_ = int(_loc3_.mrid1);
            _loc17_ = int(_loc3_.wrid1);
            _loc14_ = int(_loc3_.wing1);
            _loc26_ = Number(_loc3_.wingFaceId);
            _loc4_ = _loc3_.fashionIds;
            _loc22_ = true;
         }
         if(this.yf1EquipmentParam)
         {
            this.yf1EquipmentParam.destroy();
         }
         _loc33_ = new EquipmentParam();
         _loc33_.ChangeYf_Mz_Wp_Cb(this.userVo.userId,this.userVo.ps,"armor",_loc30_);
         if(_loc33_.resourceId == -1)
         {
            _loc33_.resourceId = ModelManager.getRoleDefaultResourceId(this.userVo.charId);
         }
         if(_loc33_.resourceId != 0)
         {
            if(this.yf2EquipmentParam)
            {
               this.yf2EquipmentParam.destroy();
            }
            _loc15_ = new EquipmentParam();
            _loc15_.ChangeYf_Mz_Wp_Cb(this.userVo.userId,this.userVo.ps,"armor",_loc30_);
            _loc15_.resourceId = ModelManager.getRoleDefaultResourceId(this.userVo.charId);
            this.yf2EquipmentParam = _loc15_;
            _loc20_ = new EquipmentParamLoader(null,ready);
            _loc20_.load2(_loc15_,_loc33_);
         }
         this.yf1EquipmentParam = _loc33_;
         if(this.mzEquipmentParam)
         {
            this.mzEquipmentParam.destroy();
         }
         _loc33_ = new EquipmentParam();
         _loc33_.ChangeYf_Mz_Wp_Cb(this.userVo.userId,this.userVo.ps,"helmet",_loc8_);
         if(_loc33_.resourceId == -1)
         {
            _loc33_.resourceId = ModelManager.getRoleDefaultResourceId(this.userVo.charId);
         }
         if(_loc33_.resourceId != 0)
         {
            new EquipmentParamLoader(_loc33_,ready);
         }
         this.mzEquipmentParam = _loc33_;
         _loc33_ = new EquipmentParam();
         _loc33_.ChangeYf_Mz_Wp_Cb(this.userVo.userId,this.userVo.ps,"weapon",_loc17_);
         if(_loc33_.resourceId == -1)
         {
            _loc33_.resourceId = ModelManager.getRoleDefaultResourceId(this.userVo.charId);
         }
         if(wqEquipmentParam)
         {
            this.wqEquipmentParam.destroy();
         }
         if(_loc33_.resourceId != 0)
         {
            new EquipmentParamLoader(_loc33_,ready);
         }
         this.wqEquipmentParam = _loc33_;
         _loc33_ = new EquipmentParam();
         _loc33_.ChangeYf_Mz_Wp_Cb(this.userVo.userId,this.userVo.ps,"wing",_loc14_);
         if(_loc33_.resourceId > -1)
         {
            _loc14_ = ModelManager.getWingResourceId(this.userVo.charId,_loc14_,_loc26_);
            _loc33_.resourceId = _loc14_;
         }
         _wingResId = _loc14_;
         if(_loc33_.resourceId == -1)
         {
            _loc33_.resourceId = ModelManager.getRoleDefaultResourceId(this.userVo.charId);
            _wingResId = _loc33_.resourceId;
         }
         if(_loc33_.resourceId != 0)
         {
            new EquipmentParamLoader(_loc33_,ready);
         }
         var _loc9_:Number = this.userVo.haloFacadeId;
         if(UserVO(this.userVo).showHalo == false)
         {
            _loc9_ = -1;
         }
         this.showHalo(_loc9_);
         if(_lastFashionIds != _loc4_)
         {
            this.showFashionEffect(null);
         }
         _lastFashionIds = _loc4_;
         if(_loc4_.length == 3 && _loc22_)
         {
            _loc11_ = _loc4_.join(";");
            _loc18_ = FashionEffectsProxy.getConfigBy_originalFashionId(_loc11_);
            if(_loc18_)
            {
               this.showFashionEffect(AssetsURL.getAssetsUrl("fashionEffects/" + _loc18_.url));
            }
            else
            {
               this.showFashionEffect(null);
            }
         }
      }
      
      private function initWingSkill() : void
      {
         if(!userVo)
         {
            return;
         }
         if(!UserVO(userVo).equipments)
         {
            return;
         }
         UserVO(userVo).updateWingSkill();
      }
      
      protected function onAddHaloMc(param1:MovieClip) : void
      {
      }
      
      protected function onAddFashionEffect(param1:GameObject) : void
      {
      }
      
      private function ready(param1:ManResourceVO, param2:EquipmentParam) : void
      {
         var _loc12_:int = 0;
         _loc12_ = 0;
         var _loc4_:Armature = null;
         var _loc11_:ResourceVO = null;
         var _loc3_:Armature = null;
         var _loc9_:Array = null;
         var _loc10_:int = 0;
         var _loc6_:Object = null;
         var _loc5_:Object = null;
         if(!_currEquips)
         {
            _currEquips = {};
         }
         _currEquips[param2.itemPart] = param1;
         if(param2.itemPart == "wing" && param2.resourceId != _wingResId || deleted)
         {
            return;
         }
         if(param2.deleted)
         {
            return;
         }
         var _loc7_:NativeFactory = param1.dragonFactory;
         var _loc8_:Vector.<Bone> = DragonBoneAnimator(_animator).armature.getBones(false);
         if(!_loc8_)
         {
            return;
         }
         if(!this.cbdisplay["cb1"])
         {
            _loc12_ = 0;
            while(_loc12_ < _loc8_.length)
            {
               if(_loc8_[_loc12_].name.indexOf("cb") > -1)
               {
                  if(!this.cbdisplay[_loc8_[_loc12_].name])
                  {
                     this.cbdisplay[_loc8_[_loc12_].name] = _loc8_[_loc12_].slot.display;
                  }
               }
               _loc12_++;
            }
         }
         _loc12_ = 0;
         for(; _loc12_ < _loc8_.length; _loc12_++)
         {
            if(param2.itemPart == "wing")
            {
               _loc4_ = _loc8_[_loc12_].slot.childArmature;
               if(_loc4_)
               {
                  _loc4_.dispose();
                  _loc8_[_loc12_].slot.display = this.cbdisplay[_loc8_[_loc12_].name];
               }
               _loc11_ = ResourceManager.getIns().getResourceByID(_wingResId);
               if(_loc11_.frame == 1)
               {
                  if(_loc8_[_loc12_].name.indexOf("cb") > -1)
                  {
                     _loc3_ = _loc7_.buildArmature(_loc8_[_loc12_].name);
                     _loc8_[_loc12_].slot.childArmature = _loc3_;
                     continue;
                  }
               }
            }
            _loc9_ = _loc8_[_loc12_].slot.displayList;
            _loc10_ = 0;
            while(_loc10_ < _loc9_.length)
            {
               _loc6_ = _loc9_[_loc10_];
               if(_loc6_)
               {
                  if(_loc6_.name.indexOf(param2.getPart()) > -1)
                  {
                     _loc5_ = _loc7_.getTextureDisplay(_loc6_.name);
                     if(_loc5_ == null && GameData.isRelease == false)
                     {
                        SimpleTextLog.getIns().log2(param1.Url + "中找不到" + _loc6_.name + "bone.name=" + _loc8_[_loc12_].name);
                     }
                     if(_loc5_)
                     {
                        _loc9_[_loc10_] = _loc5_;
                     }
                     if(_loc5_ == null)
                     {
                     }
                  }
               }
               _loc10_++;
            }
            _loc8_[_loc12_].slot.wdcOnUpateDisplayList();
            this.onUpdateBone(_loc8_[_loc12_]);
         }
         _loc8_ = null;
      }
      
      protected function onUpdateBone(param1:Bone) : void
      {
      }
      
      override protected function getDamageControl(param1:SkillParam) : Class
      {
         var _loc2_:Class = super.getDamageControl(param1);
         if(!_loc2_)
         {
            return _loc2_;
         }
         return DamageControl;
      }
      
      override public function addBuffVo(param1:BuffVO) : void
      {
         var _loc4_:int = 0;
         var _loc3_:GameObject = null;
         if(param1.config.id == 8039401)
         {
            trace(this.manConfig.name);
            param1;
         }
         if(this.userVo && this.userVo.configVo)
         {
            if(this.userVo.configVo.addBuff == false && param1.config.ignoreAddBuff == false)
            {
               return;
            }
         }
         if(param1.config.type == 11 || param1.config.type == 17)
         {
            if(this.userVo && RoleConfigVO(this.userVo.configVo).isMigration == false)
            {
               return;
            }
         }
         if(this.buff_mian_yi)
         {
         }
         if(param1.config.type == 2)
         {
            if(this._buffs_mian_yi_yun_xian.length > 0)
            {
               return;
            }
         }
         if(this.summonSkill && summonSkill.isSummonItem)
         {
            return;
         }
         if(this._ignoreBuffs.length > 0)
         {
            _loc4_ = 0;
            while(_loc4_ < this._ignoreBuffs.length)
            {
               if(int(this._ignoreBuffs[_loc4_]) == param1.config.id)
               {
                  param1.Destroy();
                  SimpleTextLog.getIns().log2("忽略buff=" + param1.config.id);
                  return;
               }
               _loc4_++;
            }
         }
         super.addBuffVo(param1);
         if(param1.parent)
         {
            return;
         }
         ApplicationFacade.getInstance().sendNotification("nfAddBuff",param1);
         var _loc2_:Boolean = true;
         if(GameFrame.battleModelManager.levelInfo && GameFrame.battleModelManager.levelInfo.isMultiplayer)
         {
            if(this.userVo.isMe == false)
            {
               _loc2_ = false;
            }
         }
         if(_loc2_)
         {
            if(param1.type == 88)
            {
               _loc3_ = GameObject.FindGameObjectByName("lightbuff");
               if(!_loc3_)
               {
                  _loc3_ = new GameObject();
                  _loc3_.name = "lightbuff";
                  _loc3_.addComponent(new LightBuffEntity(this,param1.config.attributeV1,param1.config.attributeV2));
                  _loc3_.Awake();
                  _loc3_.start();
               }
               else
               {
                  LightBuffEntity(_loc3_.getComponent(LightBuffEntity)).AddPlayer(this);
               }
            }
         }
         if(this.gameObject && this.gameObject.Display && _buffuis_container)
         {
            this.gameObject.Display.addChild(_buffuis_container);
            _buffuis_container.scaleX = this.gameObject.scaleX;
         }
      }
      
      override public function updateStackBuff(param1:BuffVO) : void
      {
         var _loc3_:Number = Number(NaN);
         var _loc7_:int = 0;
         var _loc2_:UserVOBase = null;
         var _loc6_:Number = Number(NaN);
         var _loc4_:CharEntity = null;
         var _loc5_:int = 0;
         var _loc8_:String = null;
         super.updateStackBuff(param1);
         if(this.userVo && this.userVo.configVo)
         {
            if(this.userVo.configVo.addBuff == false && param1.config.ignoreAddBuff == false)
            {
               return;
            }
         }
         if(param1.config.type == 19)
         {
            _loc3_ = Number(-param1.value || 0);
            this.userVo.updatePropertyByBuff(_loc3_,"dmgRate");
            param1.value = 0;
         }
         else if(param1.config.type == 191)
         {
            _loc3_ = Number(-param1.value || 0);
            this.userVo.updatePropertyByBuff(_loc3_,"dmgRate");
            param1.value = 0;
         }
         else if(param1.config.type == 23)
         {
            if(isNaN(param1.value))
            {
               param1.value = 0;
            }
            param1.value = MathUtils.decimal(param1.value,2);
            _loc3_ = -param1.value;
            this.userVo.updatePropertyByBuff(_loc3_,"atkDmgRate");
            SimpleTextLog.getIns().log2("updateStackBuff atkDmgRate=",param1.id,param1.value,this.userVo.getBuffProperty("atkDmgRate"));
            param1.value = 0;
         }
         else if(param1.config.type == 8)
         {
            if(param1.config.attributeT == "allResist")
            {
               _loc3_ = -param1.value;
               _loc7_ = 1;
               while(_loc7_ < ResistType.Types.length)
               {
                  this.userVo.updatePropertyByBuff(_loc3_,ResistType.Types[_loc7_]);
                  _loc7_++;
               }
               param1.value = 0;
            }
            else
            {
               _loc3_ = Number(-param1.value || 0);
               this.userVo.updatePropertyByBuff(_loc3_,param1.config.attributeT);
               param1.value = 0;
            }
         }
         else if(param1.config.type == 261)
         {
            _loc3_ = this.userVo.allphyDef * param1.config.attributeV2;
            if(this.userVo.isQc || this.userVo.isPk || this.userVo.isPvP)
            {
               if(this.userVo.isPetPk)
               {
                  _loc3_ *= CommonConfig.PVPreHpQualificationIndex;
               }
               else if(this.userVo.isPvP2)
               {
                  if(param1.config.isMulPVPreHp)
                  {
                     _loc3_ *= CommonConfig.PVP2reHpQualificationIndex;
                  }
               }
               else if(this.userVo.isPvP)
               {
                  if(param1.config.isMulPVPreHp)
                  {
                     _loc3_ *= CommonConfig.PVPreHpQualificationIndex;
                  }
               }
               else if(param1.config.isMulPVPreHp)
               {
                  _loc3_ *= CommonConfig.PVPreHpQualificationIndex;
               }
            }
            param1.value += _loc3_;
         }
         else if(param1.config.type == 262)
         {
            _loc3_ = this.userVo.allhpMax * param1.config.attributeV1 + param1.config.attributeV3 + param1.config.attributeV2 * this.userVo.allatk;
            if(this.userVo.isQc || this.userVo.isPk || this.userVo.isPvP)
            {
               if(this.userVo.isPetPk)
               {
                  _loc3_ *= CommonConfig.PVPreHpQualificationIndex;
               }
               else if(this.userVo.isPvP2)
               {
                  if(param1.config.isMulPVPreHp)
                  {
                     _loc3_ *= CommonConfig.PVP2reHpQualificationIndex;
                  }
               }
               else if(this.userVo.isPvP)
               {
                  if(param1.config.isMulPVPreHp)
                  {
                     _loc3_ *= CommonConfig.PVPreHpQualificationIndex;
                  }
               }
               else if(param1.config.isMulPVPreHp)
               {
                  _loc3_ *= CommonConfig.PVPreHpQualificationIndex;
               }
            }
            param1.value += _loc3_;
         }
         else if(param1.config.type != 74)
         {
            if(param1.config.type == 90)
            {
               if(param1.childrens.length >= param1.config.stackMax)
               {
                  BuffManager.getIns().createBuffs(param1.config.attributeV1,param1.sendEntity,this);
                  BuffManager.getIns().delBuff(param1);
               }
            }
            else if(param1.config.type == 775)
            {
               _loc3_ = -param1.value;
               this.userVo.updatePropertyByBuff(_loc3_,param1.config.attributeT);
               param1.value = 0;
            }
            else if(param1.config.type == 776)
            {
               _loc3_ = -param1.value;
               this.userVo.updatePropertyByBuff(_loc3_,param1.config.attributeT);
               param1.value = 0;
            }
            else if(param1.config.type == 777)
            {
               _loc3_ = -param1.value;
               this.userVo.updatePropertyByBuff(_loc3_,param1.config.attributeT);
               param1.value = 0;
            }
            else if(param1.config.type == 103)
            {
               _loc3_ = -param1.value;
               this.userVo.updatePropertyByBuff(_loc3_,"hit");
               param1.value = 0;
            }
            else if(param1.config.type == 21)
            {
               _loc3_ = -param1.value;
               this.userVo.updatePropertyByBuff(_loc3_,"speed");
               param1.value = 0;
            }
            else if(param1.config.type == 133)
            {
               if(param1.config.attributeT == "hp")
               {
                  _loc2_ = param1.receiveEntity.userVo;
                  if(isNaN(param1.config.attributeV3))
                  {
                     param1.config.attributeV3 = 0;
                  }
                  _loc3_ = param1.attributeV11 * _loc2_.allhpMax + param1.config.attributeV2 * _loc2_.allatk + param1.config.attributeV3;
                  SimpleTextLog.getIns().log2(QCOnServerFrame.cliCurrFrame,"CHI_XI_SHANG_HAI3__",_loc3_,param1.attributeV11,_loc2_.allhpMax,param1.config.attributeV2,_loc2_.allatk,param1.config.attributeV3);
                  if(this.userVo.isQc || this.userVo.isPk || this.userVo.isPvP)
                  {
                     if(this.userVo.isPetPk)
                     {
                        _loc3_ *= CommonConfig.petpkHpMaxQualificationIndex;
                     }
                     else if(this.userVo.isPetBrawl)
                     {
                        _loc3_ *= CommonConfig.petBattleHpMaxQualificationIndex;
                     }
                     else if(this.userVo.isPvP2)
                     {
                        if(param1.config.isMulPVPreHp)
                        {
                           _loc3_ *= CommonConfig.PVP2reHpQualificationIndex;
                        }
                     }
                     else if(this.userVo.isPvP || this.userVo.isQc || this.userVo.isPk)
                     {
                        if(param1.config.isMulPVPreHp)
                        {
                           _loc3_ *= CommonConfig.PVPreHpQualificationIndex;
                        }
                     }
                     else
                     {
                        _loc3_ *= CommonConfig.pkHpMaxQualificationIndex;
                     }
                  }
                  _loc3_ = int(_loc3_);
                  if(_loc3_ > 0)
                  {
                     _loc3_ = this.userVo.getHpValue(_loc3_);
                  }
                  param1.value += _loc3_;
                  _loc6_ = _loc3_;
                  if(_loc3_ < 0)
                  {
                     _loc6_ = -_loc3_;
                     if(_loc3_ + this.userVo.hp < 0)
                     {
                        _loc6_ -= this.userVo.hp;
                     }
                  }
                  if(this.userVo.isWorldBoss == true && _loc3_ < 0)
                  {
                     _loc4_ = param1.sendEntity as CharEntity;
                     if(_loc4_ && _loc4_.userVo == this.userVo)
                     {
                        ApplicationFacade.getInstance().sendNotification("CMD_WORLD_BODD_SEND_DAMGE",{"damage":_loc3_});
                     }
                  }
                  this.userVo.updateHP(_loc3_,false,"CHI_XI_SHANG_HAI3" + param1.config.id);
                  SimpleTextLog.getIns().log3(QCOnServerFrame.cliCurrFrame,"CHI_XI_SHANG_HAI3",_loc3_);
                  if(param1.config.showValueOnHead)
                  {
                     CommandModelManager.showAddHpNumber(this,_loc3_,param1.config.numOffset);
                  }
                  if(this.userVo.isPvP || this.userVo.isQc)
                  {
                     if(_loc3_ < 0)
                     {
                        _loc5_ = Math.abs(_loc3_) / this.userVo.hpMax * CommonConfig.PvpHpProtect * CommonConfig.PvpBuffHpProtectRatio * param1.config.pvpBuffHpProtectRatio;
                        this.userVo.nowProScore += _loc5_;
                        if(_loc5_ > 0)
                        {
                           this.CheckProtect(null);
                           if(this.userVo.nowProScore == 0)
                           {
                              this.userVo.lastHurtedTime = GameFrame.time;
                           }
                        }
                     }
                  }
               }
            }
         }
         if(param1.config.replaceRule == 9)
         {
            if(param1.config.attributeT == "108")
            {
               _loc8_ = "velocityPercent";
               SimpleTextLog.getIns().log2("--------------1",this.userVo.buffProperty[_loc8_]);
               _loc3_ = -param1.value;
               this.userVo.updatePropertyByBuff(_loc3_,_loc8_);
               SimpleTextLog.getIns().log2("--------------2",this.userVo.buffProperty[_loc8_]);
               SimpleTextLog.getIns().log2("v=" + _loc3_);
               param1.value = 0;
               _loc3_ = param1.getAddAttributeV1();
               param1.value = _loc3_;
               this.userVo.updatePropertyByBuff(param1.value,_loc8_);
               SimpleTextLog.getIns().log2("3--------------加完","v=" + _loc3_,this.userVo.buffProperty[_loc8_]);
            }
         }
      }
      
      override public function updateBuffVo(param1:BuffVO) : void
      {
         var _loc45_:UserVOBase;
         var _loc64_:String;
         var _loc65_:Number;
         var _loc55_:Number = Number(NaN);
         var _loc38_:UserVOBase = null;
         var _loc41_:AttackInfoVO = null;
         var _loc30_:Number = Number(NaN);
         _loc30_ = Number(NaN);
         var _loc7_:Number = Number(NaN);
         var _loc4_:Number = Number(NaN);
         var _loc34_:int = 0;
         _loc4_ = Number(NaN);
         _loc34_ = 0;
         var _loc31_:int = 0;
         var _loc50_:Array = null;
         var _loc32_:int = 0;
         _loc30_ = Number(NaN);
         _loc30_ = Number(NaN);
         var _loc12_:Number = Number(NaN);
         _loc30_ = Number(NaN);
         _loc12_ = Number(NaN);
         var _loc14_:Number = Number(NaN);
         _loc30_ = Number(NaN);
         var _loc15_:int = 0;
         _loc30_ = Number(NaN);
         _loc15_ = 0;
         var _loc57_:Vector2D = null;
         var _loc13_:int = 0;
         var _loc58_:CharEntity = null;
         var _loc3_:Vector2D = null;
         var _loc33_:XiYingEffect = null;
         var _loc43_:Vector2D = null;
         _loc13_ = 0;
         _loc3_ = null;
         _loc33_ = null;
         var _loc5_:Number = Number(NaN);
         _loc34_ = 0;
         var _loc59_:* = undefined;
         _loc4_ = Number(NaN);
         _loc34_ = 0;
         var _loc29_:SkillConfigVO = null;
         var _loc37_:FilterVO = null;
         var _loc48_:BuffVO = null;
         var _loc19_:GameObject = null;
         var _loc20_:ManEntity = null;
         _loc30_ = Number(NaN);
         var _loc26_:int = 0;
         _loc30_ = Number(NaN);
         _loc30_ = Number(NaN);
         _loc30_ = Number(NaN);
         var _loc18_:Array = null;
         var _loc61_:int = 0;
         var _loc52_:int = 0;
         var _loc21_:SkillConfigVO = null;
         var _loc53_:int = 0;
         _loc53_ = 0;
         _loc53_ = 0;
         _loc53_ = 0;
         var _loc36_:GameObject = null;
         var _loc60_:CharEntity = null;
         var _loc6_:Number = Number(NaN);
         var _loc22_:int = 0;
         _loc30_ = Number(NaN);
         _loc15_ = 0;
         var _loc17_:String = null;
         var _loc49_:GameObject = null;
         var _loc39_:UserVOBase = null;
         _loc17_ = null;
         _loc49_ = null;
         _loc39_ = null;
         _loc17_ = null;
         _loc49_ = null;
         _loc39_ = null;
         _loc17_ = null;
         _loc49_ = null;
         _loc39_ = null;
         _loc17_ = null;
         _loc49_ = null;
         _loc39_ = null;
         _loc30_ = Number(NaN);
         _loc17_ = null;
         _loc49_ = null;
         _loc39_ = null;
         _loc50_ = null;
         var _loc51_:int = 0;
         var _loc2_:Number = Number(NaN);
         var _loc8_:int = 0;
         var _loc9_:Number = Number(NaN);
         _loc30_ = Number(NaN);
         _loc12_ = Number(NaN);
         var _loc16_:Vector.<GameObject> = undefined;
         var _loc27_:int = 0;
         var _loc25_:int = 0;
         var _loc11_:* = undefined;
         var _loc47_:Number = Number(NaN);
         var _loc23_:Number = Number(NaN);
         var _loc40_:Array = null;
         var _loc56_:int = 0;
         var _loc24_:Array = null;
         var _loc54_:int = 0;
         var _loc35_:int = 0;
         var _loc42_:MovieClip = null;
         var _loc10_:Class = null;
         _loc56_ = 0;
         var _loc28_:int = 0;
         _loc24_ = null;
         _loc54_ = 0;
         var _loc44_:int = 0;
         var _loc46_:int = 0;
         if(this.userVo && this.userVo.configVo)
         {
            if(this.userVo.configVo.addBuff == false && param1.config.ignoreAddBuff == false)
            {
               param1.value = 0;
               return;
            }
         }
         if(this.summonSkill && summonSkill.isSummonItem)
         {
            return;
         }
         super.updateBuffVo(param1);
         _loc45_ = param1.receiveEntity.userVo;
         try
         {
            _loc38_ = param1.sendEntity.userVo;
         }
         catch(error:Error)
         {
         }
         if(param1.value == undefined)
         {
            param1.value = 0;
         }
         if(GameData.isRelease == false)
         {
            SimpleTextLog.getIns().log2("updateBuffVo,buffvo.config.name=" + param1.config.name,param1.config.type,param1.config.attributeT,param1.config.id,this.userVo.name);
         }
         if(param1.config.type == 8)
         {
            if(param1.config.attributeT == "hp")
            {
               _loc55_ = param1.config.attributeV1 * this.userVo.allhpMax + param1.config.attributeV3;
               if(this.userVo.isQc || this.userVo.isPk || this.userVo.isPvP)
               {
                  if(this.userVo.isPetPk)
                  {
                     _loc55_ *= CommonConfig.petpkHpMaxQualificationIndex;
                  }
                  else if(this.userVo.isPetBrawl)
                  {
                     _loc55_ *= CommonConfig.petBattleHpMaxQualificationIndex;
                  }
                  else if(this.userVo.isPvP2)
                  {
                     if(param1.config.isMulPVPreHp)
                     {
                        _loc55_ *= CommonConfig.PVP2reHpQualificationIndex;
                     }
                  }
                  else if(this.userVo.isPvP || this.userVo.isQc || this.userVo.isPk)
                  {
                     if(param1.config.isMulPVPreHp)
                     {
                        _loc55_ *= CommonConfig.PVPreHpQualificationIndex;
                     }
                  }
                  else
                  {
                     _loc55_ *= CommonConfig.pkHpMaxQualificationIndex;
                  }
               }
               if(_loc55_ > 0)
               {
                  _loc55_ = this.userVo.getHpValue(_loc55_);
               }
               param1.value += _loc55_;
               _loc45_.updatePropertyByBuff(_loc55_,param1.config.attributeT);
               _loc30_ = _loc55_;
               if(_loc55_ < 0)
               {
                  _loc30_ = -_loc55_;
                  if(_loc55_ + this.userVo.hp < 0)
                  {
                     _loc30_ -= this.userVo.hp;
                  }
               }
               this.userVo.updateHP(_loc55_,false,"buff" + param1.config.id);
               if(_loc55_ < 0)
               {
                  GameFrame.battleModelManager.logPetPk(_loc38_,_loc30_);
               }
               if(param1.config.showValueOnHead)
               {
                  CommandModelManager.showAddHpNumber(this,_loc55_,param1.config.numOffset);
               }
            }
            else if(param1.config.attributeT == "reHP")
            {
               _loc55_ = param1.config.attributeV1 * this.userVo.allreHP + param1.config.attributeV3;
               if(this.userVo.isQc || this.userVo.isPk)
               {
                  if(this.userVo.isPetPk)
                  {
                  }
               }
               param1.value += _loc55_;
               _loc45_.updatePropertyByBuff(_loc55_,param1.config.attributeT);
            }
            else if(param1.config.attributeT == "hpMax")
            {
               _loc55_ = param1.config.attributeV1 * this.userVo.hpMax + param1.config.attributeV3;
               if(_loc55_ > 0)
               {
                  _loc55_ = this.userVo.getHpValue(_loc55_);
               }
               _loc30_ = _loc55_;
               _loc7_ = _loc55_;
               if(_loc55_ < 0)
               {
                  if(this.userVo.hp > this.userVo.allhpMax + _loc55_)
                  {
                     _loc7_ = this.userVo.allhpMax + _loc55_ - this.userVo.hp;
                  }
                  else
                  {
                     _loc7_ = 0;
                  }
                  _loc30_ = _loc7_;
                  if(_loc7_ + this.userVo.hp < 0)
                  {
                     _loc30_ = -_loc7_ - this.userVo.hp;
                  }
               }
               param1.value += _loc55_;
               this.userVo.updateHP(_loc7_,false,"PropertyName.hpMax" + param1.config.id);
               if(_loc55_ < 0)
               {
                  GameFrame.battleModelManager.logPetPk(_loc38_,_loc30_);
               }
               _loc45_.updatePropertyByBuff(_loc55_,param1.config.attributeT);
               if(param1.config.showValueOnHead)
               {
                  CommandModelManager.showAddHpNumber(this,_loc55_,param1.config.numOffset);
               }
            }
            else if(param1.config.attributeT == "reMP")
            {
               _loc55_ = param1.config.attributeV1 * this.userVo.allreMP + param1.config.attributeV3;
               param1.value += _loc55_;
               _loc45_.updatePropertyByBuff(_loc55_,param1.config.attributeT);
            }
            else if(param1.config.attributeT == "mp")
            {
               _loc55_ = param1.config.attributeV1 * this.userVo.allmpMax + param1.config.attributeV3;
               param1.value += _loc55_;
               this.userVo.updateMp(_loc55_,false,"buff" + param1.config.id);
               if(param1.config.showValueOnHead)
               {
                  CommandModelManager.showAddHpNumber(this,_loc55_,param1.config.numOffset);
               }
            }
            else if(param1.config.attributeT == "mpMax")
            {
               _loc55_ = param1.config.attributeV1 * this.userVo.allmpMax + param1.config.attributeV3;
               param1.value += _loc55_;
               _loc45_.updatePropertyByBuff(_loc55_,param1.config.attributeT);
            }
            else if(param1.config.attributeT == "atk")
            {
               _loc55_ = param1.config.attributeV1 * this.userVo.allatk + param1.config.attributeV3;
               param1.value += _loc55_;
               _loc4_ = _loc55_;
               if(param1.childrens && param1.childrens.length > 0 && param1.config.stackMax > 0)
               {
                  _loc34_ = 0;
                  while(_loc34_ < param1.childrens.length)
                  {
                     _loc4_ += param1.childrens[_loc34_].config.attributeV1 * this.userVo.allatk + param1.childrens[_loc34_].config.attributeV3;
                     _loc34_++;
                  }
               }
               param1.value = _loc4_;
               SimpleTextLog.getIns().log2("加之前",_loc45_.allatk,"要加多少=" + _loc4_,"中buff者的攻击=" + this.userVo.allatk);
               _loc45_.updatePropertyByBuff(_loc4_,param1.config.attributeT);
               SimpleTextLog.getIns().log2("加之后",_loc45_.allatk);
            }
            else if(param1.config.attributeT == "critical")
            {
               _loc55_ = param1.config.attributeV1 * this.userVo.allcritical + param1.config.attributeV3;
               if((param1.replaceRule == 8 || param1.replaceRule == 81) && param1.childrens && param1.childrens.length > 0)
               {
                  _loc55_ = param1.getAddAttributeV1_3(this.userVo.allcritical);
               }
               param1.value += _loc55_;
               SimpleTextLog.getIns().log2("critical 加之前",_loc45_.allcritical,"要加多少=" + _loc55_);
               _loc45_.updatePropertyByBuff(_loc55_,param1.config.attributeT);
               SimpleTextLog.getIns().log2("加之后",_loc45_.allcritical);
            }
            else if(param1.config.attributeT == "dodge")
            {
               _loc55_ = param1.config.attributeV1 * this.userVo.alldodge + param1.config.attributeV3;
               if((param1.replaceRule == 8 || param1.replaceRule == 81) && param1.childrens && param1.childrens.length > 0)
               {
                  _loc55_ = param1.getAddAttributeV1_3(this.userVo.alldodge);
               }
               param1.value += _loc55_;
               SimpleTextLog.getIns().log2("dodge 加之前",_loc45_.alldodge,"要加多少=" + _loc55_);
               _loc45_.updatePropertyByBuff(_loc55_,param1.config.attributeT);
               SimpleTextLog.getIns().log2("加之后",_loc45_.alldodge);
            }
            else if(param1.config.attributeT == "phyDef")
            {
               _loc55_ = param1.config.attributeV1 * this.userVo.allphyDef + param1.config.attributeV3;
               if((param1.replaceRule == 8 || param1.replaceRule == 81) && param1.childrens && param1.childrens.length > 0)
               {
                  _loc55_ = param1.getAddAttributeV1_3(this.userVo.allphyDef);
               }
               if((param1.replaceRule == 8 || param1.replaceRule == 81) && param1.childrens && param1.childrens.length > 0 && param1.config.id == 8042001)
               {
                  _loc55_ = param1.getAddAttributeV1_32(this.userVo.allphyDef);
                  SimpleTextLog.getIns().log2("8042001加了多少防",_loc55_,param1.childrens.length,_loc45_.getBuffProperty(param1.config.attributeT));
               }
               if(param1.replaceRule == 4 && param1.childrens && param1.childrens.length > 0 && param1.config.id == 8042001)
               {
                  _loc55_ = param1.getAddAttributeV1_32(this.userVo.allphyDef);
               }
               SimpleTextLog.getIns().log2("加前防",_loc45_.allphyDef,"加了",_loc55_,"现在身上的buff",_loc45_.getBuffProperty(param1.config.attributeT));
               param1.value += _loc55_;
               _loc45_.updatePropertyByBuff(_loc55_,param1.config.attributeT);
               SimpleTextLog.getIns().log2("加完后防",_loc45_.allphyDef);
            }
            else if(param1.config.attributeT == "hit")
            {
               _loc55_ = param1.config.attributeV1 * this.userVo.allhit + param1.config.attributeV3;
               param1.value += _loc55_;
               SimpleTextLog.getIns().log2("hit 加之前",_loc45_.allhit,"要加多少=" + _loc55_);
               _loc45_.updatePropertyByBuff(_loc55_,param1.config.attributeT);
               SimpleTextLog.getIns().log2("加之后",_loc45_.allhit);
            }
            else if(param1.config.attributeT == "lucky")
            {
               _loc55_ = param1.config.attributeV3;
               if(isNaN(param1.config.attributeV1) == false)
               {
                  _loc55_ += param1.config.attributeV1 * this.userVo.alllucky;
               }
               param1.value += _loc55_;
               SimpleTextLog.getIns().log2("lucky 加之前",_loc45_.alllucky,"要加多少=" + _loc55_);
               _loc45_.updatePropertyByBuff(_loc55_,param1.config.attributeT);
               SimpleTextLog.getIns().log2("加之后",_loc45_.alllucky);
            }
            else if(param1.config.attributeT == "guardian")
            {
               _loc55_ = param1.config.attributeV1 * this.userVo.allguardian + param1.config.attributeV3;
               param1.value += _loc55_;
               SimpleTextLog.getIns().log2("guardian 加之前",_loc45_.allguardian,"要加多少=" + _loc55_);
               _loc45_.updatePropertyByBuff(_loc55_,param1.config.attributeT);
               SimpleTextLog.getIns().log2("加之后",_loc45_.allguardian);
            }
            else if(param1.config.attributeT == "toughness")
            {
               _loc55_ = param1.config.attributeV1 * this.userVo.alltoughness + param1.config.attributeV3;
               param1.value += _loc55_;
               _loc4_ = _loc55_;
               if(param1.childrens && param1.childrens.length > 0 && param1.config.stackMax > 0)
               {
                  _loc34_ = 0;
                  while(_loc34_ < param1.childrens.length)
                  {
                     _loc4_ += param1.childrens[_loc34_].config.attributeV1 * this.userVo.alltoughness + param1.childrens[_loc34_].config.attributeV3;
                     _loc34_++;
                  }
               }
               param1.value = _loc4_;
               SimpleTextLog.getIns().log2("toughness 加之前",_loc45_.alltoughness,"要加多少=" + _loc4_);
               _loc45_.updatePropertyByBuff(_loc4_,param1.config.attributeT);
               SimpleTextLog.getIns().log2("加之后",_loc45_.alltoughness);
            }
            else if(param1.config.attributeT == "score")
            {
               _loc55_ = param1.config.attributeV1;
               param1.value += _loc55_;
               BattleModelManager.getIns().levelInfo.addScoreAdd(_loc55_);
            }
            else if(param1.config.attributeT == "skillAdd")
            {
               _loc55_ = param1.config.attributeV3;
               param1.value += _loc55_;
               _loc45_.updatePropertyByBuff(_loc55_,param1.config.attributeT);
            }
            else if(param1.config.attributeT == "lightResist" || param1.config.attributeT == "darkResist" || param1.config.attributeT == "waterResist" || param1.config.attributeT == "fireResist" || param1.config.attributeT == "woodResist" || param1.config.attributeT == "soilResist" || param1.config.attributeT == "windResist" || param1.config.attributeT == "rayResist")
            {
               _loc55_ = param1.config.attributeV3;
               _loc55_ = MathUtils.decimal(_loc55_,2);
               param1.value = _loc55_;
               _loc45_[param1.config.attributeT] += _loc55_;
            }
            else if(param1.config.attributeT == "allResist")
            {
               _loc31_ = 1;
               while(_loc31_ < ResistType.Types.length)
               {
                  _loc55_ = param1.config.attributeV3;
                  _loc55_ = MathUtils.decimal(_loc55_,2);
                  if((param1.replaceRule == 8 || param1.replaceRule == 81) && param1.childrens && param1.childrens.length > 0)
                  {
                     _loc55_ = param1.getAddAttributeV1_3(0);
                  }
                  param1.value = _loc55_;
                  _loc45_.updatePropertyByBuff(_loc55_,ResistType.Types[_loc31_]);
                  _loc31_++;
               }
            }
            else if(param1.config.attributeT == "all")
            {
               if(param1.value == 0)
               {
                  param1.value = {};
                  _loc50_ = ["reHP","hpMax","reMP","mpMax","atk","critical","dodge","phyDef","hit","lucky","guardian","toughness"];
                  _loc32_ = 0;
                  while(_loc32_ < _loc50_.length)
                  {
                     param1.value[_loc50_[_loc32_]] = 0;
                     _loc32_++;
                  }
               }
               _loc55_ = param1.config.attributeV1 * this.userVo.allreHP + param1.config.attributeV3;
               param1.value["reHP"] += _loc55_;
               _loc45_.updatePropertyByBuff(_loc55_,"reHP");
               _loc55_ = param1.config.attributeV1 * this.userVo.allhpMax + param1.config.attributeV3;
               if(_loc55_ > 0)
               {
                  _loc55_ = this.userVo.getHpValue(_loc55_);
               }
               _loc64_ = "hpMax";
               _loc65_ = param1.value[_loc64_] + _loc55_;
               param1.value[_loc64_] = _loc65_;
               _loc30_ = _loc55_;
               if(_loc55_ < 0)
               {
                  _loc30_ = -_loc55_;
                  if(_loc55_ + this.userVo.hp < 0)
                  {
                     _loc30_ -= this.userVo.hp;
                  }
               }
               this.userVo.updateHP(_loc55_,false,"buffall" + param1.config.id);
               if(_loc55_ < 0)
               {
                  GameFrame.battleModelManager.logPetPk(_loc38_,_loc30_);
               }
               _loc45_.updatePropertyByBuff(_loc55_,"hpMax");
               if(param1.config.showValueOnHead)
               {
                  CommandModelManager.showAddHpNumber(this,_loc55_,param1.config.numOffset);
               }
               _loc55_ = param1.config.attributeV1 * this.userVo.allreMP + param1.config.attributeV3;
               param1.value["reMP"] += _loc55_;
               _loc45_.updatePropertyByBuff(_loc55_,"reMP");
               _loc55_ = param1.config.attributeV1 * this.userVo.allmpMax + param1.config.attributeV3;
               param1.value["mpMax"] += _loc55_;
               _loc45_.updatePropertyByBuff(_loc55_,"mpMax");
               _loc55_ = param1.config.attributeV1 * this.userVo.allatk + param1.config.attributeV3;
               param1.value["atk"] += _loc55_;
               _loc45_.updatePropertyByBuff(_loc55_,"atk");
               _loc55_ = param1.config.attributeV1 * this.userVo.allcritical + param1.config.attributeV3;
               param1.value["critical"] += _loc55_;
               _loc45_.updatePropertyByBuff(_loc55_,"critical");
               _loc55_ = param1.config.attributeV1 * this.userVo.alldodge + param1.config.attributeV3;
               param1.value["dodge"] += _loc55_;
               _loc45_.updatePropertyByBuff(_loc55_,"dodge");
               _loc55_ = param1.config.attributeV1 * this.userVo.allphyDef + param1.config.attributeV3;
               param1.value["phyDef"] += _loc55_;
               _loc45_.updatePropertyByBuff(_loc55_,"phyDef");
               _loc55_ = param1.config.attributeV1 * this.userVo.allhit + param1.config.attributeV3;
               param1.value["hit"] += _loc55_;
               _loc45_.updatePropertyByBuff(_loc55_,"hit");
               _loc55_ = param1.config.attributeV3;
               if(isNaN(param1.config.attributeV1) == false)
               {
                  _loc55_ += param1.config.attributeV1 * this.userVo.alllucky;
               }
               _loc64_ = "lucky";
               _loc65_ = param1.value[_loc64_] + _loc55_;
               param1.value[_loc64_] = _loc65_;
               _loc45_.updatePropertyByBuff(_loc55_,"lucky");
               _loc55_ = param1.config.attributeV1 * this.userVo.allguardian + param1.config.attributeV3;
               param1.value["guardian"] += _loc55_;
               _loc45_.updatePropertyByBuff(_loc55_,"guardian");
               _loc55_ = param1.config.attributeV1 * this.userVo.alltoughness + param1.config.attributeV3;
               param1.value["toughness"] += _loc55_;
               _loc45_.updatePropertyByBuff(_loc55_,"toughness");
            }
         }
         else if(param1.config.type == 82 && _loc38_)
         {
            if(param1.config.attributeT == "hp")
            {
               _loc55_ = param1.config.attributeV1 * _loc38_.allhpMax + param1.config.attributeV3;
               if(this.userVo.isQc || this.userVo.isPk || this.userVo.isPvP)
               {
                  if(this.userVo.isPetPk)
                  {
                     _loc55_ *= CommonConfig.petpkReHpMaxQualificationIndex;
                  }
                  else if(this.userVo.isPetBrawl)
                  {
                     _loc55_ *= CommonConfig.petBattleReHpMaxQualificationIndex;
                  }
                  else if(this.userVo.isPvP2)
                  {
                     if(param1.config.isMulPVPreHp)
                     {
                        _loc55_ = param1.config.attributeV1 * _loc38_.allhpMax + param1.config.attributeV3 * CommonConfig.PVP2reHpQualificationIndex;
                     }
                  }
                  else if(this.userVo.isPvP || this.userVo.isQc || this.userVo.isPk)
                  {
                     if(param1.config.isMulPVPreHp)
                     {
                        _loc55_ = param1.config.attributeV1 * _loc38_.allhpMax + param1.config.attributeV3 * CommonConfig.PVPreHpQualificationIndex;
                     }
                  }
                  else
                  {
                     _loc55_ *= CommonConfig.pkHpMaxQualificationIndex;
                  }
               }
               if(_loc55_ > 0)
               {
                  _loc55_ = this.userVo.getHpValue(_loc55_);
               }
               param1.value += _loc55_;
               _loc45_.updatePropertyByBuff(_loc55_,param1.config.attributeT);
               _loc30_ = _loc55_;
               if(_loc55_ < 0)
               {
                  _loc30_ = -_loc55_;
                  if(_loc55_ + this.userVo.hp < 0)
                  {
                     _loc30_ -= this.userVo.hp;
                  }
               }
               this.userVo.updateHP(_loc55_,false,"BuffType.ZU_FU2" + param1.config.id);
               if(_loc55_ < 0)
               {
                  GameFrame.battleModelManager.logPetPk(_loc38_,_loc30_);
               }
               if(param1.config.showValueOnHead)
               {
                  CommandModelManager.showAddHpNumber(this,_loc55_,param1.config.numOffset);
               }
            }
            else if(param1.config.attributeT == "atk")
            {
               _loc12_ = _loc38_.allatk;
               if(param1.otherData && param1.otherData.sendAtk)
               {
                  _loc12_ = Number(param1.otherData.sendAtk);
               }
               _loc55_ = param1.config.attributeV1 * _loc12_ + param1.config.attributeV3;
               param1.value += _loc55_;
               SimpleTextLog.getIns().log2("加之前",_loc45_.allatk,"要加多少=" + _loc55_,"施法者的攻击=" + _loc38_.allatk,"sendAtk=" + _loc12_);
               _loc45_.updatePropertyByBuff(_loc55_,param1.config.attributeT);
               SimpleTextLog.getIns().log2("加之后",_loc45_.allatk);
            }
            else if(param1.config.attributeT == "reHP")
            {
               _loc55_ = param1.config.attributeV1 * _loc38_.allreHP + param1.config.attributeV3;
               if(this.userVo.isQc || this.userVo.isPk || this.userVo.isPvP)
               {
                  if(this.userVo.isPetPk)
                  {
                     _loc55_ *= CommonConfig.petpkHpMaxQualificationIndex;
                  }
                  else if(this.userVo.isPetBrawl)
                  {
                     _loc55_ *= CommonConfig.petBattleHpMaxQualificationIndex;
                  }
                  else if(this.userVo.isPvP2)
                  {
                     if(param1.config.isMulPVPreHp)
                     {
                        _loc55_ *= CommonConfig.PVP2reHpQualificationIndex;
                     }
                  }
                  else if(this.userVo.isPvP || this.userVo.isQc || this.userVo.isPk)
                  {
                     if(param1.config.isMulPVPreHp)
                     {
                        _loc55_ *= CommonConfig.PVPreHpQualificationIndex;
                     }
                  }
                  else
                  {
                     _loc55_ *= CommonConfig.pkHpMaxQualificationIndex;
                  }
               }
               param1.value += _loc55_;
               _loc45_.updatePropertyByBuff(_loc55_,param1.config.attributeT);
            }
            else if(param1.config.attributeT == "hit")
            {
               _loc55_ = param1.config.attributeV1 * _loc38_.hit + param1.config.attributeV3;
               param1.value += _loc55_;
               _loc45_.updatePropertyByBuff(_loc55_,param1.config.attributeT);
            }
            else if(param1.config.attributeT == "toughness")
            {
               _loc55_ = param1.config.attributeV1 * _loc38_.toughness + param1.config.attributeV3;
               SimpleTextLog.getIns().log2("加之前",_loc45_.alltoughness,"要加多少=" + _loc55_,"施法者的toughness=" + _loc38_.toughness,"sendtoughness=" + _loc55_);
               param1.value += _loc55_;
               _loc45_.updatePropertyByBuff(_loc55_,param1.config.attributeT);
               SimpleTextLog.getIns().log2("加之后",_loc45_.alltoughness);
            }
            else if(param1.config.attributeT == "critical")
            {
               _loc55_ = param1.config.attributeV1 * _loc38_.allcritical + param1.config.attributeV3;
               param1.value += _loc55_;
               _loc45_.updatePropertyByBuff(_loc55_,param1.config.attributeT);
            }
            else if(param1.config.attributeT == "lucky")
            {
               _loc55_ = param1.config.attributeV1 * _loc38_.lucky + param1.config.attributeV3;
               param1.value += _loc55_;
               _loc45_.updatePropertyByBuff(_loc55_,param1.config.attributeT);
            }
         }
         else if(param1.config.type == 821 && _loc38_)
         {
            if(_loc38_ && _loc38_ is PetUserVO && PetUserVO(_loc38_).isInHeti)
            {
               _loc38_ = PetUserVO(_loc38_).petUserVo;
            }
            if(param1.config.attributeT == "hp")
            {
               _loc55_ = param1.config.attributeV1 * _loc38_.allhpMax + param1.config.attributeV3;
               if(this.userVo.isQc || this.userVo.isPk || this.userVo.isPvP)
               {
                  if(this.userVo.isPetPk)
                  {
                     _loc55_ *= CommonConfig.petpkReHpMaxQualificationIndex;
                  }
                  else if(this.userVo.isPetBrawl)
                  {
                     _loc55_ *= CommonConfig.petBattleReHpMaxQualificationIndex;
                  }
                  else if(this.userVo.isPvP2)
                  {
                     if(param1.config.isMulPVPreHp)
                     {
                        _loc55_ = param1.config.attributeV1 * _loc38_.allhpMax + param1.config.attributeV3 * CommonConfig.PVP2reHpQualificationIndex;
                     }
                  }
                  else if(this.userVo.isPvP || this.userVo.isQc || this.userVo.isPk)
                  {
                     if(param1.config.isMulPVPreHp)
                     {
                        _loc55_ = param1.config.attributeV1 * _loc38_.allhpMax + param1.config.attributeV3 * CommonConfig.PVPreHpQualificationIndex;
                     }
                  }
                  else
                  {
                     _loc55_ *= CommonConfig.pkHpMaxQualificationIndex;
                  }
               }
               if(_loc55_ > 0)
               {
                  _loc55_ = this.userVo.getHpValue(_loc55_);
               }
               param1.value += _loc55_;
               _loc45_.updatePropertyByBuff(_loc55_,param1.config.attributeT);
               _loc30_ = _loc55_;
               if(_loc55_ < 0)
               {
                  _loc30_ = -_loc55_;
                  if(_loc55_ + this.userVo.hp < 0)
                  {
                     _loc30_ -= this.userVo.hp;
                  }
               }
               this.userVo.updateHP(_loc55_,false,"BuffType.ZU_FU2" + param1.config.id);
               if(_loc55_ < 0)
               {
                  GameFrame.battleModelManager.logPetPk(_loc38_,_loc30_);
               }
               if(param1.config.showValueOnHead)
               {
                  CommandModelManager.showAddHpNumber(this,_loc55_,param1.config.numOffset);
               }
            }
            else if(param1.config.attributeT == "atk")
            {
               _loc12_ = _loc38_.allatk;
               if(param1.otherData && param1.otherData.sendAtk)
               {
                  _loc12_ = Number(param1.otherData.sendAtk);
               }
               _loc55_ = param1.config.attributeV1 * _loc12_ + param1.config.attributeV3;
               param1.value += _loc55_;
               SimpleTextLog.getIns().log2("加之前",_loc45_.allatk,"要加多少=" + _loc55_,"施法者的攻击=" + _loc38_.allatk,"sendAtk=" + _loc12_);
               _loc45_.updatePropertyByBuff(_loc55_,param1.config.attributeT);
               SimpleTextLog.getIns().log2("加之后",_loc45_.allatk);
            }
            else if(param1.config.attributeT == "reHP")
            {
               _loc55_ = param1.config.attributeV1 * _loc38_.allreHP + param1.config.attributeV3;
               if(this.userVo.isQc || this.userVo.isPk || this.userVo.isPvP)
               {
                  if(this.userVo.isPetPk)
                  {
                     _loc55_ *= CommonConfig.petpkHpMaxQualificationIndex;
                  }
                  else if(this.userVo.isPetBrawl)
                  {
                     _loc55_ *= CommonConfig.petBattleHpMaxQualificationIndex;
                  }
                  else if(this.userVo.isPvP2)
                  {
                     if(param1.config.isMulPVPreHp)
                     {
                        _loc55_ *= CommonConfig.PVP2reHpQualificationIndex;
                     }
                  }
                  else if(this.userVo.isPvP || this.userVo.isQc || this.userVo.isPk)
                  {
                     if(param1.config.isMulPVPreHp)
                     {
                        _loc55_ *= CommonConfig.PVPreHpQualificationIndex;
                     }
                  }
                  else
                  {
                     _loc55_ *= CommonConfig.pkHpMaxQualificationIndex;
                  }
               }
               param1.value += _loc55_;
               _loc45_.updatePropertyByBuff(_loc55_,param1.config.attributeT);
            }
            else if(param1.config.attributeT == "hit")
            {
               _loc55_ = param1.config.attributeV1 * _loc38_.hit + param1.config.attributeV3;
               param1.value += _loc55_;
               _loc45_.updatePropertyByBuff(_loc55_,param1.config.attributeT);
            }
            else if(param1.config.attributeT == "toughness")
            {
               _loc55_ = param1.config.attributeV1 * _loc38_.toughness + param1.config.attributeV3;
               SimpleTextLog.getIns().log2("加之前",_loc45_.alltoughness,"要加多少=" + _loc55_,"施法者的toughness=" + _loc38_.toughness,"sendtoughness=" + _loc55_);
               param1.value += _loc55_;
               _loc45_.updatePropertyByBuff(_loc55_,param1.config.attributeT);
               SimpleTextLog.getIns().log2("加之后",_loc45_.alltoughness);
            }
            else if(param1.config.attributeT == "critical")
            {
               _loc55_ = param1.config.attributeV1 * _loc38_.allcritical + param1.config.attributeV3;
               param1.value += _loc55_;
               _loc45_.updatePropertyByBuff(_loc55_,param1.config.attributeT);
            }
            else if(param1.config.attributeT == "lucky")
            {
               _loc55_ = param1.config.attributeV1 * _loc38_.lucky + param1.config.attributeV3;
               param1.value += _loc55_;
               _loc45_.updatePropertyByBuff(_loc55_,param1.config.attributeT);
            }
            else if(param1.config.attributeT == "phyDef")
            {
               _loc14_ = _loc38_.phyDef;
               _loc55_ = param1.config.attributeV1 * _loc14_ + param1.config.attributeV3;
               param1.value += _loc55_;
               SimpleTextLog.getIns().log2("加之前",_loc45_.allphyDef,"要加多少=" + _loc55_,"施法者的phyDef=" + _loc38_.phyDef,"sendphyDef=" + _loc14_);
               _loc45_.updatePropertyByBuff(_loc55_,param1.config.attributeT);
               SimpleTextLog.getIns().log2("加之后",_loc45_.allphyDef);
            }
         }
         else if(param1.config.type == 5)
         {
            if(param1.config.attributeT == "hp")
            {
               if(isNaN(param1.config.attributeV3))
               {
                  param1.config.attributeV3 = 0;
               }
               _loc55_ = param1.config.attributeV1 * _loc45_.allhpMax + param1.config.attributeV2 * _loc45_.allatk + param1.config.attributeV3;
               SimpleTextLog.getIns().log3(QCOnServerFrame.cliCurrFrame,"CHI_XI_SHANG_HAI",_loc55_,param1.config.attributeV1,_loc45_.allhpMax,param1.config.attributeV2,_loc45_.allatk,param1.config.attributeV3);
               if(this.userVo.isQc || this.userVo.isPk || this.userVo.isPvP)
               {
                  if(this.userVo.isPetPk)
                  {
                     _loc55_ *= CommonConfig.petpkHpMaxQualificationIndex;
                  }
                  else if(this.userVo.isPetBrawl)
                  {
                     _loc55_ *= CommonConfig.petBattleHpMaxQualificationIndex;
                  }
                  else if(this.userVo.isPvP2)
                  {
                     if(param1.config.isMulPVPreHp)
                     {
                        _loc55_ *= CommonConfig.PVP2reHpQualificationIndex;
                     }
                  }
                  else if(this.userVo.isPvP || this.userVo.isQc || this.userVo.isPk)
                  {
                     if(param1.config.isMulPVPreHp)
                     {
                        _loc55_ *= CommonConfig.PVPreHpQualificationIndex;
                     }
                  }
                  else
                  {
                     _loc55_ *= CommonConfig.pkHpMaxQualificationIndex;
                  }
               }
               _loc55_ = int(_loc55_);
               if(_loc55_ > 0)
               {
                  _loc55_ = this.userVo.getHpValue(_loc55_);
               }
               param1.value += _loc55_;
               _loc30_ = _loc55_;
               if(_loc55_ < 0)
               {
                  _loc30_ = -_loc55_;
                  if(_loc55_ + this.userVo.hp < 0)
                  {
                     _loc30_ -= this.userVo.hp;
                  }
               }
               if(this.userVo.isWorldBoss == true && _loc55_ < 0)
               {
                  if(_loc58_ && _loc58_.userVo == this.userVo)
                  {
                     ApplicationFacade.getInstance().sendNotification("CMD_WORLD_BODD_SEND_DAMGE",{"damage":_loc55_});
                  }
               }
               this.userVo.updateHP(_loc55_,false,"CHI_XI_SHANG_HAI" + param1.config.id);
               SimpleTextLog.getIns().log3(QCOnServerFrame.cliCurrFrame,"CHI_XI_SHANG_HAI",_loc55_);
               if(_loc55_ < 0)
               {
                  GameFrame.battleModelManager.logPetPk(_loc38_,_loc30_);
               }
               if(param1.config.showValueOnHead)
               {
                  CommandModelManager.showAddHpNumber(this,_loc55_,param1.config.numOffset);
               }
               if(this.userVo.isPvP || this.userVo.isQc)
               {
                  if(_loc55_ < 0)
                  {
                     _loc15_ = Math.abs(_loc55_) / this.userVo.hpMax * CommonConfig.PvpHpProtect * CommonConfig.PvpBuffHpProtectRatio * param1.config.pvpBuffHpProtectRatio;
                     this.userVo.nowProScore += _loc15_;
                     if(_loc15_ > 0)
                     {
                        this.CheckProtect(null);
                        if(this.userVo.nowProScore == 0)
                        {
                           this.userVo.lastHurtedTime = GameFrame.time;
                        }
                     }
                  }
               }
            }
            else if(param1.config.attributeT == "mp")
            {
               _loc55_ = param1.config.attributeV1 * _loc45_.allmpMax + param1.config.attributeV2 * _loc45_.allatk + param1.config.attributeV3;
               param1.value += _loc55_;
               this.userVo.updateMp(_loc55_,false,"buff" + param1.config.id);
               if(param1.config.showValueOnHead)
               {
                  if(this.isHide == false && this.userVo.isMe == false || this.userVo.isMe)
                  {
                     CommandModelManager.showAddMpNumber(this,_loc55_,param1.config.numOffset);
                  }
               }
            }
            else if(param1.config.attributeT == "power")
            {
               _loc55_ = param1.config.attributeV3;
               UserVO(this.userVo).UpdatePower(_loc55_);
            }
         }
         else if(param1.config.type == 133)
         {
            if(param1.config.attributeT == "hp")
            {
               if(isNaN(param1.config.attributeV3))
               {
                  param1.config.attributeV3 = 0;
               }
               _loc55_ = param1.attributeV11 * _loc45_.allhpMax + param1.config.attributeV2 * _loc45_.allatk + param1.config.attributeV3;
               SimpleTextLog.getIns().log2(QCOnServerFrame.cliCurrFrame,"CHI_XI_SHANG_HAI3__",_loc55_,param1.attributeV11,_loc45_.allhpMax,param1.config.attributeV2,_loc45_.allatk,param1.config.attributeV3);
               if(this.userVo.isQc || this.userVo.isPk || this.userVo.isPvP)
               {
                  if(this.userVo.isPetPk)
                  {
                     _loc55_ *= CommonConfig.petpkHpMaxQualificationIndex;
                  }
                  else if(this.userVo.isPetBrawl)
                  {
                     _loc55_ *= CommonConfig.petBattleHpMaxQualificationIndex;
                  }
                  else if(this.userVo.isPvP2)
                  {
                     if(param1.config.isMulPVPreHp)
                     {
                        _loc55_ *= CommonConfig.PVP2reHpQualificationIndex;
                     }
                  }
                  else if(this.userVo.isPvP || this.userVo.isQc || this.userVo.isPk)
                  {
                     if(param1.config.isMulPVPreHp)
                     {
                        _loc55_ *= CommonConfig.PVPreHpQualificationIndex;
                     }
                  }
                  else
                  {
                     _loc55_ *= CommonConfig.pkHpMaxQualificationIndex;
                  }
               }
               _loc55_ = int(_loc55_);
               if(_loc55_ > 0)
               {
                  _loc55_ = this.userVo.getHpValue(_loc55_);
               }
               param1.value += _loc55_;
               _loc30_ = _loc55_;
               if(_loc55_ < 0)
               {
                  _loc30_ = -_loc55_;
                  if(_loc55_ + this.userVo.hp < 0)
                  {
                     _loc30_ -= this.userVo.hp;
                  }
               }
               if(this.userVo.isWorldBoss == true && _loc55_ < 0)
               {
                  if(_loc58_ && _loc58_.userVo == this.userVo)
                  {
                     ApplicationFacade.getInstance().sendNotification("CMD_WORLD_BODD_SEND_DAMGE",{"damage":_loc55_});
                  }
               }
               this.userVo.updateHP(_loc55_,false,"CHI_XI_SHANG_HAI" + param1.config.id);
               SimpleTextLog.getIns().log3(QCOnServerFrame.cliCurrFrame,"CHI_XI_SHANG_HAI",_loc55_);
               if(_loc55_ < 0)
               {
                  GameFrame.battleModelManager.logPetPk(_loc38_,_loc30_);
               }
               if(param1.config.showValueOnHead)
               {
                  CommandModelManager.showAddHpNumber(this,_loc55_,param1.config.numOffset);
               }
               if(this.userVo.isPvP || this.userVo.isQc)
               {
                  if(_loc55_ < 0)
                  {
                     _loc15_ = Math.abs(_loc55_) / this.userVo.hpMax * CommonConfig.PvpHpProtect * CommonConfig.PvpBuffHpProtectRatio * param1.config.pvpBuffHpProtectRatio;
                     this.userVo.nowProScore += _loc15_;
                     if(_loc15_ > 0)
                     {
                        this.CheckProtect(null);
                        if(this.userVo.nowProScore == 0)
                        {
                           this.userVo.lastHurtedTime = GameFrame.time;
                        }
                     }
                  }
               }
            }
         }
         else if(param1.config.type == 11)
         {
            if(this.manConfig && RoleConfigVO(manConfig).isMigration == false)
            {
               return;
            }
            if(_loc41_)
            {
            }
            _loc57_ = new Vector2D();
            _loc13_ = 1;
            _loc58_ = param1.sendEntity as CharEntity;
            if(_loc58_)
            {
               _loc57_ = _loc58_.GetPosition().clone();
               _loc13_ = _loc58_.GetDirection().x;
            }
            if(!_loc58_ && param1.sendEntity is GameObject)
            {
               _loc57_ = GameObject(param1.sendEntity).Position.clone();
               _loc13_ = int(GameObject(param1.sendEntity).DirectionX);
            }
            _loc41_ = new AttackInfoVO(new Vector2D(_loc57_.x,_loc57_.y),null,0,0,null,null);
            _loc3_ = Vector2D.weak(param1.config.offset.x * _loc13_ + _loc41_.attPos.x,param1.config.offset.y + _loc41_.attPos.y);
            _loc33_ = new XiYingEffect(this,_loc3_,param1.config.attributeV1,param1,param1.config.totalTime);
            _loc33_.Awake();
         }
         else if(param1.config.type == 17)
         {
            if(this.manConfig && RoleConfigVO(manConfig).isMigration == false)
            {
               return;
            }
            if(_loc41_)
            {
            }
            _loc43_ = param1.attPos;
            _loc13_ = 1;
            if(param1.sendEntity is CharEntity)
            {
               if(!_loc43_)
               {
                  _loc43_ = new Vector2D(CharEntity(param1.sendEntity).GetPosition().x,CharEntity(param1.sendEntity).GetPosition().y);
               }
               _loc13_ = int(CharEntity(param1.sendEntity).GetDirection().x);
            }
            else if(param1.sendEntity is GameObject)
            {
               if(!_loc43_)
               {
                  _loc43_ = new Vector2D(GameObject(param1.sendEntity).Position.x,GameObject(param1.sendEntity).Position.y);
               }
               _loc13_ = int(GameObject(param1.sendEntity).DirectionX);
            }
            _loc41_ = new AttackInfoVO(_loc43_,null,0,0,null,null);
            _loc3_ = Vector2D.weak(param1.config.offset.x * _loc13_ + _loc41_.attPos.x,param1.config.offset.y + _loc41_.attPos.y);
            _loc33_ = new XiYingEffect(this,_loc3_,param1.config.attributeV1,param1,param1.config.totalTime);
            _loc33_.Awake();
         }
         else if(param1.config.type == 21)
         {
            _loc5_ = _loc55_ = param1.config.attributeV1;
            if(param1.childrens && param1.childrens.length > 0)
            {
               _loc34_ = 0;
               while(_loc34_ < param1.childrens.length)
               {
                  if(param1.childrens[_loc34_].config.type == 21)
                  {
                     _loc5_ += param1.childrens[_loc34_].config.attributeV1;
                  }
                  _loc34_++;
               }
            }
            if(_loc45_.getBuffProperty(param1.config.attributeT) + _loc5_ < -1)
            {
               _loc5_ = -1 - _loc45_.getBuffProperty(param1.config.attributeT);
            }
            param1.value += _loc5_;
            _loc45_.updatePropertyByBuff(_loc5_,param1.config.attributeT);
            _loc59_ = this;
         }
         else if(param1.config.type == 23)
         {
            _loc4_ = param1.attributeV3;
            if(param1.childrens && param1.childrens.length > 0)
            {
               _loc34_ = 0;
               while(_loc34_ < param1.childrens.length)
               {
                  if(param1.childrens[_loc34_].config.type == 23)
                  {
                     _loc4_ += param1.childrens[_loc34_].config.attributeV3;
                  }
                  _loc34_++;
               }
            }
            _loc4_ = MathUtils.decimal(_loc4_,2);
            param1.value = _loc4_;
            _loc45_.updatePropertyByBuff(_loc4_,"atkDmgRate");
         }
         else if(param1.config.type != 81)
         {
            if(param1.config.type == 49)
            {
               _loc29_ = SkillModelManager.getIns().getSkillConfigVOByID(param1.config.attributeV3);
               releaseSKillByBuff(_loc29_);
            }
            else if(param1.config.type == 50)
            {
               if(param1.config.attributeV1 != -1)
               {
                  new ColorTransformAnimation(param1.config.attributeV1,this.gameObject,param1);
               }
            }
            else if(param1.config.type == 501)
            {
               ++this._grayFilterCount;
               _loc37_ = new FilterVO("grayFilterBuff",Filter.grayFilter);
               if(!this._filters.has(_loc37_))
               {
                  this._filters.push(_loc37_);
                  this._animator.Display.filters = this._filters.filters;
               }
            }
            else if(param1.config.type == 51 || param1.config.type == 511)
            {
               _loc48_ = param1;
               if(this._colorTransformEffect && this._colorTransformEffect.deleted)
               {
                  this._colorTransformEffect = null;
               }
               if(!this._colorTransformEffect)
               {
                  this._colorTransformEffect = new ColorTransformEffect(0,0.5,this.gameObject,_loc48_,this.userVo as UserVO);
               }
               else if(this._colorTransformEffect.getTime() < _loc48_.totalTime)
               {
                  this._colorTransformEffect.Destroy();
                  this._colorTransformEffect = new ColorTransformEffect(0,0.5,this.gameObject,_loc48_,this.userVo as UserVO);
               }
            }
            else if(param1.config.type == 7)
            {
               _loc55_ = param1.config.attributeV3;
               param1.value += _loc55_;
               _loc45_.updateXP(_loc55_);
            }
            else if(param1.config.type == 67)
            {
               _loc55_ = param1.config.attributeV1;
               param1.value += _loc55_;
               _loc45_.updateXP(_loc55_);
               _loc45_.updatePropertyByBuff(_loc55_,"xpRatio");
            }
            else if(param1.config.type == 52)
            {
               _loc55_ = param1.config.attributeV3;
               param1.value += _loc55_;
               _loc45_.updatePropertyByBuff(_loc55_,"fixedDodgeRate");
            }
            else if(param1.config.type == 521)
            {
               _loc55_ = param1.config.attributeV3;
               param1.value += _loc55_;
               _loc45_.updatePropertyByBuff(_loc55_,"hitPercent");
            }
            else if(param1.config.type == 53)
            {
               if(this.gameObject)
               {
                  this.gameObject.Display.visible = false;
               }
            }
            else if(param1.config.type == 55)
            {
               this.buff_protect_scoreArr.push(param1);
            }
            else if(param1.config.type == 56)
            {
               this.buff_protect_score_attack = param1;
            }
            else if(param1.config.type == 58)
            {
               if(!_loc38_ && param1.sendEntity is GameObject)
               {
                  _loc19_ = param1.sendEntity as GameObject;
                  if(_loc19_.parentGameObject)
                  {
                     _loc19_ = _loc19_.parentGameObject;
                  }
                  _loc20_ = _loc19_.getComponent(ManEntity) as ManEntity;
                  if(_loc20_)
                  {
                     _loc38_ = _loc20_.userVo;
                  }
               }
               if(_loc38_ && _loc45_)
               {
                  _loc55_ = param1.config.attributeV1 * _loc38_.allatk;
                  _loc55_ *= -1;
                  if(_loc55_ > 0)
                  {
                     _loc55_ = this.userVo.getHpValue(_loc55_);
                  }
                  _loc30_ = _loc55_;
                  if(_loc55_ < 0)
                  {
                     _loc30_ = -_loc55_;
                     if(_loc55_ + _loc45_.hp < 0)
                     {
                        _loc30_ -= _loc45_.hp;
                     }
                  }
                  _loc45_.updateHP(_loc55_,false,"BuffType.XI_XUE2" + param1.config.id);
                  if(_loc55_ < 0)
                  {
                     GameFrame.battleModelManager.logPetPk(_loc38_,_loc30_);
                  }
                  _loc26_ = param1.config.attributeV2 * _loc38_.allhpMax + param1.config.attributeV3;
                  if(_loc26_ > 0)
                  {
                     _loc26_ = this.userVo.getHpValue(_loc26_);
                  }
                  _loc30_ = _loc26_;
                  if(_loc26_ < 0)
                  {
                     _loc30_ = -_loc26_;
                     if(_loc26_ + _loc45_.hp < 0)
                     {
                        _loc30_ -= _loc45_.hp;
                     }
                  }
                  _loc38_.updateHP(_loc26_,false,"BuffType.XI_XUE2" + param1.config.id);
                  if(_loc26_ < 0)
                  {
                     GameFrame.battleModelManager.logPetPk(_loc45_,_loc30_);
                  }
                  if(param1.config.showValueOnHead)
                  {
                     CommandModelManager.showAddHpNumber(_loc20_ ? _loc20_ : param1.sendEntity as CharEntity,_loc26_,param1.config.numOffset);
                     CommandModelManager.showAddHpNumber(param1.receiveEntity as CharEntity,_loc55_,param1.config.numOffset);
                  }
                  if(param1.config.showValueOnHead)
                  {
                  }
               }
            }
            else if(param1.config.type != 59)
            {
               if(param1.config.type == 60)
               {
                  _loc55_ = param1.config.attributeV3 * (1 + _loc45_.hp / _loc45_.allhpMax * param1.config.attributeV2);
                  if(this.userVo.isQc || this.userVo.isPk || this.userVo.isPvP)
                  {
                     if(this.userVo.isPetPk)
                     {
                        _loc55_ *= CommonConfig.petpkHpMaxQualificationIndex;
                     }
                     else if(this.userVo.isPetBrawl)
                     {
                        _loc55_ *= CommonConfig.petBattleHpMaxQualificationIndex;
                     }
                     else if(this.userVo.isPvP2)
                     {
                        if(param1.config.isMulPVPreHp)
                        {
                           _loc55_ *= CommonConfig.PVP2reHpQualificationIndex;
                        }
                     }
                     else if(this.userVo.isPvP || this.userVo.isQc || this.userVo.isPk)
                     {
                        if(param1.config.isMulPVPreHp)
                        {
                           _loc55_ *= CommonConfig.PVPreHpQualificationIndex;
                        }
                     }
                     else
                     {
                        _loc55_ *= CommonConfig.pkHpMaxQualificationIndex;
                     }
                  }
                  if(_loc55_ > 0)
                  {
                     _loc55_ = this.userVo.getHpValue(_loc55_);
                  }
                  _loc30_ = _loc55_;
                  if(_loc55_ < 0)
                  {
                     _loc30_ = -_loc55_;
                     if(_loc55_ + _loc45_.hp < 0)
                     {
                        _loc30_ -= _loc45_.hp;
                     }
                  }
                  _loc45_.updateHP(_loc55_,false,"BuffType.CREATE_BUFF_FROM_BUFF" + param1.config.id);
                  if(_loc55_ < 0)
                  {
                     GameFrame.battleModelManager.logPetPk(_loc38_,_loc30_);
                  }
                  if(param1.config.showValueOnHead)
                  {
                     CommandModelManager.showAddHpNumber(param1.receiveEntity as CharEntity,_loc55_,param1.config.numOffset);
                  }
               }
               else if(param1.config.type == 61)
               {
                  _loc55_ = param1.config.attributeV3 * (1 + _loc45_.hp / _loc45_.allhpMax * param1.config.attributeV2);
                  _loc55_ = MathUtils.decimal(_loc55_,2);
                  param1.value = _loc55_;
                  _loc45_.updatePropertyByBuff(_loc55_,param1.config.attributeT);
               }
               else if(param1.config.type == 110)
               {
                  _loc55_ = param1.config.attributeV3 * (1 - _loc45_.hp / _loc45_.allhpMax * param1.config.attributeV2);
                  _loc55_ = MathUtils.decimal(_loc55_,2);
                  param1.value = _loc55_;
                  _loc45_.updatePropertyByBuff(_loc55_,param1.config.attributeT);
               }
               else if(param1.config.type == 62)
               {
                  _loc55_ = param1.config.attributeV1 * _loc45_.hp;
                  _loc55_ = MathUtils.decimal(_loc55_,2);
                  if(_loc55_ > 0)
                  {
                     _loc55_ = this.userVo.getHpValue(_loc55_);
                  }
                  _loc30_ = _loc55_;
                  if(_loc55_ < 0)
                  {
                     _loc30_ = -_loc55_;
                     if(_loc55_ + _loc45_.hp < 0)
                     {
                        _loc30_ = _loc55_ - _loc45_.hp;
                     }
                  }
                  _loc45_.updateHP(_loc55_,false,"BuffType.ADD_HP1" + param1.config.id);
                  if(_loc55_ < 0)
                  {
                     GameFrame.battleModelManager.logPetPk(_loc38_,_loc30_);
                  }
                  if(param1.config.showValueOnHead)
                  {
                     CommandModelManager.showAddHpNumber(param1.receiveEntity as CharEntity,_loc55_,param1.config.numOffset);
                  }
               }
               else if(param1.config.type == 63)
               {
                  _buff_pan_shi = param1;
                  _loc55_ = this.userVo.allhpMax / param1.config.attributeV3;
                  _loc55_ = int(_loc55_);
                  param1.value = _loc55_;
                  if(GameData.isRelease == false)
                  {
                     SimpleTextLog.getIns().log2("BuffType.PAN_SHI v+=" + _loc55_,this.userVo.allhpMax,param1.config.attributeV3);
                  }
                  _loc45_.updatePropertyByBuff(_loc55_,param1.config.attributeT);
               }
               else if(param1.config.type == 64)
               {
                  this._buff_no_jump.push(param1);
               }
               else if(param1.config.type == 65)
               {
                  this._buff_reverse_keys.push(param1);
               }
               else if(param1.config.type == 66)
               {
                  BuffManager.getIns().createBuffs(param1.config.attributeV3,this,null);
               }
               else if(param1.config.type == 68)
               {
                  _loc55_ = param1.config.attributeV1;
                  param1.value += _loc55_;
                  this._buff_skill_consume_mp.push(param1);
               }
               else if(param1.config.type == 69)
               {
                  _loc55_ = param1.config.attributeV1;
                  param1.value += _loc55_;
                  this._buff_skill_cd.push(param1);
                  for each(_loc21_ in this.userVo.configVo.skills)
                  {
                     if(param1.config.validSkills && param1.config.validSkills.length > 0)
                     {
                        if(param1.config.validSkills.indexOf(String(_loc21_.id)) > -1)
                        {
                           addSkillCd(_loc21_,param1.value);
                        }
                     }
                     else
                     {
                        addSkillCd(_loc21_,param1.value);
                     }
                  }
               }
               else if(param1.config.type == 70)
               {
                  _loc55_ = param1.config.attributeV1;
                  param1.value += _loc55_;
                  _loc45_.updatePropertyByBuff(param1.value,"jumpForce");
               }
               else if(param1.config.type == 71)
               {
                  _loc55_ = param1.config.attributeV3;
                  param1.value += _loc55_;
                  _loc45_.updatePropertyByBuff(param1.value,"jumpNum");
               }
               else if(param1.config.type == 72)
               {
                  _loc55_ = param1.config.attributeV1;
                  param1.value += _loc55_;
                  _skillDefaultBuff.push(param1);
                  param1.data = [];
                  _loc18_ = [];
                  if(param1.config.validSkills && param1.config.validSkills.length > 0)
                  {
                     _loc18_ = param1.config.validSkills.concat();
                  }
                  for each(_loc21_ in this.userVo.configVo.skills)
                  {
                     if(param1.config.validSkills && param1.config.validSkills.length > 0)
                     {
                        if(param1.config.validSkills.indexOf(String(_loc21_.id)) > -1)
                        {
                           addSkillDefault(_loc21_,param1.value);
                           param1.data.push(_loc21_);
                           _loc61_ = _loc18_.indexOf(_loc21_.id);
                           if(_loc61_ > -1)
                           {
                              _loc18_.splice(_loc61_,1);
                           }
                        }
                     }
                     else
                     {
                        addSkillDefault(_loc21_,param1.value);
                     }
                  }
                  if(_loc18_.length > 0)
                  {
                     _loc52_ = 0;
                     while(_loc52_ < _loc18_.length)
                     {
                        _loc21_ = this.getSkillById(_loc18_[_loc52_]);
                        if(_loc21_)
                        {
                           addSkillDefault(_loc21_,param1.value);
                           param1.data.push(_loc21_);
                        }
                        _loc52_++;
                     }
                  }
               }
               else if(param1.config.type == 73)
               {
                  _loc55_ = param1.config.attributeV3;
                  param1.value += _loc55_;
                  this._buff_damage_to_mp.push(param1);
               }
               else if(param1.config.type == 102)
               {
                  this._buff_damage_to_hp.push(param1);
               }
               else if(param1.config.type == 104)
               {
                  this._buff_hurt_damage_to_trigger_dm.push(param1);
               }
               else if(param1.config.type == 18)
               {
                  this._buff_gailvs.push(param1);
               }
               else if(param1.config.type == 112)
               {
                  this._buff_stackSettles.push(param1);
               }
               else if(param1.config.type == 97)
               {
                  this._buff_hitManAddBuffs.push(param1);
               }
               else if(param1.config.type == 34)
               {
                  _loc55_ = param1.config.attributeV3;
                  param1.value += _loc55_;
                  for each(_loc21_ in this.userVo.configVo.skills)
                  {
                     if(param1.config.validSkills && param1.config.validSkills.length > 0)
                     {
                        if(param1.config.validSkills.indexOf(String(_loc21_.id)) > -1)
                        {
                           addSkillLevel(_loc21_,param1);
                           if(_loc21_.subs && _loc21_.subs.length > 0)
                           {
                              _loc53_ = 0;
                              while(_loc53_ < _loc21_.subs.length)
                              {
                                 addSkillLevel(_loc21_.subs[_loc53_],param1);
                                 _loc53_++;
                              }
                           }
                        }
                     }
                     else
                     {
                        addSkillLevel(_loc21_,param1);
                        if(_loc21_.subs && _loc21_.subs.length > 0)
                        {
                           _loc53_ = 0;
                           while(_loc53_ < _loc21_.subs.length)
                           {
                              addSkillLevel(_loc21_.subs[_loc53_],param1);
                              _loc53_++;
                           }
                        }
                     }
                  }
               }
               else if(param1.config.type == 96)
               {
                  _loc55_ = param1.config.attributeV3;
                  param1.value = {};
                  for each(_loc21_ in this.userVo.configVo.skills)
                  {
                     if(param1.config.validSkills && param1.config.validSkills.length > 0)
                     {
                        if(param1.config.validSkills.indexOf(String(_loc21_.id)) > -1)
                        {
                           param1.value[String(_loc21_.id)] = _loc55_;
                           addSkillBuffLevel(_loc21_,param1);
                           if(_loc21_.subs && _loc21_.subs.length > 0)
                           {
                              _loc53_ = 0;
                              while(_loc53_ < _loc21_.subs.length)
                              {
                                 param1.value[String(_loc21_.subs[_loc53_].id)] = _loc55_;
                                 addSkillBuffLevel(_loc21_.subs[_loc53_],param1);
                                 _loc53_++;
                              }
                           }
                        }
                     }
                     else
                     {
                        param1.value[String(_loc21_.id)] = _loc55_;
                        addSkillBuffLevel(_loc21_,param1);
                        if(_loc21_.subs && _loc21_.subs.length > 0)
                        {
                           _loc53_ = 0;
                           while(_loc53_ < _loc21_.subs.length)
                           {
                              param1.value[String(_loc21_.subs[_loc53_].id)] = _loc55_;
                              addSkillBuffLevel(_loc21_.subs[_loc53_],param1);
                              _loc53_++;
                           }
                        }
                     }
                  }
               }
               else if(param1.config.type == 74)
               {
                  if(param1.config.attributeT == "hp")
                  {
                     if(!_loc38_)
                     {
                        if(param1.sendEntity is GameObject)
                        {
                           _loc36_ = GameObject(param1.sendEntity).parentGameObject;
                           if(_loc36_)
                           {
                              _loc60_ = _loc36_.getComponent(CharEntity) as CharEntity;
                              if(_loc60_)
                              {
                                 _loc38_ = _loc60_.userVo;
                              }
                           }
                        }
                     }
                     _loc6_ = _loc38_.allhpMax;
                     if(isNaN(_loc6_))
                     {
                        _loc6_ = 0;
                     }
                     _loc22_ = 0;
                     _loc55_ = param1.config.attributeV1 * _loc6_ + param1.config.attributeV2 * _loc38_.allatk + param1.config.attributeV3;
                     if(param1.childrens && param1.childrens.length > 0)
                     {
                        _loc22_ = int(param1.childrens.length);
                        _loc55_ *= param1.childrens.length;
                     }
                     if(this.userVo.isQc || this.userVo.isPk || this.userVo.isPvP)
                     {
                        if(this.userVo.isPetPk)
                        {
                           if(param1.config.isMulPVPreHp)
                           {
                              _loc55_ *= CommonConfig.petpkHpMaxQualificationIndex;
                           }
                        }
                        else if(this.userVo.isPetBrawl)
                        {
                           if(param1.config.isMulPVPreHp)
                           {
                              _loc55_ *= CommonConfig.petBattleHpMaxQualificationIndex;
                           }
                        }
                        else if(this.userVo.isPvP2)
                        {
                           if(param1.config.isMulPVPreHp)
                           {
                              _loc55_ *= CommonConfig.PVP2reHpQualificationIndex;
                           }
                        }
                        else if(this.userVo.isPvP || this.userVo.isQc || this.userVo.isPk)
                        {
                           if(param1.config.isMulPVPreHp)
                           {
                              _loc55_ *= CommonConfig.PVPreHpQualificationIndex;
                           }
                        }
                        else
                        {
                           _loc55_ *= CommonConfig.pkHpMaxQualificationIndex;
                        }
                     }
                     if(param1.sendEntity as WJ)
                     {
                        _loc55_ += WJ(param1.sendEntity).getDu74AddByPassive(_loc22_);
                        _loc55_ *= WJ(param1.sendEntity).getDu74Add();
                     }
                     if(_loc55_ > 0)
                     {
                        _loc55_ = this.userVo.getHpValue(_loc55_);
                     }
                     param1.value += _loc55_;
                     _loc30_ = _loc55_;
                     if(_loc55_ < 0)
                     {
                        _loc30_ = -_loc55_;
                        if(_loc55_ + this.userVo.hp < 0)
                        {
                           _loc30_ -= this.userVo.hp;
                        }
                     }
                     this.userVo.updateHP(_loc55_,false,"BuffType.CHI_XI_SHANG_HAI2" + param1.config.id);
                     if(_loc55_ < 0)
                     {
                        GameFrame.battleModelManager.logPetPk(_loc38_,_loc30_);
                     }
                     if(this.userVo.isWorldBoss == true && _loc55_ < 0)
                     {
                        if(_loc38_ && _loc38_.isMe)
                        {
                           ApplicationFacade.getInstance().sendNotification("CMD_WORLD_BODD_SEND_DAMGE",{"damage":-_loc55_});
                        }
                     }
                     if(param1.config.showValueOnHead)
                     {
                        CommandModelManager.showAddHpNumber(this,_loc55_,param1.config.numOffset);
                     }
                     if(this.userVo.isPvP || this.userVo.isQc)
                     {
                        if(_loc55_ < 0)
                        {
                           _loc15_ = Math.abs(_loc55_) / this.userVo.hpMax * CommonConfig.PvpHpProtect * CommonConfig.PvpBuffHpProtectRatio * param1.config.pvpBuffHpProtectRatio;
                           this.userVo.nowProScore += _loc15_;
                           if(_loc15_ > 0)
                           {
                              this.CheckProtect(null,1);
                              if(this.userVo.nowProScore == 0)
                              {
                                 this.userVo.lastHurtedTime = GameFrame.time;
                              }
                           }
                        }
                     }
                  }
               }
               else if(param1.config.type == 77)
               {
                  _loc17_ = "fairy_" + this.userVo.userId + "_" + this.userVo.ps;
                  _loc49_ = GameObject.FindGameObjectByName(_loc17_);
                  if(_loc49_ == null)
                  {
                     throw new NullError("no fairyGameobject!");
                  }
                  _loc39_ = CharEntity(_loc49_.getComponent(CharEntity)).userVo;
                  _loc55_ = param1.config.attributeV1 * _loc39_.allatk + param1.config.attributeV2;
                  param1.value += _loc55_;
                  _loc45_.updatePropertyByBuff(_loc55_,param1.config.attributeT);
               }
               else if(param1.config.type == 771)
               {
                  _loc17_ = "fairy_" + this.userVo.userId + "_" + this.userVo.ps;
                  _loc49_ = GameObject.FindGameObjectByName(_loc17_);
                  if(_loc49_ == null)
                  {
                     throw new NullError("no fairyGameobject!");
                  }
                  _loc39_ = CharEntity(_loc49_.getComponent(CharEntity)).userVo;
                  _loc55_ = param1.config.attributeV1 * _loc39_.allcritical + param1.config.attributeV2;
                  param1.value += _loc55_;
                  _loc45_.updatePropertyByBuff(_loc55_,param1.config.attributeT);
               }
               else if(param1.config.type == 772)
               {
                  _loc17_ = "fairy_" + this.userVo.userId + "_" + this.userVo.ps;
                  _loc49_ = GameObject.FindGameObjectByName(_loc17_);
                  if(_loc49_ == null)
                  {
                     throw new NullError("no fairyGameobject!");
                  }
                  _loc39_ = CharEntity(_loc49_.getComponent(CharEntity)).userVo;
                  _loc55_ = param1.config.attributeV1 * _loc39_.alllucky + param1.config.attributeV2;
                  _loc55_ = int(_loc55_);
                  param1.value += _loc55_;
                  _loc45_.updatePropertyByBuff(_loc55_,param1.config.attributeT);
               }
               else if(param1.config.type == 773)
               {
                  _loc17_ = "fairy_" + this.userVo.userId + "_" + this.userVo.ps;
                  _loc49_ = GameObject.FindGameObjectByName(_loc17_);
                  if(_loc49_ == null)
                  {
                     throw new NullError("no fairyGameobject!");
                  }
                  _loc39_ = CharEntity(_loc49_.getComponent(CharEntity)).userVo;
                  _loc55_ = param1.config.attributeV1 * _loc39_.allhit + param1.config.attributeV2;
                  _loc55_ = int(_loc55_);
                  param1.value += _loc55_;
                  _loc45_.updatePropertyByBuff(_loc55_,param1.config.attributeT);
               }
               else if(param1.config.type == 78)
               {
                  _loc17_ = "fairy_" + this.userVo.userId + "_" + this.userVo.ps;
                  _loc49_ = GameObject.FindGameObjectByName(_loc17_);
                  if(_loc49_ == null)
                  {
                     throw new NullError("no fairyGameobject!");
                  }
                  _loc39_ = CharEntity(_loc49_.getComponent(CharEntity)).userVo;
                  _loc55_ = param1.config.attributeV1 * _loc39_.allatk + param1.config.attributeV2;
                  _loc55_ = int(_loc55_);
                  if(_loc55_ > 0)
                  {
                     _loc55_ = this.userVo.getHpValue(_loc55_);
                  }
                  param1.value += _loc55_;
                  _loc30_ = _loc55_;
                  if(_loc55_ < 0)
                  {
                     _loc30_ = -_loc55_;
                     if(_loc55_ + this.userVo.hp < 0)
                     {
                        _loc30_ -= this.userVo.hp;
                     }
                  }
                  this.userVo.updateHP(_loc55_,false,"BuffType.XI_HP2_ROLE_FAIRY");
                  if(_loc55_ < 0)
                  {
                     GameFrame.battleModelManager.logPetPk(_loc38_,_loc30_);
                  }
                  if(param1.config.showValueOnHead)
                  {
                     CommandModelManager.showAddHpNumber(this,_loc55_,param1.config.numOffset);
                  }
               }
               else if(param1.config.type == 79)
               {
                  _loc17_ = "fairy_" + this.userVo.userId + "_" + this.userVo.ps;
                  _loc49_ = GameObject.FindGameObjectByName(_loc17_);
                  if(_loc49_ == null)
                  {
                     throw new NullError("no fairyGameobject!");
                  }
                  _loc39_ = CharEntity(_loc49_.getComponent(CharEntity)).userVo;
                  _loc55_ = param1.config.attributeV1 * _loc39_.allatk + param1.config.attributeV2;
                  param1.value += _loc55_;
                  this.userVo.updateMp(_loc55_,false,"buff=" + param1.config.id);
                  if(param1.config.showValueOnHead)
                  {
                     CommandModelManager.showAddHpNumber(this,_loc55_,param1.config.numOffset);
                  }
               }
               else if(param1.config.type == 774)
               {
                  if(param1.sendEntity.gameObject.tags.indexOf("fairy") > -1)
                  {
                     _loc55_ = param1.config.attributeV1 * _loc38_.allcritical + param1.config.attributeV2;
                     param1.value += _loc55_;
                     _loc45_.updatePropertyByBuff(_loc55_,param1.config.attributeT);
                     SimpleTextLog.getIns().log2("1BuffType.ADD_PROPERTY_BY_FAIRY_CRITICAL",_loc45_["all" + param1.config.attributeT],_loc55_);
                  }
               }
               else if(param1.config.type == 775)
               {
                  if(param1.sendEntity.gameObject.tags.indexOf("fairy") > -1)
                  {
                     _loc55_ = param1.config.attributeV1 * _loc38_.allatk + param1.config.attributeV2;
                     if((param1.replaceRule == 8 || param1.replaceRule == 81) && param1.childrens && param1.childrens.length > 0)
                     {
                        _loc55_ = param1.getAddAttributeV1_2(_loc38_.allatk);
                     }
                     param1.value += _loc55_;
                     _loc45_.updatePropertyByBuff(_loc55_,param1.config.attributeT);
                     SimpleTextLog.getIns().log2("1BuffType.ADD_PROPERTY_BY_FAIRY_ATK",_loc45_["all" + param1.config.attributeT],_loc55_);
                  }
               }
               else if(param1.config.type == 776)
               {
                  if(param1.sendEntity.gameObject.tags.indexOf("fairy") > -1)
                  {
                     _loc55_ = param1.config.attributeV1 * _loc38_.allhit + param1.config.attributeV2;
                     if((param1.replaceRule == 8 || param1.replaceRule == 81) && param1.childrens && param1.childrens.length > 0)
                     {
                        _loc55_ = param1.getAddAttributeV1_2(_loc38_.allhit);
                     }
                     param1.value += _loc55_;
                     _loc45_.updatePropertyByBuff(_loc55_,param1.config.attributeT);
                  }
               }
               else if(param1.config.type == 777)
               {
                  if(param1.sendEntity.gameObject.tags.indexOf("fairy") > -1)
                  {
                     _loc55_ = param1.config.attributeV1 * _loc38_.alllucky + param1.config.attributeV2;
                     if((param1.replaceRule == 8 || param1.replaceRule == 81) && param1.childrens && param1.childrens.length > 0)
                     {
                        _loc55_ = param1.getAddAttributeV1_2(_loc38_.alllucky);
                     }
                     param1.value += _loc55_;
                     _loc45_.updatePropertyByBuff(_loc55_,param1.config.attributeT);
                  }
               }
               else if(param1.config.type == 83)
               {
                  _loc50_ = param1.config.attributeT.split(";");
                  _loc51_ = 0;
                  while(_loc51_ < _loc50_.length)
                  {
                     if(this._ignoreBuffs.indexOf(_loc50_[_loc51_]) == -1)
                     {
                        this._ignoreBuffs.push(_loc50_[_loc51_]);
                     }
                     _loc51_++;
                  }
               }
               else if(param1.config.type == 84)
               {
                  if(!this.userVo.MP2HPBuff)
                  {
                     this.userVo.MP2HPBuff = [];
                  }
                  this.userVo.MP2HPBuff.push(param1);
               }
               else if(param1.config.type == 87)
               {
                  _loc2_ = param1.config.attributeV1;
                  _loc8_ = param1.config.attributeV2;
                  BuffManager.getIns().delBuffStackById(this,_loc2_,_loc8_);
               }
               else if(param1.config.type == 91)
               {
                  this._buff_yun_addPropertyBuffs.push(param1);
               }
               else if(param1.config.type == 93)
               {
                  this._buff_yun_addDamages.push(param1);
               }
               else if(param1.config.type == 92)
               {
                  this._buff_move_addBuffs.push(param1);
               }
               else if(param1.config.type == 95)
               {
                  new VelocitySide2(this.gameObject,param1);
               }
               else if(param1.config.type == 101)
               {
                  this.ToIdle();
               }
               else if(param1.config.type == 103)
               {
                  _loc55_ = param1.config.attributeV1 * _loc38_.alldodge;
                  param1.value += _loc55_;
                  _loc45_.updatePropertyByBuff(_loc55_,"hit");
               }
               else if(param1.config.type == 105)
               {
                  if(param1.config.attributeT == "hp")
                  {
                     if(isNaN(param1.config.attributeV3))
                     {
                        param1.config.attributeV3 = 0;
                     }
                     _loc9_ = _loc45_.allhpMax;
                     if(_loc45_.oldProperty && _loc45_.oldProperty.hpMax)
                     {
                        _loc9_ = Number(_loc45_.oldProperty.hpMax);
                     }
                     _loc55_ = param1.config.attributeV1 * _loc9_ + param1.config.attributeV2 * _loc45_.allatk + param1.config.attributeV3;
                     SimpleTextLog.getIns().log(param1.config.name,_loc55_,param1.config.attributeV1,"recUvo.allhpMax=" + _loc45_.allhpMax,"allhpMax=" + _loc9_,param1.config.attributeV2,_loc45_.allatk,param1.config.attributeV3);
                     if(this.userVo.isQc || this.userVo.isPk || this.userVo.isPvP)
                     {
                        if(this.userVo.isPetPk)
                        {
                           _loc55_ *= CommonConfig.petpkHpMaxQualificationIndex;
                        }
                        else if(this.userVo.isPetBrawl)
                        {
                           _loc55_ *= CommonConfig.petBattleHpMaxQualificationIndex;
                        }
                        else if(this.userVo.isPvP2)
                        {
                           if(param1.config.isMulPVPreHp)
                           {
                              _loc55_ *= CommonConfig.PVP2reHpQualificationIndex;
                           }
                        }
                        else if(this.userVo.isPvP || this.userVo.isQc || this.userVo.isPk)
                        {
                           if(param1.config.isMulPVPreHp)
                           {
                              _loc55_ *= CommonConfig.PVPreHpQualificationIndex;
                           }
                        }
                        else
                        {
                           _loc55_ *= CommonConfig.pkHpMaxQualificationIndex;
                        }
                     }
                     _loc55_ = int(_loc55_);
                     if(_loc55_ > 0)
                     {
                        _loc55_ = this.userVo.getHpValue(_loc55_);
                     }
                     param1.value += _loc55_;
                     _loc30_ = _loc55_;
                     if(_loc55_ < 0)
                     {
                        _loc30_ = -_loc55_;
                        if(_loc55_ + this.userVo.hp < 0)
                        {
                           _loc30_ -= this.userVo.hp;
                        }
                     }
                     if(this.userVo.isWorldBoss == true && _loc55_ < 0)
                     {
                        if(_loc58_ && _loc58_.userVo == this.userVo)
                        {
                           ApplicationFacade.getInstance().sendNotification("CMD_WORLD_BODD_SEND_DAMGE",{"damage":_loc55_});
                        }
                     }
                     this.userVo.updateHP(_loc55_,false,"RE_HP_USE_OLD_HPMAX_PVP" + param1.config.id);
                     if(_loc55_ < 0)
                     {
                        GameFrame.battleModelManager.logPetPk(_loc38_,_loc30_);
                     }
                     if(param1.config.showValueOnHead)
                     {
                        CommandModelManager.showAddHpNumber(this,_loc55_,param1.config.numOffset);
                     }
                  }
               }
               else if(param1.config.type == 106)
               {
                  _loc12_ = _loc38_.atk;
                  _loc55_ = _loc12_ * 0.8 + param1.config.attributeV3 * 1.25;
                  _loc55_ *= 0.687;
                  _loc55_ = int(_loc55_);
                  param1.value += _loc55_;
                  SimpleTextLog.getIns().log2("加之前",_loc45_.allatk,"要加多少=" + _loc55_,"施法者的攻击=" + _loc38_.allatk,"sendAtk=" + _loc12_);
                  _loc45_.updatePropertyByBuff(_loc55_,param1.config.attributeT);
                  SimpleTextLog.getIns().log2("加之后",_loc45_.allatk);
               }
               else if(param1.config.type == 107)
               {
                  this._huDunTwoHurt.push(param1);
               }
               else if(param1.config.type == 108)
               {
                  param1.value = param1.config.attributeV1;
                  _loc45_.updatePropertyByBuff(param1.value,"velocityPercent");
               }
               else if(param1.config.type == 111)
               {
                  this._lastVelocityBuffs.push(param1);
               }
               else if(param1.config.type == 114)
               {
                  this._buff_atk_damges.push(param1);
               }
               else if(param1.config.type == 115)
               {
                  param1.value = param1.config.attributeV3;
                  this.userVo.updatePropertyByBuff(param1.value,param1.config.attributeT);
               }
               else if(param1.config.type == 116)
               {
                  _loc55_ = int(param1.config.attributeV1 * _loc38_.allcritical + param1.config.attributeV2);
                  param1.value += _loc55_;
                  _loc45_.updatePropertyByBuff(_loc55_,param1.config.attributeT);
                  SimpleTextLog.getIns().log2("buff 116 value=" + param1.value);
               }
               else if(param1.config.type == 28)
               {
                  _loc55_ = param1.config.attributeV3;
                  param1.value += _loc55_;
                  _loc16_ = GameFrame.battleModelManager.getManNoMeCamp(this.userVo.campId,hasNoHideEffect());
                  param1.otherData = _loc16_;
                  _loc27_ = 0;
                  while(_loc27_ < _loc16_.length)
                  {
                     GameFrame.battleModelManager.addHatredEntity(_loc16_[_loc27_],this.gameObject,param1.value);
                     _loc27_++;
                  }
               }
               else if(param1.config.type == 119)
               {
                  this._allBuffs.push(param1);
               }
               else if(param1.config.type == 121)
               {
                  if(this.userVo.hp / this.userVo.allhpMax <= param1.config.attributeV1)
                  {
                     _loc25_ = 0;
                     while(_loc25_ < param1.config.attributeVs.length)
                     {
                        SimpleTextLog.getIns().log2("buffvo.nowTime",param1.currentTime);
                        _loc11_ = Math.min(param1.config.attributeV3,param1.currentTime);
                        _loc11_ = Math.max(_loc11_,50);
                        _loc11_ = Math.ceil(_loc11_ / 50) * 50;
                        BuffManager.getIns().createBuffs(param1.config.attributeVs[_loc25_],this,this,null,null,{"ratio":_loc11_});
                        _loc25_++;
                     }
                     BuffManager.getIns().delBuff(param1);
                  }
               }
               else if(param1.config.type == 122)
               {
                  if(isNaN(param1.config.attributeV3))
                  {
                     param1.config.attributeV3 = 0;
                  }
                  _loc47_ = Number(param1.config.attributeVs[0]);
                  _loc23_ = Number(param1.config.attributeVs[1]) + _loc47_;
                  _loc55_ = 0;
                  if(param1.currentTime >= _loc47_)
                  {
                     if(param1.currentTime >= _loc23_)
                     {
                        if(param1.values.length > 0)
                        {
                           _loc55_ = param1.values.shift();
                           _loc55_ *= -1;
                        }
                     }
                  }
                  else
                  {
                     _loc55_ = param1.config.attributeV1 * _loc45_.allhpMax + param1.config.attributeV2 * _loc45_.allatk + param1.config.attributeV3;
                     _loc55_ = int(_loc55_);
                     if(_loc55_ > 0)
                     {
                        _loc55_ = this.userVo.getHpValue(_loc55_);
                     }
                     if(!param1.values)
                     {
                        param1.values = [];
                     }
                     param1.values.push(_loc55_);
                  }
                  if(_loc55_ != 0)
                  {
                     this.userVo.updateHP(_loc55_,false,"CHI_XI_SHANG_HAI" + param1.config.id);
                     if(param1.config.showValueOnHead)
                     {
                        CommandModelManager.showAddHpNumber(this,_loc55_,param1.config.numOffset);
                     }
                  }
               }
               else if(param1.config.type == 130)
               {
                  _loc55_ = param1.config.attributeV1 * this.userVo.hpMax;
                  _loc45_.updatePropertyByBuff(_loc55_,param1.config.attributeT);
                  _loc45_.updateHP(_loc55_,false,"PropertyName.hpMax" + param1.config.id);
                  param1.value = _loc55_;
                  if(param1.config.showValueOnHead)
                  {
                     CommandModelManager.showAddHpNumber(this,_loc55_,param1.config.numOffset);
                  }
               }
               else if(param1.config.type == 131)
               {
                  _buff_damage_to_friend.push(param1);
               }
               else if(param1.config.type == 135)
               {
                  ++this._buff_can_not_dodgeNum;
               }
            }
         }
         if(param1.config.footIcon)
         {
            _loc44_ = 0;
            _loc46_ = 0;
            if(this.userVo && this.userVo.configVo)
            {
               _loc44_ = this.userVo.configVo.buffOffset.x;
               _loc46_ = this.userVo.configVo.buffOffset.y;
            }
            this._buffuis_container.add(param1,_loc44_,_loc46_);
         }
      }
      
      protected function releaseSKillByBuff(param1:SkillConfigVO) : void
      {
         RelaseSkill(param1,this.GetPosition(),this.GetDirection());
      }
      
      private function reposBuffUI(param1:Array) : void
      {
         var _loc2_:MovieClip = null;
         var _loc3_:int = 0;
         var _loc5_:int = 0;
         _loc5_ = 0;
         while(_loc5_ < param1.length)
         {
            _loc2_ = param1[_loc5_];
            if(_loc2_ && _loc2_.visible)
            {
               _loc3_++;
            }
            _loc5_++;
         }
         var _loc4_:int = -(_loc3_ - 1) * 17;
         _loc5_ = 0;
         while(_loc5_ < param1.length)
         {
            _loc2_ = param1[_loc5_];
            if(_loc2_ && _loc2_.visible)
            {
               _loc2_.x = _loc4_;
               _loc4_ += 34;
            }
            _loc5_++;
         }
      }
      
      override public function updateBuffVoNoEffect(param1:BuffVO) : void
      {
         var _loc6_:int = 0;
         var _loc3_:* = null;
         var _loc2_:int = 0;
         var _loc5_:int = 0;
         var _loc4_:* = null;
         var _loc7_:int = 0;
         if(param1.config.footIcon)
         {
            _buffuis_container.add(param1,0,0);
         }
      }
      
      private function getSkillById(param1:Number) : SkillConfigVO
      {
         var _loc4_:int = 0;
         var _loc2_:SkillConfigVO = null;
         for each(var _loc3_:SkillConfigVO in this.userVo.configVo.skills)
         {
            if(_loc3_.subs && _loc3_.subs.length > 0)
            {
               _loc4_ = 0;
               while(_loc4_ < _loc3_.subs.length)
               {
                  _loc2_ = _loc3_.subs[_loc4_];
                  if(_loc2_.id == param1)
                  {
                     return _loc2_;
                  }
                  _loc4_++;
               }
            }
         }
         return null;
      }
      
      private function addSkillLevel(param1:SkillConfigVO, param2:BuffVO) : void
      {
         if(param2.value + param1.getRealLevel() > CommonConfig.maxSkillLevel)
         {
            param2.value = CommonConfig.maxSkillLevel - param1.getRealLevel();
         }
         param1.level += param2.value;
         SimpleTextLog.getIns().log2("addSkillLevel",param1.name,param1.level,param2.value);
      }
      
      private function addSkillBuffLevel(param1:SkillConfigVO, param2:BuffVO) : void
      {
         var _loc3_:int = int(param2.value[String(param1.id)]);
         if(_loc3_ + param1.getRealLevel() > CommonConfig.maxSkillLevel)
         {
            _loc3_ = CommonConfig.maxSkillLevel - param1.getRealLevel();
            param2.value[String(param1.id)] = _loc3_;
         }
         param1.buffLevel += _loc3_;
         SimpleTextLog.getIns().log2("addSkillBuffLevel",param1.name,param1.buffLevel);
      }
      
      private function addSkillCd(param1:SkillConfigVO, param2:Number) : void
      {
         param1.cdRatio += param2;
         param1.cdRatio = MathUtils.decimal(param1.cdRatio,2);
      }
      
      private function addSkillDefault(param1:SkillConfigVO, param2:Number) : void
      {
         param1.skillDefaultRatio += param2;
         SimpleTextLog.getIns().log2("skc11.skillDefaultRatio",param1.id,param1.skillDefaultRatio);
      }
      
      protected function nfDel(param1:BuffVO) : void
      {
         ApplicationFacade.getInstance().sendNotification("nfDelBuff",param1);
      }
      
      override public function delBuffVo(param1:BuffVO) : void
      {
         var _loc18_:Number = Number(NaN);
         var _loc6_:int = 0;
         var _loc30_:int = 0;
         var _loc26_:int = 0;
         var _loc8_:int = 0;
         var _loc4_:Object = null;
         var _loc12_:Array = null;
         var _loc20_:int = 0;
         var _loc29_:int = 0;
         var _loc15_:int = 0;
         var _loc13_:SkillConfigVO = null;
         var _loc19_:int = 0;
         var _loc22_:int = 0;
         var _loc25_:int = 0;
         var _loc9_:int = 0;
         var _loc27_:BuffVO = null;
         var _loc28_:String = null;
         var _loc16_:int = 0;
         _loc16_ = 0;
         var _loc2_:Object = null;
         _loc16_ = 0;
         _loc16_ = 0;
         var _loc11_:Array = null;
         var _loc17_:int = 0;
         _loc6_ = 0;
         _loc6_ = 0;
         var _loc32_:GameObject = null;
         var _loc14_:int = 0;
         _loc14_ = 0;
         _loc14_ = 0;
         _loc14_ = 0;
         _loc14_ = 0;
         _loc14_ = 0;
         var _loc7_:* = undefined;
         var _loc21_:int = 0;
         _loc6_ = 0;
         var _loc24_:Number = Number(NaN);
         _loc6_ = 0;
         var _loc3_:Array = null;
         var _loc31_:int = 0;
         var _loc5_:MovieClip = null;
         this.nfDel(param1);
         super.delBuffVo(param1);
         var _loc10_:UserVOBase = param1.receiveEntity.userVo;
         if(param1.value == undefined)
         {
            param1.value = 0;
         }
         if(param1.config.id == 57000301)
         {
            57000301;
         }
         if(param1.config.type == 8)
         {
            if(param1.config.attributeT == "hp")
            {
               _loc10_.updatePropertyByBuff(-param1.value,param1.config.attributeT);
            }
            else if(param1.config.attributeT == "reHP")
            {
               _loc10_.updatePropertyByBuff(-param1.value,param1.config.attributeT);
            }
            else if(param1.config.attributeT == "hpMax")
            {
               _loc10_.updatePropertyByBuff(-param1.value,param1.config.attributeT);
               _loc10_.updateHP(0,false,"BuffType.ZU_FU" + param1.config.id);
            }
            else if(param1.config.attributeT == "reMP")
            {
               _loc10_.updatePropertyByBuff(-param1.value,param1.config.attributeT);
            }
            else if(param1.config.attributeT == "mpMax")
            {
               _loc10_.updatePropertyByBuff(-param1.value,param1.config.attributeT);
            }
            else if(param1.config.attributeT == "atk")
            {
               _loc10_.updatePropertyByBuff(-param1.value,param1.config.attributeT);
            }
            else if(param1.config.attributeT == "critical")
            {
               _loc10_.updatePropertyByBuff(-param1.value,param1.config.attributeT);
            }
            else if(param1.config.attributeT == "dodge")
            {
               _loc10_.updatePropertyByBuff(-param1.value,param1.config.attributeT);
            }
            else if(param1.config.attributeT == "hit")
            {
               _loc10_.updatePropertyByBuff(-param1.value,param1.config.attributeT);
            }
            else if(param1.config.attributeT == "lucky")
            {
               _loc10_.updatePropertyByBuff(-param1.value,param1.config.attributeT);
            }
            else if(param1.config.attributeT == "phyDef")
            {
               _loc10_.updatePropertyByBuff(-param1.value,param1.config.attributeT);
            }
            else if(param1.config.attributeT == "guardian")
            {
               _loc10_.updatePropertyByBuff(-param1.value,param1.config.attributeT);
            }
            else if(param1.config.attributeT == "toughness")
            {
               _loc10_.updatePropertyByBuff(-param1.value,param1.config.attributeT);
            }
            else if(param1.config.attributeT == "score")
            {
               BattleModelManager.getIns().levelInfo.addScoreAdd(-param1.value);
            }
            else if(param1.config.attributeT == "skillAdd")
            {
               _loc10_.updatePropertyByBuff(-param1.value,param1.config.attributeT);
            }
            else if(param1.config.attributeT == "lightResist" || param1.config.attributeT == "darkResist" || param1.config.attributeT == "waterResist" || param1.config.attributeT == "fireResist" || param1.config.attributeT == "woodResist" || param1.config.attributeT == "soilResist" || param1.config.attributeT == "windResist" || param1.config.attributeT == "rayResist")
            {
               var _loc33_:String = param1.config.attributeT;
               var _loc34_:Number = _loc10_[_loc33_] - param1.value;
               _loc10_[_loc33_] = _loc34_;
            }
            else if(param1.config.attributeT == "allResist")
            {
               _loc30_ = 1;
               while(_loc30_ < ResistType.Types.length)
               {
                  _loc10_.updatePropertyByBuff(-param1.value,ResistType.Types[_loc30_]);
                  SimpleTextLog.getIns().log2("del",_loc10_.name,_loc10_["all" + ResistType.Types[_loc30_]],ResistType.Types[_loc30_]);
                  _loc30_++;
               }
            }
            else if(param1.config.attributeT == "all")
            {
               if(typeof param1.value == "object")
               {
                  _loc10_.updatePropertyByBuff(-param1.value["hpMax"],"hpMax");
                  _loc10_.updatePropertyByBuff(-param1.value["mpMax"],"mpMax");
                  _loc10_.updatePropertyByBuff(-param1.value["reHP"],"reHP");
                  _loc10_.updatePropertyByBuff(-param1.value["reMP"],"reMP");
                  _loc10_.updatePropertyByBuff(-param1.value["atk"],"atk");
                  _loc10_.updatePropertyByBuff(-param1.value["critical"],"critical");
                  _loc10_.updatePropertyByBuff(-param1.value["dodge"],"dodge");
                  _loc10_.updatePropertyByBuff(-param1.value["phyDef"],"phyDef");
                  _loc10_.updatePropertyByBuff(-param1.value["hit"],"hit");
                  _loc10_.updatePropertyByBuff(-param1.value["lucky"],"lucky");
                  _loc10_.updatePropertyByBuff(-param1.value["guardian"],"guardian");
                  _loc10_.updatePropertyByBuff(-param1.value["toughness"],"toughness");
               }
               else
               {
                  trace("no init");
               }
            }
         }
         else if(param1.config.type == 82 || param1.config.type == 821)
         {
            _loc10_.updatePropertyByBuff(-param1.value,param1.config.attributeT);
         }
         else if(param1.config.type == 21)
         {
            _loc10_.updatePropertyByBuff(-param1.value,param1.config.attributeT);
         }
         else if(param1.config.type == 23)
         {
            _loc10_.updatePropertyByBuff(-param1.value,"atkDmgRate");
            SimpleTextLog.getIns().log2("del",param1.id,_loc10_.getBuffProperty("atkDmgRate"));
         }
         else if(param1.config.type != 81)
         {
            if(param1.config.type != 7)
            {
               if(param1.config.type == 67)
               {
                  _loc10_.updatePropertyByBuff(-param1.value,"xpRatio");
               }
               else if(param1.config.type == 52)
               {
                  _loc10_.updatePropertyByBuff(-param1.value,"fixedDodgeRate");
               }
               else if(param1.config.type == 521)
               {
                  _loc10_.updatePropertyByBuff(-param1.value,"hitPercent");
               }
               else if(param1.config.type == 53)
               {
                  if(this.gameObject)
                  {
                     this.gameObject.Display.visible = true;
                  }
               }
               else if(param1.config.type == 55)
               {
                  _loc26_ = 0;
                  while(_loc26_ < this.buff_protect_scoreArr.length)
                  {
                     if(this.buff_protect_scoreArr[_loc26_] == param1)
                     {
                        this.buff_protect_scoreArr.splice(_loc26_,1);
                        break;
                     }
                     _loc26_++;
                  }
               }
               else if(param1.config.type == 56)
               {
                  buff_protect_score_attack = null;
               }
               else if(param1.config.type == 61)
               {
                  _loc10_.updatePropertyByBuff(-param1.value,param1.config.attributeT);
               }
               else if(param1.config.type == 110)
               {
                  _loc10_.updatePropertyByBuff(-param1.value,param1.config.attributeT);
               }
               else if(param1.config.type == 63)
               {
                  _loc10_.updatePropertyByBuff(-param1.value,param1.config.attributeT);
                  this._buff_pan_shi = null;
               }
               else if(param1.config.type == 64)
               {
                  _loc6_ = this._buff_no_jump.indexOf(param1);
                  if(_loc6_ > -1)
                  {
                     this._buff_no_jump.splice(_loc6_,1);
                  }
               }
               else if(param1.config.type == 65)
               {
                  _loc8_ = this._buff_reverse_keys.indexOf(param1);
                  if(_loc8_ > -1)
                  {
                     this._buff_reverse_keys.splice(_loc8_,1);
                  }
               }
               else if(param1.config.type == 68)
               {
                  _loc6_ = _buff_skill_consume_mp.indexOf(param1);
                  if(_loc6_ > -1)
                  {
                     _buff_skill_consume_mp.splice(_loc6_,1);
                  }
               }
               else if(param1.config.type == 69)
               {
                  _loc6_ = _buff_skill_cd.indexOf(param1);
                  if(_loc6_ > -1)
                  {
                     _buff_skill_cd.splice(_loc6_,1);
                  }
                  for each(_loc13_ in this.userVo.configVo.skills)
                  {
                     if(param1.config.validSkills && param1.config.validSkills.length > 0)
                     {
                        if(param1.config.validSkills.indexOf(String(_loc13_.id)) > -1)
                        {
                           addSkillCd(_loc13_,-param1.value);
                        }
                     }
                     else
                     {
                        addSkillCd(_loc13_,-param1.value);
                     }
                  }
               }
               else if(param1.config.type == 70)
               {
                  _loc10_.updatePropertyByBuff(-param1.value,"jumpForce");
               }
               else if(param1.config.type == 71)
               {
                  _loc10_.updatePropertyByBuff(-param1.value,"jumpNum");
               }
               else if(param1.config.type == 72)
               {
                  _loc4_ = {};
                  for(var _loc23_:String in this.userVo.configVo.skills)
                  {
                     _loc4_[_loc23_] = this.userVo.configVo.skills[_loc23_];
                  }
                  _loc12_ = [];
                  if(param1.config.validSkills && param1.config.validSkills.length > 0)
                  {
                     _loc12_ = param1.config.validSkills.concat();
                     if(_loc12_)
                     {
                        _loc20_ = 0;
                        while(_loc20_ < _loc12_.length)
                        {
                           _loc12_[_loc20_] = Number(_loc12_[_loc20_]);
                           _loc20_++;
                        }
                     }
                     if(param1.data)
                     {
                        _loc4_ = param1.data;
                     }
                  }
                  for each(_loc13_ in _loc4_)
                  {
                     if(param1.config.validSkills && param1.config.validSkills.length > 0)
                     {
                        if(param1.config.validSkills.indexOf(String(_loc13_.id)) > -1)
                        {
                           addSkillDefault(_loc13_,-param1.value);
                           _loc29_ = _loc12_.indexOf(_loc13_.id);
                           if(_loc29_ > -1)
                           {
                              _loc12_.splice(_loc29_,1);
                           }
                        }
                     }
                     else
                     {
                        addSkillDefault(_loc13_,-param1.value);
                     }
                  }
                  if(_loc12_.length > 0)
                  {
                     _loc15_ = 0;
                     while(_loc15_ < _loc12_.length)
                     {
                        _loc13_ = this.getSkillById(_loc12_[_loc15_]);
                        if(_loc13_)
                        {
                           addSkillDefault(_loc13_,-param1.value);
                        }
                        _loc15_++;
                     }
                  }
                  _loc19_ = _skillDefaultBuff.indexOf(param1);
                  if(_loc19_ > -1)
                  {
                     _skillDefaultBuff.splice(_loc19_,1);
                  }
               }
               else if(param1.config.type == 73)
               {
                  _loc6_ = _buff_damage_to_mp.indexOf(param1);
                  if(_loc6_ > -1)
                  {
                     _buff_damage_to_mp.splice(_loc6_,1);
                  }
               }
               else if(param1.config.type == 102)
               {
                  _loc6_ = _buff_damage_to_hp.indexOf(param1);
                  if(_loc6_ > -1)
                  {
                     _buff_damage_to_hp.splice(_loc6_,1);
                  }
               }
               else if(param1.config.type == 104)
               {
                  _loc6_ = _buff_hurt_damage_to_trigger_dm.indexOf(param1);
                  if(_loc6_ > -1)
                  {
                     _buff_hurt_damage_to_trigger_dm.splice(_loc6_,1);
                  }
               }
               else if(param1.config.type == 18)
               {
                  _loc6_ = _buff_gailvs.indexOf(param1);
                  if(_loc6_ > -1)
                  {
                     _buff_gailvs.splice(_loc6_,1);
                  }
               }
               else if(param1.config.type == 112)
               {
                  _loc6_ = _buff_stackSettles.indexOf(param1);
                  if(_loc6_ > -1)
                  {
                     if(!param1.childrens)
                     {
                        param1.childrens = new Vector.<BuffVO>();
                     }
                     if(!this.isWudi())
                     {
                        _loc22_ = param1.childrens.length + 1;
                        SimpleTextLog.getIns().log2("--------------STACK_SETTLE_GET_BUFF","clen=" + _loc22_,"buffvo.config.attributeT=" + param1.config.attributeT);
                        if(param1.config.attributeT == "108")
                        {
                           _loc25_ = 0;
                           while(_loc25_ < param1.config.attributeVs.length)
                           {
                              _loc9_ = int(param1.config.attributeVs[_loc25_]);
                              BuffManager.getIns().createBuffs(_loc9_,this,this);
                              _loc27_ = BuffManager.getIns().getEntityBuffByBuffConfigId(this,_loc9_);
                              SimpleTextLog.getIns().log2("--------------STACK_SETTLE_GET_BUFF","abuffid=" + _loc9_,"abuff" + _loc27_);
                              if(_loc27_)
                              {
                                 _loc27_.totalTime = Math.floor(param1.config.attributeV3 * _loc22_);
                                 SimpleTextLog.getIns().log2("--------------STACK_SETTLE_GET_BUFF","abuff.totalTime=" + _loc27_.totalTime);
                              }
                              _loc25_++;
                           }
                        }
                     }
                     if(param1.config.attributeT == "108")
                     {
                        _loc28_ = "velocityPercent";
                        _loc18_ = -param1.value;
                        this.userVo.updatePropertyByBuff(_loc18_,_loc28_);
                        SimpleTextLog.getIns().log2("删除后------",this.userVo.buffProperty[_loc28_],"v=" + _loc18_);
                     }
                     _buff_stackSettles.splice(_loc6_,1);
                  }
               }
               else if(param1.config.type == 97)
               {
                  _loc6_ = _buff_hitManAddBuffs.indexOf(param1);
                  if(_loc6_ > -1)
                  {
                     _buff_hitManAddBuffs.splice(_loc6_,1);
                  }
               }
               else if(param1.config.type == 34)
               {
                  for each(_loc13_ in this.userVo.configVo.skills)
                  {
                     if(param1.config.validSkills && param1.config.validSkills.length > 0)
                     {
                        if(param1.config.validSkills.indexOf(String(_loc13_.id)) > -1)
                        {
                           _loc13_.level -= param1.value;
                           if(_loc13_.subs && _loc13_.subs.length > 0)
                           {
                              _loc16_ = 0;
                              while(_loc16_ < _loc13_.subs.length)
                              {
                                 _loc13_.subs[_loc16_].level -= param1.value;
                                 _loc16_++;
                              }
                           }
                        }
                     }
                     else
                     {
                        _loc13_.level -= param1.value;
                        if(_loc13_.subs && _loc13_.subs.length > 0)
                        {
                           _loc16_ = 0;
                           while(_loc16_ < _loc13_.subs.length)
                           {
                              _loc13_.subs[_loc16_].level -= param1.value;
                              _loc16_++;
                           }
                        }
                     }
                  }
               }
               else if(param1.config.type == 96)
               {
                  _loc2_ = this.userVo.configVo.skills;
                  if(this.userVo.isTransforming)
                  {
                     _loc2_ = {};
                  }
                  for each(_loc13_ in _loc2_)
                  {
                     if(param1.config.validSkills && param1.config.validSkills.length > 0)
                     {
                        if(param1.config.validSkills.indexOf(String(_loc13_.id)) > -1)
                        {
                           _loc13_.buffLevel -= param1.value[String(_loc13_.id)];
                           if(_loc13_.subs && _loc13_.subs.length > 0)
                           {
                              _loc16_ = 0;
                              while(_loc16_ < _loc13_.subs.length)
                              {
                                 _loc13_.subs[_loc16_].buffLevel -= param1.value[String(_loc13_.subs[_loc16_].id)];
                                 _loc16_++;
                              }
                           }
                        }
                     }
                     else
                     {
                        _loc13_.buffLevel -= param1.value[String(_loc13_.id)];
                        SimpleTextLog.getIns().log2("del ,skc11.buffLevel",_loc13_.name,_loc13_.buffLevel);
                        if(_loc13_.subs && _loc13_.subs.length > 0)
                        {
                           _loc16_ = 0;
                           while(_loc16_ < _loc13_.subs.length)
                           {
                              _loc13_.subs[_loc16_].buffLevel -= param1.value[String(_loc13_.subs[_loc16_].id)];
                              SimpleTextLog.getIns().log2("del ,skc11.buffLevel",_loc13_.subs[_loc16_].name,_loc13_.subs[_loc16_].buffLevel);
                              _loc16_++;
                           }
                        }
                     }
                  }
               }
               else if(param1.config.type == 77 || param1.config.type == 771 || param1.config.type == 772 || param1.config.type == 773 || param1.config.type == 116)
               {
                  _loc18_ = -param1.value;
                  _loc10_.updatePropertyByBuff(_loc18_,param1.config.attributeT);
               }
               else if(param1.config.type == 83)
               {
                  _loc11_ = param1.config.attributeT.split(";");
                  _loc17_ = 0;
                  while(_loc17_ < _loc11_.length)
                  {
                     _loc6_ = this._ignoreBuffs.indexOf(_loc11_[_loc17_]);
                     if(_loc6_ > -1)
                     {
                        this._ignoreBuffs.splice(_loc6_,1);
                     }
                     _loc17_++;
                  }
               }
               else if(param1.config.type == 774)
               {
                  _loc18_ = -param1.value;
                  _loc10_.updatePropertyByBuff(_loc18_,param1.config.attributeT);
                  SimpleTextLog.getIns().log2("2BuffType.ADD_PROPERTY_BY_FAIRY_CRITICAL",_loc10_[param1.config.attributeT],_loc18_);
               }
               else if(param1.config.type == 775)
               {
                  if(param1.sendEntity.gameObject.tags.indexOf("fairy") > -1)
                  {
                     _loc18_ = -param1.value;
                     _loc10_.updatePropertyByBuff(_loc18_,param1.config.attributeT);
                     SimpleTextLog.getIns().log2("2BuffType.ADD_PROPERTY_BY_FAIRY_ATK",_loc10_["all" + param1.config.attributeT],_loc18_);
                  }
               }
               else if(param1.config.type == 776)
               {
                  if(param1.sendEntity.gameObject.tags.indexOf("fairy") > -1)
                  {
                     _loc18_ = -param1.value;
                     _loc10_.updatePropertyByBuff(_loc18_,param1.config.attributeT);
                     SimpleTextLog.getIns().log2("2BuffType.ADD_PROPERTY_BY_FAIRY_HIT",_loc10_["all" + param1.config.attributeT],_loc18_);
                  }
               }
               else if(param1.config.type == 777)
               {
                  if(param1.sendEntity.gameObject.tags.indexOf("fairy") > -1)
                  {
                     _loc18_ = -param1.value;
                     _loc10_.updatePropertyByBuff(_loc18_,param1.config.attributeT);
                     SimpleTextLog.getIns().log2("2BuffType.ADD_PROPERTY_BY_FAIRY_LUCKY",_loc10_["all" + param1.config.attributeT],_loc18_);
                  }
               }
               else if(param1.config.type == 84)
               {
                  if(!this.userVo.MP2HPBuff)
                  {
                     this.userVo.MP2HPBuff = [];
                  }
                  _loc6_ = this.userVo.MP2HPBuff.indexOf(param1);
                  if(_loc6_ > -1)
                  {
                     this.userVo.MP2HPBuff.splice(_loc6_,1);
                  }
               }
               else if(param1.config.type == 88)
               {
                  _loc32_ = GameObject.FindGameObjectByName("lightbuff");
                  if(_loc32_)
                  {
                     LightBuffEntity(_loc32_.getComponent(LightBuffEntity)).RemovePlayer(this);
                  }
               }
               else if(param1.config.type == 501)
               {
                  --this._grayFilterCount;
                  if(this._grayFilterCount < 1)
                  {
                     this._filters.removeByName("grayFilterBuff");
                     this._animator.Display.filters = this._filters.filters;
                  }
               }
               else if(param1.config.type != 90)
               {
                  if(param1.config.type == 91)
                  {
                     _loc14_ = 0;
                     while(_loc14_ < this._buff_yun_addPropertyBuffs.length)
                     {
                        if(this._buff_yun_addPropertyBuffs[_loc14_].id == param1.id)
                        {
                           this._buff_yun_addPropertyBuffs.splice(_loc14_,1);
                           break;
                        }
                        _loc14_++;
                     }
                  }
                  else if(param1.config.type == 93)
                  {
                     _loc14_ = 0;
                     while(_loc14_ < this._buff_yun_addDamages.length)
                     {
                        if(this._buff_yun_addDamages[_loc14_].id == param1.id)
                        {
                           this._buff_yun_addDamages.splice(_loc14_,1);
                           break;
                        }
                        _loc14_++;
                     }
                  }
                  else if(param1.config.type == 92)
                  {
                     _loc14_ = 0;
                     while(_loc14_ < this._buff_move_addBuffs.length)
                     {
                        if(this._buff_move_addBuffs[_loc14_].id == param1.id)
                        {
                           this._buff_move_addBuffs.splice(_loc14_,1);
                           break;
                        }
                        _loc14_++;
                     }
                  }
                  else if(param1.config.type == 106)
                  {
                     _loc10_.updatePropertyByBuff(-param1.value,param1.config.attributeT);
                  }
                  else if(param1.config.type == 107)
                  {
                     _loc14_ = 0;
                     while(_loc14_ < this._huDunTwoHurt.length)
                     {
                        if(this._huDunTwoHurt[_loc14_].id == param1.id)
                        {
                           this._huDunTwoHurt.splice(_loc14_,1);
                           break;
                        }
                        _loc14_++;
                     }
                  }
                  else if(param1.config.type == 108)
                  {
                     _loc10_.updatePropertyByBuff(-param1.value,"velocityPercent");
                  }
                  else if(param1.config.type == 111)
                  {
                     _loc14_ = 0;
                     while(_loc14_ < this._lastVelocityBuffs.length)
                     {
                        if(this._lastVelocityBuffs[_loc14_].id == param1.id)
                        {
                           this._lastVelocityBuffs.splice(_loc14_,1);
                           break;
                        }
                        _loc14_++;
                     }
                  }
                  else if(param1.config.type == 114)
                  {
                     _loc14_ = 0;
                     while(_loc14_ < this._buff_atk_damges.length)
                     {
                        if(this._buff_atk_damges[_loc14_].id == param1.id)
                        {
                           this._buff_atk_damges.splice(_loc14_,1);
                           break;
                        }
                        _loc14_++;
                     }
                  }
                  else if(param1.config.type == 115)
                  {
                     this.userVo.updatePropertyByBuff(-param1.value,param1.config.attributeT);
                  }
                  else if(param1.config.type == 28)
                  {
                     _loc7_ = param1.otherData || [];
                     _loc21_ = 0;
                     while(_loc21_ < _loc7_.length)
                     {
                        GameFrame.battleModelManager.addHatredEntity(_loc7_[_loc21_],this.gameObject,-param1.value);
                        _loc21_++;
                     }
                  }
                  else if(param1.config.type == 119)
                  {
                     _loc6_ = this._allBuffs.indexOf(param1);
                     if(_loc6_ > -1)
                     {
                        this._allBuffs.splice(_loc6_,1);
                     }
                  }
                  else if(param1.config.type == 130)
                  {
                     _loc18_ = param1.config.attributeV1 * this.userVo.hpMax;
                     _loc10_.updatePropertyByBuff(-param1.value,param1.config.attributeT);
                     _loc24_ = _loc10_.hp - _loc10_.allhpMax;
                     if(_loc24_ > 0)
                     {
                        _loc10_.updateHP(-_loc24_,false,"PropertyName.hpMax" + param1.config.id);
                     }
                  }
                  else if(param1.config.type == 131)
                  {
                     _loc6_ = this._buff_damage_to_friend.indexOf(param1);
                     if(_loc6_ > -1)
                     {
                        this._buff_damage_to_friend.splice(_loc6_,1);
                     }
                  }
                  else if(param1.config.type == 135)
                  {
                     --this._buff_can_not_dodgeNum;
                  }
               }
            }
         }
         if(param1.config.footIcon)
         {
            this._buffuis_container.remove(param1);
         }
      }
      
      override public function GoToDie() : void
      {
         var _loc10_:ManEntity = null;
         var _loc6_:SkillConfigVO = null;
         var _loc9_:int = 0;
         var _loc2_:GameObject = null;
         var _loc4_:ManEntity = null;
         _loc9_ = 0;
         _loc2_ = null;
         _loc4_ = null;
         var _loc1_:Vector.<CharEntity> = undefined;
         _loc9_ = 0;
         if(this.GetHuDunMonster())
         {
            _loc10_ = this.GetHuDunMonster().getComponent(ManEntity) as ManEntity;
            if(_loc10_)
            {
               _loc10_.userVo.SetHp(0);
            }
         }
         super.GoToDie();
         if(dieSkillConfig)
         {
            _loc6_ = dieSkillConfig;
            RelaseSkill(_loc6_,this.gameObject.Position.clone(),this.gameObject.Direction.clone());
         }
         var _loc7_:HBRigidBody = this.gameObject.getComponent(HBRigidBody) as HBRigidBody;
         if(_loc7_)
         {
            _loc7_.Destroy();
         }
         if(this._bleedBar)
         {
            this._bleedBar.visible = false;
         }
         BuffManager.getIns().removeEntityBuffs(this,null);
         if(GameFrame.battleModelManager.levelInfo && (GameFrame.battleModelManager.levelInfo.Config.isPetBrawl() || GameFrame.battleModelManager.levelInfo.Config.islh() || GameFrame.battleModelManager.levelInfo.Config.isPetPk() || GameFrame.battleModelManager.levelInfo.Config.isPetLeiTai()))
         {
            send();
         }
         else
         {
            GameFrame.juggler.delayCall(send,1);
         }
         if(_TransformingTimeUpDelay)
         {
            GameFrame.juggler.remove(_TransformingTimeUpDelay);
         }
         if(this.userVo && this.userVo.isTransforming)
         {
            this.userVo.TransformingBack();
            ApplicationFacade.getInstance().sendNotification(BattleConst.NF_TRANSFORMING,this.userVo);
         }
         if(this.userVo.isMonsterTransforming)
         {
            BattleMapBase.Ins.exitMonster(this.userVo as UserVO,this.GetPosition().x,this.GetPosition().y - 2);
         }
         var _loc5_:ManFrameControl = this.gameObject.getComponent(ManFrameControl) as ManFrameControl;
         if(_loc5_)
         {
            this.gameObject.RemoveComponent(_loc5_);
            _loc5_.Destroy();
         }
         var _loc3_:ManTransingFrameControl = this.gameObject.getComponent(ManTransingFrameControl) as ManTransingFrameControl;
         if(_loc3_)
         {
            this.gameObject.RemoveComponent(_loc3_);
            _loc3_.Destroy();
         }
         var _loc8_:WKFrameControl = this.gameObject.getComponent(WKFrameControl) as WKFrameControl;
         if(_loc8_)
         {
            this.gameObject.RemoveComponent(_loc8_);
            _loc8_.Destroy();
         }
         if(GameFrame.battleModelManager.levelInfo && GameFrame.battleModelManager.levelInfo.isXingDou)
         {
            _loc9_ = 0;
            while(_loc9_ < this.gameObject.childrensGameObject.length)
            {
               _loc2_ = this.gameObject.childrensGameObject[_loc9_];
               if(_loc2_)
               {
                  _loc4_ = _loc2_.getComponent(ManEntity) as ManEntity;
                  _loc2_.Destroy();
               }
               _loc9_++;
            }
         }
         if(this.userVo && this.userVo.isMonsterTransforming)
         {
            _loc9_ = 0;
            while(_loc9_ < this.gameObject.childrensGameObject.length)
            {
               _loc2_ = this.gameObject.childrensGameObject[_loc9_];
               if(_loc2_)
               {
                  _loc4_ = _loc2_.getComponent(ManEntity) as ManEntity;
                  if(_loc4_ && _loc4_.summonSkill && _loc4_.summonSkill.followParent)
                  {
                     _loc2_.Destroy();
                  }
               }
               _loc9_++;
            }
            if(this.userVo.charId == 200030001)
            {
               _loc1_ = GameFrame.battleModelManager.getEntitysByCharId(200030101);
               if(_loc1_.length > 0)
               {
                  _loc9_ = 0;
                  while(_loc9_ < _loc1_.length)
                  {
                     if(_loc1_[_loc9_])
                     {
                        _loc1_[_loc9_].onSummonIdleTimeUp();
                     }
                     _loc9_++;
                  }
                  _loc1_.length = 0;
               }
            }
         }
         EventManager.emit("evt_monsterDead",this.manConfig.id);
      }
      
      override public function Destroy() : void
      {
         var _loc1_:DragonBoneDisplayComponent = null;
         if(!(this is ManDispEntity))
         {
            if(this.userVo && this.userVo.isTransforming)
            {
               this.userVo.TransformingBack();
               ApplicationFacade.getInstance().sendNotification(BattleConst.NF_TRANSFORMING,this.userVo);
            }
            this.userVo.ReSet();
         }
         if(mantile)
         {
            mantile.Destroy();
         }
         _loc1_ = Display.getChildByName("emoji") as DragonBoneDisplayComponent;
         if(_loc1_)
         {
            _loc1_.Destroy();
         }
         super.Destroy();
      }
      
      override public function OnDestroy() : void
      {
         super.OnDestroy();
         if(_buffuis_container)
         {
            _buffuis_container.Destroy();
         }
         if(_fashionEff0)
         {
            _fashionEff0.Destroy();
            _fashionEff0 = null;
         }
         if(_fashionEff1)
         {
            _fashionEff1.Destroy();
            _fashionEff1 = null;
         }
         if(_assaArmature)
         {
            _assaArmature.dispose();
            _assaArmature = null;
         }
         if(this._haloMc0 && this._haloMc0.parent && this._haloMc0.parent.contains(this._haloMc0))
         {
            this._haloMc0.stop();
            this._haloMc0.parent.removeChild(this._haloMc0);
         }
         if(this._haloMc1 && this._haloMc1.parent && this._haloMc1.parent.contains(this._haloMc1))
         {
            this._haloMc1.stop();
            this._haloMc1.parent.removeChild(this._haloMc1);
         }
         if(this._mcShade && this._mcShade.parent.contains(this._mcShade))
         {
            this._mcShade.stop();
            this._mcShade.parent.removeChild(this._mcShade);
         }
         this._mcShade = null;
         this._haloMc0 = null;
         this._haloMc1 = null;
         this._buffuis_container = null;
      }
      
      public function Clear() : void
      {
         if(this.body)
         {
            this;
         }
      }
      
      private function send() : void
      {
         var _loc4_:Number = Number(NaN);
         var _loc2_:int = 0;
         var _loc1_:ReviveParam = null;
         var _loc3_:Boolean = false;
         if(this.gameObject.tag == "player")
         {
            if(GameFrame.battleModelManager.levelInfo && GameFrame.battleModelManager.levelInfo.Config.canReviveAuto)
            {
               SimpleTextLog.getIns().log2("Config.canReviveAuto=",GameFrame.battleModelManager.levelInfo.Config.canReviveAuto);
            }
            if(GameFrame.battleModelManager.levelInfo && GameFrame.battleModelManager.levelInfo.Config.canReviveAuto)
            {
               _loc4_ = GameFrame.battleModelManager.getRandom("send");
               _loc3_ = this.userVo.getReviveRatio() >= _loc4_;
               SimpleTextLog.getIns().log2("canReviveAuto=",_loc3_,this.userVo.getReviveRatio(),"rnd=" + _loc4_);
            }
            if(_loc3_)
            {
               if(_loc3_)
               {
                  _loc2_ = GameFrame.battleModelManager.levelInfo.getCanReviveNum();
                  SimpleTextLog.getIns().log2("send可以复活几次=" + _loc2_);
                  if(_loc2_ == 0)
                  {
                     _loc3_ = false;
                  }
               }
            }
         }
         if(!_loc3_)
         {
            ApplicationFacade.getInstance().sendNotification("cmdEntityDead",{
               "ga":this.gameObject,
               "userVo":userVo
            });
         }
         else
         {
            _loc1_ = new ReviveParam(true,false,false,101001001,-1,-1,false,_loc3_);
            _loc1_.SetReviveP(this.userVo.ps);
            ApplicationFacade.getInstance().sendNotification("CMD_REVIVE_PLAYER",_loc1_);
         }
      }
      
      override public function onDamageBeforeCheckDamgeToFriend(param1:Number) : Number
      {
         var _loc8_:int = 0;
         var _loc4_:BuffVO = null;
         var _loc3_:Number = Number(NaN);
         var _loc6_:int = 0;
         var _loc2_:GameObject = null;
         var _loc5_:CharEntity = null;
         var _loc7_:Number = param1;
         if(_buff_damage_to_friend && this._buff_damage_to_friend.length > 0)
         {
            _loc8_ = 0;
            while(_loc8_ < this._buff_damage_to_friend.length)
            {
               _loc4_ = this._buff_damage_to_friend[_loc8_];
               if(_loc4_ && _loc4_.otherData && _loc4_.otherData.targets)
               {
                  _loc3_ = Number(_loc4_.otherData.damgeRatio);
                  if(_loc4_.otherData.targets.length <= 1)
                  {
                     return param1 * _loc3_;
                  }
                  _loc7_ = 0;
                  _loc6_ = 1;
                  while(_loc6_ < _loc4_.otherData.targets.length)
                  {
                     _loc2_ = _loc4_.otherData.targets[_loc6_];
                     if(_loc2_)
                     {
                        _loc5_ = _loc2_.getComponent(CharEntity) as CharEntity;
                        if(_loc5_ && !_loc5_.isDie)
                        {
                           _loc5_.onDamage(-param1);
                           CommandModelManager.showAddHpNumber(_loc5_,-param1,new Point());
                        }
                     }
                     _loc6_++;
                  }
               }
               _loc8_++;
            }
         }
         return _loc7_;
      }
      
      override public function onDamage(param1:Number) : void
      {
         var _loc8_:int = 0;
         var _loc5_:BuffVO = null;
         var _loc4_:Number = Number(NaN);
         var _loc7_:int = 0;
         var _loc2_:GameObject = null;
         var _loc6_:CharEntity = null;
         var _loc3_:Number = Number(NaN);
         if(_buff_damage_to_friend && this._buff_damage_to_friend.length > 0)
         {
            _loc8_ = 0;
            while(_loc8_ < this._buff_damage_to_friend.length)
            {
               _loc5_ = this._buff_damage_to_friend[_loc8_];
               if(_loc5_ && _loc5_.otherData && _loc5_.otherData.targets)
               {
                  _loc4_ = Number(_loc5_.otherData.damgeRatio);
                  if(_loc5_.otherData.targets.length > 1)
                  {
                     _loc7_ = 1;
                     while(_loc7_ < _loc5_.otherData.targets.length)
                     {
                        _loc2_ = _loc5_.otherData.targets[_loc7_];
                        if(_loc2_)
                        {
                           _loc6_ = _loc2_.getComponent(CharEntity) as CharEntity;
                           if(_loc6_)
                           {
                              _loc6_.onDamage(param1);
                              CommandModelManager.showAddHpNumber(_loc6_,param1,new Point());
                           }
                        }
                        _loc7_++;
                     }
                     return;
                  }
                  _loc3_ = param1;
                  param1 *= _loc4_;
                  CommandModelManager.showAddHpNumber(this,param1 - _loc3_,new Point());
               }
               _loc8_++;
            }
         }
         super.onDamage(param1);
         showHpBar();
         showHurtHead(true);
      }
      
      override public function CheckProtect(param1:SkillParam, param2:Number = 1) : void
      {
         var _loc5_:int = 0;
         var _loc3_:Vector2D = null;
         if(this.userVo.isInUseProtectArmor)
         {
            return;
         }
         var _loc6_:Number = GameFrame.time;
         if(this.manConfig.useProtectAsArmor == false && _loc6_ - userVo.lastHurtedTime >= 3)
         {
            userVo.nowProScore = 0;
            userVo.passiveProScore = 0;
            GameFrame.battleModelManager.clearProtectPointSKill(this.userVo);
         }
         if(param1)
         {
            if(this.buff_protect_scoreArr.length > 0)
            {
               param2 = this.buff_protect_scoreArr[0].config.attributeV1;
            }
            GameFrame.battleModelManager.calProtectPoint(this.userVo,param1.skillConfig,param2);
         }
         if(GameData.isDevelopLocal || GameData.isDebug)
         {
            if(this.userVo.isMe && this.userVo.type == "role" && this.userVo.ps == 1)
            {
               ApplicationFacade.getInstance().sendNotification("NF_ROLE_PROTECT_SCORE",this.userVo.nowProScore);
            }
         }
         var _loc4_:int = this.manConfig.protectPoint;
         if(!(GameFrame.battleModelManager.levelInfo.Config.isPvP() || GameFrame.battleModelManager.levelInfo.Config.isPvP2() || GameFrame.battleModelManager.levelInfo.Config.isQc() || GameFrame.battleModelManager.levelInfo.Config.isQc2()))
         {
            if(this.userVo.campId == 2)
            {
               if(GameFrame.battleModelManager.levelInfo.isMultiplayer)
               {
                  _loc4_ += _loc4_ * CommonConfig.doubleProtectPoint;
               }
               else if(GameFrame.battleModelManager.levelInfo.isP2_doubleProtectPoint)
               {
                  _loc4_ += _loc4_ * CommonConfig.doubleProtectPoint;
               }
            }
         }
         if(this.userVo.nowProScore >= _loc4_)
         {
            _loc5_ = this.userVo.nowProScore;
            this.userVo.nowProScore = 0;
            this.userVo.passiveProScore = 0;
            this.userVo.nowProScorePrev = _loc5_;
            if(protectSkillConfig)
            {
               ClearCurrentAI();
               if(_stiffTimer)
               {
                  onStiffComplete();
               }
               CanAI = true;
               _isInStiff = false;
               PauseCurrentAI();
               _loc3_ = this.GetDirection().clone();
               if(this.GetCanTurnBack("protect"))
               {
                  updateManDir();
               }
               ToAttack("protect");
               if(manConfig.useProtectAsArmor)
               {
                  if(this.CurrentState != "protect")
                  {
                     this.SetDirection(_loc3_);
                     this.userVo.nowProScore = _loc5_;
                     SimpleTextLog.getIns().log("this.CurrentState!=ActionState.Protectxxxxxxxxxxxxxxxxxxxxxxx");
                  }
                  else
                  {
                     this.userVo.nowProScore = this.userVo.protectPoint;
                     this.userVo.isInUseProtectArmor = true;
                  }
               }
            }
            GameFrame.battleModelManager.resetProtectPoint(this.userVo);
         }
      }
      
      override public function get CanAI() : Boolean
      {
         if(CurrentState == "protect")
         {
            return false;
         }
         return super.CanAI;
      }
      
      protected function showHpBar() : void
      {
         var _loc1_:Number = Number(NaN);
         if(_bleedBar)
         {
            _bleedBar.visible = true;
            _loc1_ = this.userVo.hp / this.userVo.hpMax;
            if(_bleedBar.mcMask.scaleX == _loc1_)
            {
               return;
            }
            if(_loc1_ > 0 && _loc1_ < 0.04)
            {
               _loc1_ = 0.04;
            }
            if(_loc1_ <= 0)
            {
               _loc1_ = 0;
            }
            if(_loc1_ > 1)
            {
               _loc1_ = 1;
            }
            _bleedBar.mcMask.scaleX = _loc1_;
            if(_bleedBar.mcBar2)
            {
               TweenMax.to(_bleedBar.mcBar2,0.6,{"scaleX":_loc1_});
            }
            if(!this.userVo.isTeam)
            {
               if(_bleedBarInter > 0)
               {
                  clearTimeout(_bleedBarInter);
               }
               _bleedBarInter = setTimeout(hideBleedBar,2000);
            }
         }
      }
      
      public function UpdateHpBar() : void
      {
      }
      
      override protected function doIn1Second() : void
      {
         super.doIn1Second();
         if(this.userVo.isTeam)
         {
            showHpBar();
         }
      }
      
      protected function hideBleedBar() : void
      {
         if(_bleedBar && RoleConfigVO(manConfig).alwaysShowHP == false)
         {
            _bleedBar.visible = false;
         }
      }
      
      override public function toWushuan() : void
      {
         var _loc3_:SkillConfigVO = null;
         var _loc1_:int = 0;
         var _loc4_:Vector.<UserVOBase> = undefined;
         var _loc5_:int = 0;
         var _loc2_:TakeSkillParam = this.userVo.getTakeSkillByAc("skillXp");
         if(!_loc2_)
         {
            SimpleTextLog.getIns().log2("没有无双技");
         }
         if(_loc2_)
         {
            if(this.userVo.xp >= this.userVo.xpMax)
            {
               this.userVo.isUsingWuShuan = true;
               _wushuanNowTime = 0;
               if(_isInStiff)
               {
                  onStiffComplete();
               }
               _loc3_ = getSkillConfigVo("skillXp");
               if(_loc3_)
               {
                  if(_loc3_.xpType == 1)
                  {
                     _needWuShuanEffect = true;
                  }
                  else if(_loc3_.xpType == 2)
                  {
                     _needWuShuanEffect = false;
                  }
               }
               if(this.userVo.isMe == false)
               {
                  _loc1_ = 1;
                  _loc4_ = GameFrame.battleModelManager.levelInfo.users;
                  if(_loc4_)
                  {
                     _loc5_ = 0;
                     while(_loc5_ < _loc4_.length)
                     {
                        if(_loc4_[_loc5_] && _loc4_[_loc5_].isMe)
                        {
                           _loc1_ = _loc4_[_loc5_].campId;
                           break;
                        }
                        _loc5_++;
                     }
                  }
                  if(this.userVo.type == "role" && this.userVo.campId != _loc1_)
                  {
                     _needWuShuanEffect = false;
                  }
               }
               if(this.userVo.isPk)
               {
               }
               if(_loc3_.actionName != null && _loc3_.actionName != "skillXp" && _loc3_.actionName != ActionState.SkillPassive)
               {
                  ToAttack("skillXp",_loc3_.actionName);
               }
               else
               {
                  ReleaseMyBuff(_loc3_);
               }
            }
         }
      }
      
      override public function toMagicWeapon() : void
      {
         var _loc9_:Boolean = false;
         var _loc4_:MagicWeaponEntity = null;
         var _loc8_:GameObject = null;
         var _loc2_:RigidBody = null;
         var _loc5_:MagicWeaponEntity = null;
         var _loc3_:Number = Number(NaN);
         super.toMagicWeapon();
         _loc9_ = true;
         var _loc7_:Number = 0;
         var _loc6_:Vector.<GameObject> = GameObject.FindGameObjectsWithTag("magicWeapon");
         for each(var _loc1_:GameObject in _loc6_)
         {
            if(_loc1_.campId == this.gameObject.campId)
            {
               _loc5_ = _loc1_.getComponent(MagicWeaponEntity) as MagicWeaponEntity;
               if(_loc5_ && _loc5_.getFollowParentGameObject() == this.gameObject)
               {
                  if(_loc5_.canRelease())
                  {
                     _loc7_ = _loc5_.getFly();
                     _loc4_ = _loc5_;
                     _loc8_ = this.gameObject;
                     _loc2_ = this.body;
                  }
                  _loc5_.ToAttack("skill1");
               }
            }
         }
         if(_loc7_ > 0 && _loc4_)
         {
            _loc3_ = Number(_loc4_.getSkillConfigVo("skill1").custom.speed);
            if(_loc8_ == this.gameObject)
            {
               this.SwitchFly(_loc8_,_loc2_,_loc4_,_loc7_,_loc3_);
            }
         }
      }
      
      override public function Transforming(param1:Object, param2:Object, param3:int, param4:UserVO = null) : void
      {
         var _loc9_:int = 0;
         var _loc10_:int = 0;
         var _loc7_:BuffVO = null;
         super.Transforming(param1,param2,param3,param4);
         _prev1 = this._animator;
         _prev2 = this.manRes;
         _prevBodyHeight = this._bodyHeight;
         var _loc5_:int = this.gameObject.getChildIndex(this._animator.Display);
         this.gameObject.RemoveComponent(this._animator);
         this._manRes = param2 as ManResourceVO;
         this._animator = new DragonBoneAnimator();
         DragonBoneAnimator(_animator).addArmature(param1 as Armature);
         ToPlayIdle();
         gameObject.addComponent(_animator);
         gameObject.addChildAt(_animator.Display,_loc5_);
         _animator.Awake();
         var _loc8_:SkillConfigVO = getSkillConfigVo("appear");
         if(_loc8_)
         {
            ReleaseMyBuff(_loc8_);
         }
         if(param3 > 0)
         {
            _TransformingTimeUpDelay = GameFrame.juggler.delayCall(onTransformingTimeUp,param3);
         }
         ApplicationFacade.getInstance().sendNotification(BattleConst.NF_TRANSFORMING,this.userVo);
         this._bodyHeight = NaN;
         resetHeadMcsPos();
         if(param4)
         {
            if(_skillDefaultBuff && _skillDefaultBuff.length > 0)
            {
               _loc9_ = 0;
               while(_loc9_ < _skillDefaultBuff.length)
               {
                  this.putSkillDefault(param4,_skillDefaultBuff[_loc9_]);
                  _loc9_++;
               }
            }
            if(GameFrame.battleModelManager.levelInfo.isXingDou && this.gameObject.tags.indexOf("player") > -1)
            {
               if(this.buff_skill_cd && this.buff_skill_cd.length > 0)
               {
                  for each(var _loc6_:SkillConfigVO in param4.configVo.skills)
                  {
                     _loc10_ = 0;
                     while(_loc10_ < this.buff_skill_cd.length)
                     {
                        _loc7_ = this.buff_skill_cd[_loc10_];
                        if(_loc7_.config.validSkills && _loc7_.config.validSkills.length > 0)
                        {
                           if(_loc7_.config.validSkills.indexOf(String(_loc6_.id)) > -1)
                           {
                              addSkillCd(_loc6_,_loc7_.value);
                           }
                        }
                        else
                        {
                           addSkillCd(_loc6_,_loc7_.value);
                        }
                        _loc10_++;
                     }
                  }
               }
            }
         }
      }
      
      private function putSkillDefault(param1:UserVO, param2:BuffVO) : void
      {
         var _loc6_:int = 0;
         var _loc5_:int = 0;
         var _loc4_:SkillConfigVO = null;
         var _loc3_:Array = [];
         if(param2.config.validSkills && param2.config.validSkills.length > 0)
         {
            _loc3_ = param2.config.validSkills.concat();
         }
         for each(_loc4_ in param1.configVo.skills)
         {
            if(param2.config.validSkills && param2.config.validSkills.length > 0)
            {
               if(param2.config.validSkills.indexOf(String(_loc4_.id)) > -1)
               {
                  addSkillDefault(_loc4_,param2.value);
                  _loc6_ = _loc3_.indexOf(_loc4_.id);
                  if(_loc6_ > -1)
                  {
                     _loc3_.splice(_loc6_,1);
                  }
               }
            }
            else
            {
               addSkillDefault(_loc4_,param2.value);
            }
         }
         if(_loc3_.length > 0)
         {
            _loc5_ = 0;
            while(_loc5_ < _loc3_.length)
            {
               _loc4_ = this.getSkillById(_loc3_[_loc5_]);
               if(_loc4_)
               {
                  addSkillDefault(_loc4_,param2.value);
               }
               _loc5_++;
            }
         }
      }
      
      private function onTransformingTimeUp() : void
      {
         TransformingBack();
      }
      
      protected function TransformingBack() : void
      {
         if(this.deleted || isDie)
         {
            return;
         }
         var _loc1_:int = this.gameObject.getChildIndex(this._animator.Display);
         this.gameObject.RemoveComponent(this._animator);
         this._animator.Destroy();
         this._animator = _prev1;
         this._manRes = _prev2;
         this._bodyHeight = _prevBodyHeight;
         gameObject.addComponent(_animator);
         gameObject.addChildAt(this._animator.Display,_loc1_);
         _animator.Awake();
         ToPlayIdle();
         _animator.Play(CurrentState);
         this.userVo.TransformingBack();
         ApplicationFacade.getInstance().sendNotification(BattleConst.NF_TRANSFORMING,this.userVo);
         showEquip();
         resetHeadMcsPos();
      }
      
      override public function addHurtEffect(param1:Point) : void
      {
         super.addHurtEffect(param1);
         if(!param1)
         {
            param1 = new Point();
         }
         param1.x *= this.GetDirection().x;
         var _loc2_:HurtEffect = GameFrame.battleModelManager.getHurtEffectAll(param1);
         this.Display.addChild(_loc2_);
      }
      
      override protected function AnimatorPlay(param1:String) : void
      {
         super.AnimatorPlay(param1);
         if(!manRes)
         {
            return;
         }
         this.toPlayHb(param1);
      }
      
      protected function toPlayHb(param1:String) : void
      {
         var _loc3_:Vector.<ABRectConfigVO> = this.manRes.getHbRects(param1);
         var _loc2_:HBRigidBody = this.gameObject.getComponent(HBRigidBody) as HBRigidBody;
         if(_loc2_)
         {
            _loc2_.Play(this._animator,_loc3_);
            _loc2_.advanceTime(0);
         }
      }
      
      public function GetMpEnough(param1:SkillConfigVO) : Boolean
      {
         return this.getMpEnough(param1);
      }
      
      public function GetHpEnough(param1:SkillConfigVO) : Boolean
      {
         return this.getHPEnough(param1);
      }
      
      public function getNeedMp(param1:SkillConfigVO) : int
      {
         var _loc7_:Number = Number(NaN);
         var _loc4_:BuffVO = null;
         var _loc6_:int = 0;
         var _loc3_:int = this.getMp(param1);
         var _loc5_:Number = 0;
         var _loc2_:Number = 0;
         _loc6_ = 0;
         while(_loc6_ < this.buff_skill_consume_mp.length)
         {
            _loc4_ = this.buff_skill_consume_mp[_loc6_];
            if(_loc4_.config.validSkills && _loc4_.config.validSkills.length > 0)
            {
               if(_loc4_.config.validSkills.indexOf(String(param1.id)) > -1)
               {
                  _loc5_ += _loc4_.value;
               }
            }
            else
            {
               _loc2_ += _loc4_.value;
            }
            _loc6_++;
         }
         if(_loc5_ != 0)
         {
            _loc7_ = _loc5_ + _loc2_;
         }
         else
         {
            _loc7_ = _loc2_;
         }
         if(isNaN(_loc7_) == false)
         {
            _loc3_ *= 1 + _loc7_;
         }
         return _loc3_;
      }
      
      override protected function getMpEnough(param1:SkillConfigVO) : Boolean
      {
         var _loc8_:Number = Number(NaN);
         var _loc5_:BuffVO = null;
         var _loc7_:int = 0;
         var _loc4_:Boolean = true;
         var _loc3_:int = getMp(param1);
         var _loc6_:Number = 0;
         var _loc2_:Number = 0;
         _loc7_ = 0;
         while(_loc7_ < this.buff_skill_consume_mp.length)
         {
            _loc5_ = this.buff_skill_consume_mp[_loc7_];
            if(_loc5_.config.validSkills && _loc5_.config.validSkills.length > 0)
            {
               if(_loc5_.config.validSkills.indexOf(String(param1.id)) > -1)
               {
                  _loc6_ += _loc5_.value;
               }
            }
            else
            {
               _loc2_ += _loc5_.value;
            }
            _loc7_++;
         }
         if(_loc6_ != 0)
         {
            _loc8_ = _loc6_ + _loc2_;
         }
         else
         {
            _loc8_ = _loc2_;
         }
         if(isNaN(_loc8_) == false)
         {
            _loc3_ *= 1 + _loc8_;
         }
         if(this.userVo.mp < _loc3_)
         {
            _loc4_ = false;
         }
         if(param1.pvpDisable && (this.userVo.isPvP && this.userVo.isPvP2 == false))
         {
            _loc4_ = false;
         }
         return _loc4_;
      }
      
      override protected function getCdEnough(param1:SkillConfigVO) : Boolean
      {
         var _loc2_:Boolean = true;
         if(this.userVo.isRobot)
         {
            return true;
         }
         var _loc3_:Number = param1.cdper;
         if(this.userVo.isQc || this.userVo.isPvP)
         {
            _loc3_ = param1.getpkCDPer();
         }
         else if(this.userVo.isFightWorldBoss)
         {
            _loc3_ = param1.getworldBossCDPer();
         }
         if(_loc3_ < 1)
         {
            _loc2_ = false;
         }
         return _loc2_;
      }
      
      override protected function getMp(param1:SkillConfigVO) : int
      {
         var _loc2_:int = ModelManager.getMpBySkillConfig(param1);
         if(this.userVo.isRobot)
         {
            _loc2_ /= 2;
         }
         return _loc2_;
      }
      
      override protected function getHPEnough(param1:SkillConfigVO) : Boolean
      {
         var _loc2_:Boolean = true;
         if(this.userVo.isRobot)
         {
            return true;
         }
         if(this.userVo.hp < this.getNeedHp(param1))
         {
            _loc2_ = false;
         }
         return _loc2_;
      }
      
      public function getNeedHp(param1:SkillConfigVO) : int
      {
         var _loc2_:int = getHp(param1);
         if(this.userVo.isPvP)
         {
            _loc2_ *= CommonConfig.pkBaseHpMaxQualificationIndex + CommonConfig.pkLvHpMaxQualificationIndex * this.userVo.level;
         }
         else if(this.userVo.isPvP2)
         {
            _loc2_ *= CommonConfig.PVP2BaseHpMaxQualificationIndex + CommonConfig.PVP2LvHpMaxQualificationIndex * this.userVo.level;
         }
         else if(this.userVo.isPk || this.userVo.isQc)
         {
            _loc2_ *= CommonConfig.pkHpMaxQualificationIndex;
         }
         if(_loc2_ > 0)
         {
         }
         return _loc2_;
      }
      
      override protected function getHp(param1:SkillConfigVO) : int
      {
         return ModelManager.getHpBySkillConfig(param1);
      }
      
      private function get mantile() : *
      {
         return this._manTitle || this._manTitle2;
      }
      
      protected function createWuDiEffect(param1:Number) : void
      {
         if(getNeedWudiEffect())
         {
            if(this.isWudi())
            {
               this.gameObject.alpha = 0.5;
            }
            else if(this.gameObject.alpha != 1 && !isDie)
            {
               this.gameObject.alpha = 1;
            }
         }
         else if(this.gameObject.alpha != 1 && !isDie)
         {
            this.gameObject.alpha = 1;
         }
      }
      
      protected function getNeedWudiEffect() : Boolean
      {
         if(manConfig && manConfig.superMan)
         {
            return false;
         }
         if(manConfig && manConfig.wuDiAlpha == false)
         {
            return false;
         }
         return _needWudiEffect;
      }
      
      protected function createWuShuanEffect(param1:Number) : void
      {
         var _loc2_:int = 0;
         var _loc7_:BitmapData = null;
         var _loc6_:Matrix = null;
         var _loc4_:Texture = null;
         var _loc5_:WuShuanImage = null;
         var _loc3_:GameObject = null;
         if(userVo.isUsingWuShuan == false || isDie)
         {
            return;
         }
         if(needWuShuanEffect() == false)
         {
            return;
         }
         _wushuanNowTime += param1;
         if(_wushuanNowTime >= 0.2)
         {
            _wushuanNowTime -= 0.2;
            _loc2_ = this.getWuShuanEffectWidth();
            _loc7_ = new BitmapData(_loc2_,_loc2_,true,0);
            _loc6_ = new Matrix();
            _loc6_.ty = _loc2_ - 60;
            _loc6_.tx = _loc7_.width / 2;
            _loc6_.a = this.gameObject.scaleX;
            _loc7_.draw(this.gameObject,_loc6_);
            _loc4_ = new Texture(_loc7_);
            _loc4_.pivot = new Point(-_loc7_.width / 2,-_loc6_.ty);
            _loc5_ = new WuShuanImage(_loc4_);
            _loc3_ = new GameObject();
            _loc3_.zSort = this.gameObject.zSort - 100 + _tind;
            _loc3_.addComponent(_loc5_);
            _loc3_.Position = new Vector2D(this.GetPosition().x,this.GetPosition().y);
            GameFrame.scene.addChild(_loc3_);
            _tind += 1;
         }
      }
      
      protected function getWuShuanEffectWidth() : int
      {
         return 240;
      }
      
      protected function needWuShuanEffect() : Boolean
      {
         return _needWuShuanEffect;
      }
      
      protected function createWuShuanEffect2() : void
      {
         if(userVo.isUsingWuShuan == false)
         {
            if(this.gameObject.filters && this.gameObject.filters.length > 0)
            {
               this.gameObject.filters = null;
               _tind = 0;
               _glowStep = 0;
               _glowdir = 1;
            }
            return;
         }
         if(needWuShuanEffect() == false)
         {
            return;
         }
         var _loc1_:Array = [16723968,47871,16287743,4380672,16774656];
         var _loc2_:int = 0;
         var _loc3_:uint = this.manConfig.xpColor;
         this.gameObject.filters = [new GlowFilter(_loc3_,1,10 + _glowStep,10 + _glowStep,1,2)];
         _glowStep += _glowdir;
         if(_glowStep >= 30)
         {
            _glowdir *= -1;
         }
         else if(_glowStep < 0)
         {
            _glowdir = 1;
         }
      }
      
      protected function createBaiTiEffect(param1:Number) : void
      {
         if(userVo.isUsingWuShuan || isDie || RoleConfigVO(manConfig).showBatiEff == false)
         {
            if(_batiEffect)
            {
               _batiEffect.Destroy();
            }
            _batiEffect = null;
            return;
         }
         if(isBati())
         {
            if(!_batiEffect)
            {
               _batiEffect = new ColorFilterAnimation(this._animator.Display,0.3,[16711680,16776960],this._filters);
            }
            _batiEffect.advanceTime(param1);
         }
         else
         {
            if(_batiEffect)
            {
               _batiEffect.Destroy();
            }
            _batiEffect = null;
         }
      }
      
      protected function createHideEffect(param1:Number) : void
      {
      }
      
      override public function OnSummon(param1:GameObject) : void
      {
         super.OnSummon(param1);
      }
      
      override public function GetWalkSpeed() : Number
      {
         return MaxSpeed + MaxSpeed * this.userVo.getBuffProperty("speed");
      }
      
      override public function GetRunSpeed() : Number
      {
         var _loc1_:Number = super.GetRunSpeed();
         return _loc1_ + _loc1_ * this.userVo.getBuffProperty("speed");
      }
      
      override public function GetHpPer() : Number
      {
         if(this.userVo && this is RoleTownEntity)
         {
            return 0;
         }
         return UserVO(this.userVo).hp / UserVO(this.userVo).allhpMax;
      }
      
      override public function getFollowEntity() : IAIUnit
      {
         var _loc1_:CharEntity = null;
         var _loc4_:GameObject = null;
         var _loc3_:GameObject = null;
         if(this.gameObject.parentGameObject)
         {
            _loc1_ = this.gameObject.parentGameObject.getComponent(CharEntity) as CharEntity;
            if(!_loc1_ && this.gameObject.parentUserVo)
            {
               _loc4_ = GameFrame.battleModelManager.getEntityByUservoId(this.gameObject.parentUserVo.Id);
               if(_loc4_)
               {
                  _loc1_ = _loc4_.getComponent(CharEntity) as CharEntity;
               }
            }
            return _loc1_;
         }
         var _loc5_:Vector.<GameObject> = GameObject.FindGameObjectsWithTag("player");
         for each(var _loc2_:GameObject in _loc5_)
         {
            _loc1_ = _loc2_.getComponent(CharEntity) as CharEntity;
            if(_loc1_)
            {
               if(!(this.userVo is PetUserVO))
               {
                  _loc3_ = _loc2_;
                  break;
               }
               if(_loc1_.userVo == PetUserVO(this.userVo).playerUserVo)
               {
                  _loc3_ = _loc2_;
                  break;
               }
               if(_loc1_.userVo.isMonsterTransforming && PetUserVO(this.userVo).playerUserVo == UserVO(_loc1_.userVo).playerUserVo)
               {
                  _loc3_ = _loc2_;
                  break;
               }
            }
         }
         if(_loc3_)
         {
            return _loc3_.getComponent(CharEntity) as CharEntity;
         }
         return super.getFollowEntity();
      }
      
      override public function getSkillCurrentCd(param1:String) : Number
      {
         var _loc2_:SkillConfigVO = getSkillByAc(param1);
         return _loc2_.curCd;
      }
      
      public function playSound(param1:String) : void
      {
         var _loc2_:int = 0;
         var _loc4_:ResourceVO = null;
         var _loc3_:String = null;
         var _loc5_:SoundChannel = null;
         try
         {
            _loc2_ = this.userVo.configVo.resourceId;
            _loc4_ = ResourceManager.getIns().getResourceByID(_loc2_);
            if(_loc4_)
            {
               _loc3_ = _loc4_.sound;
               if(_loc3_ && _loc3_ != "" && param1 != "")
               {
                  _loc3_ = _loc4_.getSoundUrl();
                  _loc5_ = MusicManager.getIns().playSoundEffect(_loc3_,param1);
                  _currentStateSound[param1] = _loc5_;
               }
            }
         }
         catch(error:Error)
         {
         }
      }
      
      public function playLoopSound(param1:String) : SoundChannel
      {
         var _loc2_:int = 0;
         var _loc4_:ResourceVO = null;
         var _loc3_:String = null;
         try
         {
            _loc2_ = this.userVo.configVo.resourceId;
            _loc4_ = ResourceManager.getIns().getResourceByID(_loc2_);
            if(_loc4_)
            {
               _loc3_ = _loc4_.sound;
               if(_loc3_ && _loc3_ != "" && param1 != "")
               {
                  _loc3_ = _loc4_.getSoundUrl();
                  return MusicManager.getIns().playLoopSoundEffect(_loc3_,param1);
               }
            }
         }
         catch(error:Error)
         {
         }
         return null;
      }
      
      override protected function onStiff() : void
      {
         super.onStiff();
         showHurtHead(true);
      }
      
      private function showHurtHead(param1:Boolean) : void
      {
         var _loc2_:Bone = null;
         var _loc3_:Bone = null;
         if(this._animator is DragonBoneAnimator && DragonBoneAnimator(this._animator).armature)
         {
            _loc2_ = DragonBoneAnimator(this._animator).armature.getBone("head");
            _loc3_ = DragonBoneAnimator(this._animator).armature.getBone("head1");
            if(_loc2_)
            {
               _loc2_.visible = param1;
               if(_loc3_)
               {
                  _loc3_.visible = param1;
               }
               if(_showHeadTimer)
               {
                  GameFrame.juggler.remove(_showHeadTimer);
                  _showHeadTimer = null;
               }
               _showHeadTimer = new DelayedCall(onShowHeadTimerComplete,0.1);
               GameFrame.juggler.add(_showHeadTimer);
            }
         }
      }
      
      private function onShowHeadTimerComplete() : void
      {
         showHurtHead(false);
         GameFrame.juggler.remove(_showHeadTimer);
         _showHeadTimer = null;
      }
      
      override protected function onStiffComplete() : void
      {
         super.onStiffComplete();
         showHurtHead(false);
      }
      
      override public function GetHasSkill(param1:String) : Boolean
      {
         return getSkillConfigVo(param1) != null;
      }
      
      public function ShowBleedBar() : void
      {
         var _loc1_:Class = null;
         _loc1_ = null;
         if(!_bleedBar)
         {
            _loc1_ = AssetManager.getIns().getClass("mission","monsterBleedBar") as Class;
            if(this.userVo.isPvP2)
            {
               _loc1_ = AssetManager.getIns().getClass("qc","pvp2MeBleedBar") as Class;
               if(this.userVo.isEnemy)
               {
                  _loc1_ = AssetManager.getIns().getClass("qc","pvp2OtherBleedBar") as Class;
               }
            }
            else if(this.manConfig.hpBarLink)
            {
               _loc1_ = AssetManager.getIns().getClass("mission",this.manConfig.hpBarLink[0]) as Class;
               if(this.manConfig.hpBarLink.length > 1)
               {
                  ApplicationFacade.getInstance().sendNotification("NF_ADD_OTHER_PLAYER_INFO",{
                     "userVo":this.userVo,
                     "assetLink":this.manConfig.hpBarLink[1]
                  });
               }
            }
            _bleedBar = new _loc1_();
            if(!manConfig.hpBarOffset)
            {
               manConfig.hpBarOffset = new Point(0,-100);
            }
            _bleedBar.x += manConfig.hpBarOffset.x;
            _bleedBar.y += manConfig.hpBarOffset.y;
            _bleedBar.mcMask.scaleX = 1;
            Display.addChild(_bleedBar);
         }
      }
      
      override public function GetPowerFull() : Boolean
      {
         return UserVO(this.userVo).currPowerNum >= this.userVo.configVo.powerMax;
      }
      
      override public function GetPowerEmpty() : Boolean
      {
         return UserVO(this.userVo).currPowerNum <= 0;
      }
      
      public function SetAttackCountToDead(param1:int) : void
      {
         _attackCountToDead = param1;
      }
      
      override protected function onAnimationPlayCompleteAfter() : void
      {
         super.onAnimationPlayCompleteAfter();
         if(_attackCountToDead > 0)
         {
            _attackCountToDead -= 1;
            if(_attackCountToDead <= 0)
            {
               GoToDie();
            }
         }
      }
      
      public function setOther(param1:Object) : void
      {
         _otherData = param1;
      }
      
      override public function getHitPointV() : Vector2D
      {
         var _loc1_:Number = Number(NaN);
         if(!_hitp)
         {
            if(this.userVo && this.userVo.configVo && this.userVo.configVo.bodyRec)
            {
               _loc1_ = this.userVo.configVo.bodyRec.x + this.userVo.configVo.bodyRec.width / 2;
               if(this.GetDirection().x == -1)
               {
                  _loc1_ = -this.userVo.configVo.bodyRec.right + this.userVo.configVo.bodyRec.width / 2;
               }
               _hitp = new Vector2D(_loc1_,this.userVo.configVo.bodyRec.y + this.userVo.configVo.bodyRec.height / 2 + this.userVo.configVo.bodyRec.height / 4);
            }
            else
            {
               _hitp = Vector2D.zero;
            }
         }
         return _hitp;
      }
      
      override public function onAttacked(param1:SkillParam, param2:EntityBase, param3:AttackInfoVO) : void
      {
         var _loc5_:Number = Number(NaN);
         var _loc4_:GameObject = null;
         var _loc7_:Ts = null;
         var _loc6_:TakeSkillParam = null;
         super.onAttacked(param1,param2,param3);
         ++this.userVo.nowSkillHit;
         if(param2 && param2.userVo && param2.userVo.isDie && param2.userVo.configVo.friendlyAiId > 0)
         {
            _loc5_ = BattleModelManager.getIns().getRandom("ts");
            if(_loc5_ > 0.15)
            {
               return;
            }
            if(this.userVo.addXpUservo && (this.userVo.charId == 2042 || this.userVo.charId == 2043 || this.userVo.charId == 2052 || this.userVo.charId == 2053))
            {
               _loc4_ = BattleModelManager.getIns().getEntityByUserVo(this.userVo.addXpUservo);
               if(_loc4_)
               {
                  _loc7_ = _loc4_.getComponent(ManEntity) as Ts;
                  _loc6_ = UserVO(this.userVo.addXpUservo).getTakeSkillByAc(ActionState.SkillPassive);
                  if(_loc6_.skid == 1302210 && param1.skillConfig.type == 1)
                  {
                     _loc7_.summon([param2.userVo.charId],param2.userVo.configVo.friendlyAiId);
                  }
               }
            }
         }
      }
      
      public function showManTitle(param1:String, param2:Number = -160) : void
      {
         var _loc4_:int = 0;
         var _loc3_:DragonBoneDisplayComponent = null;
         if(mantile)
         {
            _loc4_ = _headMcs.indexOf(mantile);
            if(_loc4_ > -1)
            {
               _headMcs.splice(_loc4_,1);
            }
            resetHeadMcsPos();
            mantile.Destroy();
         }
         _manTitle = null;
         _manTitle2 = null;
         if(!param1)
         {
            return;
         }
         if(this.userVo && UserVO(this.userVo).showTitle != 1)
         {
            return;
         }
         if(param1.indexOf(".swf") != -1)
         {
            _loc3_ = new DragonBoneDisplayComponent();
            _loc3_.load(param1,resetHeadMcsPos);
            Display.addChild(_loc3_);
            _headMcs.unshift(_loc3_);
            _manTitle2 = _loc3_;
         }
         else
         {
            _manTitle = new IconSprite(param1,resetHeadMcsPos);
            Display.addChild(_manTitle);
            _headMcs.unshift(_manTitle);
         }
         resetHeadMcsPos();
      }
      
      override public function GetLastHasAttacked() : Boolean
      {
         return this.userVo.nowSkillHit > 0;
      }
      
      override public function GetXpFull() : Boolean
      {
         return this.userVo.xp >= this.userVo.xpMax;
      }
      
      override public function GotoWushuan(param1:String) : void
      {
         toWushuan();
      }
      
      override public function GotoUseMagicWeapon() : void
      {
         toMagicWeapon();
      }
      
      override public function GetManInMagicWeaponSkill() : Boolean
      {
         var _loc5_:MagicWeaponEntity = null;
         var _loc7_:SkillConfigVO = null;
         var _loc1_:Boolean = false;
         var _loc6_:Vector.<GameObject> = undefined;
         var _loc9_:int = 0;
         var _loc3_:CharEntity = null;
         var _loc4_:Boolean = false;
         var _loc8_:Vector.<GameObject> = GameObject.FindGameObjectsWithTag("magicWeapon");
         for each(var _loc2_:GameObject in _loc8_)
         {
            if(_loc2_.campId == this.gameObject.campId)
            {
               _loc5_ = _loc2_.getComponent(MagicWeaponEntity) as MagicWeaponEntity;
               if(_loc5_ && _loc5_.getFollowParentGameObject() == this.gameObject)
               {
                  _loc7_ = _loc5_.getSkillConfigVo("skill1");
                  if(_loc7_)
                  {
                     _loc1_ = false;
                     _loc6_ = GameObject.FindGameObjectsByNoCampIdMan(this.gameObject.campId);
                     _loc9_ = 0;
                     while(_loc9_ < _loc6_.length)
                     {
                        _loc3_ = _loc6_[_loc9_].getComponent(CharEntity) as CharEntity;
                        if(_loc3_ && _loc3_.isHide == false)
                        {
                           _loc1_ = GameFrame.battleModelManager.checkInRance(this.gameObject.Position,_loc6_[_loc9_].Position,this.gameObject.Direction,_loc7_.atkRange,_loc6_[_loc9_].rect);
                           if(_loc1_)
                           {
                              break;
                           }
                        }
                        _loc9_++;
                     }
                     return _loc1_;
                  }
               }
            }
         }
         return _loc4_;
      }
      
      override public function getMagicWeaponAtkRange() : Rectangle
      {
         var _loc2_:MagicWeaponEntity = null;
         var _loc3_:SkillConfigVO = null;
         var _loc4_:Vector.<GameObject> = GameObject.FindGameObjectsWithTag("magicWeapon");
         for each(var _loc1_:GameObject in _loc4_)
         {
            if(_loc1_.campId == this.gameObject.campId)
            {
               _loc2_ = _loc1_.getComponent(MagicWeaponEntity) as MagicWeaponEntity;
               if(_loc2_ && _loc2_.getFollowParentGameObject() == this.gameObject)
               {
                  _loc3_ = _loc2_.getSkillConfigVo("skill1");
                  if(_loc3_)
                  {
                     return _loc3_.atkRange;
                  }
               }
            }
         }
         return null;
      }
      
      override public function GetParent() : IAIUnit
      {
         var _loc1_:* = null;
         if(this.gameObject.parentGameObject)
         {
            return this.gameObject.parentGameObject.getComponent(CharEntity) as CharEntity;
         }
         return null;
      }
      
      override public function CheckRing(param1:SkillParam) : void
      {
         var _loc7_:Boolean = false;
         var _loc2_:SkillConfigVO = null;
         var _loc6_:EquipmentVo = null;
         var _loc4_:Array = null;
         var _loc12_:int = 0;
         var _loc9_:int = 0;
         var _loc11_:Object = null;
         var _loc5_:Number = Number(NaN);
         var _loc3_:Array = null;
         var _loc14_:Number = Number(NaN);
         var _loc8_:Boolean = false;
         if(param1 && param1.noCheckRing)
         {
            return;
         }
         _loc7_ = false;
         if(!UserVO(this.userVo))
         {
            return;
         }
         if(UserVO(this.userVo).isRobot && UserVO(this.userVo).isUnionBossFriend)
         {
            return;
         }
         if(!UserVO(this.userVo).equipments)
         {
            return;
         }
         if(param1.skillConfig.ringMaxCount > -1)
         {
            if(this.userVo.isPvP)
            {
               if(param1.skillConfig.ringCount >= param1.skillConfig.pvpRingMaxCount)
               {
                  return;
               }
            }
            else if(param1.skillConfig.ringCount >= param1.skillConfig.ringMaxCount)
            {
               return;
            }
         }
         var _loc13_:ItemVo = UserVO(this.userVo).equipments.ornament;
         if(_loc13_)
         {
            _loc6_ = ItemVoManager.getIns().getConfigVoById(_loc13_.id) as EquipmentVo;
            _loc4_ = _loc6_.skillId;
            _loc12_ = 0;
            while(_loc12_ < _loc4_.length)
            {
               _loc9_ = int(_loc4_[_loc12_]);
               if(_loc9_ > 0)
               {
                  _loc2_ = SkillModelManager.getIns().getSkillConfigVOByID(_loc9_);
                  if(_loc2_)
                  {
                     _loc11_ = {
                        "ring":true,
                        "trigger":0.1,
                        "buffId":8001901
                     };
                     _loc11_ = _loc2_.custom;
                     if(_loc11_ && _loc11_.ring)
                     {
                        _loc5_ = Number(_loc11_.trigger);
                        if(_loc11_.hasOwnProperty("specialRingRatio"))
                        {
                           for(var _loc10_:Number in _loc11_.specialRingRatio)
                           {
                              _loc3_ = _loc11_.specialRingRatio[_loc10_];
                              if(_loc3_.indexOf(param1.skillConfig.id) > -1)
                              {
                                 _loc5_ = _loc10_;
                                 break;
                              }
                           }
                        }
                        _loc14_ = param1.skillConfig.GetSkillDefault() * _loc5_;
                        _loc14_ = (param1.skillConfig.ringDefault || 0) * _loc5_;
                        if(this.userVo.isPvP)
                        {
                           _loc14_ = (param1.skillConfig.pvpRingDefault || 0) * _loc5_;
                        }
                        if(isNaN(param1.ringRatio))
                        {
                           param1.ringRatio = _loc14_;
                        }
                        else
                        {
                           _loc14_ = param1.ringRatio;
                        }
                        _loc8_ = false;
                        if(_loc11_.hasOwnProperty("isSingle"))
                        {
                           _loc8_ = Boolean(_loc11_.isSingle);
                        }
                        SimpleTextLog.getIns().log2("1111111skill.ringNum=" + param1.ringNum,"ratio=" + _loc14_);
                        if(param1.ringNum == 0 && BattleModelManager.getIns().getRandom("ring") <= _loc14_)
                        {
                           param1.ringNum = 1;
                           RelaseSkill(_loc2_,this.GetPosition().clone(),this.gameObject.Direction.clone());
                           relaseRingBuff(_loc2_);
                           ++param1.skillConfig.ringCount;
                           while(param1.ringRatio > 1)
                           {
                              param1.ringRatio -= 1;
                              SimpleTextLog.getIns().log2("2222222skill.ringNum=" + param1.ringNum,"ratio=" + _loc14_);
                              if(BattleModelManager.getIns().getRandom("ring") <= param1.ringRatio)
                              {
                                 RelaseSkill(_loc2_,this.GetPosition().clone(),this.gameObject.Direction.clone());
                                 relaseRingBuff(_loc2_);
                                 ++param1.skillConfig.ringCount;
                              }
                           }
                        }
                        if(_loc8_)
                        {
                           param1.ringNum = 1;
                        }
                     }
                  }
               }
               _loc12_++;
            }
         }
      }
      
      private function relaseRingBuff(param1:SkillConfigVO) : void
      {
         var _loc2_:Array = null;
         var _loc3_:int = 0;
         if(param1.buffId && param1.buffId.length > 0)
         {
            _loc2_ = param1.getOtherBuff();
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
      }
      
      override protected function addAddDamage() : void
      {
         var _loc2_:int = 0;
         var _loc1_:BuffVO = null;
         super.addAddDamage();
         _addDamage = 0;
         if(buff_hide)
         {
            _addDamage += buff_hide.config.attributeV1;
         }
         if(_buff_hides.length > 0)
         {
            _loc2_ = 0;
            while(_loc2_ < _buff_hides.length)
            {
               _loc1_ = _buff_hides[_loc2_];
               _addDamage += _loc1_.config.attributeV1;
               _loc2_++;
            }
         }
      }
      
      override public function SetAddDamage(param1:Number) : void
      {
         super.SetAddDamage(param1);
         _addDamage = param1;
      }
      
      override public function GetAddDamage() : Number
      {
         return int(_addDamage);
      }
      
      public function ReleasePropSkill(param1:Number, param2:String, param3:int, param4:int, param5:Boolean, param6:Number, param7:Object) : void
      {
         var _loc9_:RoleConfigVO = null;
         var _loc8_:SkillParam = new SkillParam();
         _loc8_.x = _loc8_.y = 0;
         _loc8_.type = 9;
         _loc8_.arrowNum = 1;
         _loc8_.shootFrame = 0;
         _loc8_.summonMonster = param1;
         _loc8_.summonCoord = new Rectangle(0,0,0,0);
         _loc8_.summonCoordType = 1;
         _loc8_.summonExistCount = param4;
         _loc8_.summonDeadWay_AttackAfter = param5;
         _loc8_.summonDeadWay_Idle = param6;
         _loc8_.summonToAttack = param2;
         _loc8_.otherdata = param7;
         if(param3 == 0)
         {
            _loc9_ = ManModelManager.getIns().getManById(param1);
            if(_loc9_)
            {
               _loc8_.summonWuDi = _loc9_.superMan;
               _loc8_.isSummonItem = _loc8_.summonWuDi;
            }
         }
         if(param7.summonCoord)
         {
            _loc8_.summonCoord = param7.summonCoord;
         }
         if(param7.summonCoordType)
         {
            _loc8_.summonCoordType = param7.summonCoordType;
         }
         addSkillEntity(_loc8_,this.GetPosition().clone(),this.GetDirection().clone(),null,0);
      }
      
      override protected function onManInFloorReset(param1:Vector2D) : void
      {
         super.onManInFloorReset(param1);
         if(this._body)
         {
            param1 = param1.clone();
            this.gameObject.setPosition(param1);
         }
      }
      
      public function OnSummonAfter() : void
      {
      }
      
      override public function GetAddDamageByYunXianBuff(param1:Number) : Number
      {
         var _loc6_:int = 0;
         var _loc2_:BuffVO = null;
         var _loc3_:Number = 0;
         var _loc4_:Number = 0;
         if(this._buff_yun_addDamages.length > 0)
         {
            _loc6_ = 0;
            while(_loc6_ < this._buff_yun_addDamages.length)
            {
               _loc2_ = this._buff_yun_addDamages[_loc6_];
               _loc3_ += _loc2_.attributeV1;
               _loc4_ += _loc2_.attributeV2;
               _loc6_++;
            }
            var _loc5_:Number = param1 * (1 + _loc3_) + _loc4_;
            SimpleTextLog.getIns().log3("GetAddDamageByYunXianBuff",param1,_loc5_);
            return _loc5_;
         }
         return param1;
      }
      
      override public function GetFansShangByBuff(param1:EntityBase) : Array
      {
         var _loc6_:int = 0;
         var _loc5_:BuffVO = null;
         var _loc3_:BuffConfigVO = null;
         var _loc2_:Number = 0;
         var _loc4_:Number = 0;
         _loc6_ = 0;
         while(_loc6_ < this._buff_fang_shangs.length)
         {
            _loc5_ = this._buff_fang_shangs[_loc6_];
            _loc3_ = _loc5_.config;
            if(_loc3_ && _loc3_.effectTag)
            {
               if(_loc3_.effectTag.indexOf("0") == -1)
               {
                  if(_loc3_.effectTag.indexOf(param1.gameObject.buffTagetType) >= 0)
                  {
                     _loc2_ += _loc5_.value;
                     _loc4_ += _loc3_.attributeV2;
                  }
               }
            }
            _loc6_++;
         }
         return [_loc2_,_loc4_];
      }
      
      public function getBodyRec() : Rectangle
      {
         if(manConfig && manConfig.bodyRec)
         {
            return manConfig.bodyRec;
         }
         return null;
      }
      
      public function ShowSummon(param1:Boolean) : void
      {
         var _loc2_:Class = null;
         if(!_summonIcon)
         {
            if(param1 == false)
            {
               _loc2_ = AssetManager.getIns().getClass("qc","summonArrowFriend") as Class;
            }
            else
            {
               _loc2_ = AssetManager.getIns().getClass("qc","summonArrowMe") as Class;
            }
            _summonIcon = new _loc2_();
            if(!manConfig.hpBarOffset)
            {
               manConfig.hpBarOffset = new Point(0,-120);
            }
            _summonIcon.x += manConfig.hpBarOffset.x;
            _summonIcon.y += manConfig.hpBarOffset.y;
            Display.addChild(_summonIcon);
         }
      }
      
      override public function SetHuDunMonster(param1:GameObject) : void
      {
         this._huDunMonster = param1;
      }
      
      override public function GetHuDunMonster() : GameObject
      {
         if(this._huDunMonster && this._huDunMonster.deleted == false && this._huDunMonster.isDie == false)
         {
            return this._huDunMonster;
         }
         return null;
      }
      
      public function showHalo(param1:Number) : void
      {
         var _loc2_:String = null;
         if(param1 > 0)
         {
            _loc2_ = ModelManager.getHaloRes(param1);
            AssetManager.getIns().loadAsset(_loc2_,"swf",this.onHaloComplete);
         }
         else
         {
            if(this._haloMc0 && this._haloMc0.parent && this._haloMc0.parent.contains(this._haloMc0))
            {
               this._haloMc0.parent.removeChild(this._haloMc0);
            }
            if(this._haloMc1 && this._haloMc1.parent && this._haloMc1.parent.contains(this._haloMc1))
            {
               this._haloMc1.parent.removeChild(this._haloMc1);
            }
            if(this is RoleTownEntity)
            {
               this.ShowShade();
            }
         }
      }
      
      private function onHaloComplete(... rest) : void
      {
         var _loc5_:AssetItem;
         var _loc4_:Class = null;
         var _loc2_:MovieClip = null;
         _loc4_ = null;
         _loc2_ = null;
         var _loc3_:int = 0;
         if(this.deleted)
         {
            return;
         }
         _loc5_ = rest[0];
         if(this._mcShade && this._mcShade.parent.contains(this._mcShade))
         {
            this._mcShade.parent.removeChild(this._mcShade);
         }
         this._mcShade = null;
         if(this._haloMc0 && this._haloMc0.parent && this._haloMc0.parent.contains(this._haloMc0))
         {
            this._haloMc0.parent.removeChild(this._haloMc0);
         }
         if(this._haloMc1 && this._haloMc1.parent && this._haloMc1.parent.contains(this._haloMc1))
         {
            this._haloMc1.parent.removeChild(this._haloMc1);
         }
         AssetManager.getIns().addBattle(_loc5_);
         try
         {
            _loc4_ = _loc5_.loaderInfo.applicationDomain.getDefinition("halo") as Class;
            _loc2_ = new _loc4_();
            _loc2_.cacheAsBitmap = true;
            this.gameObject.Display.addChildAt(_loc2_,0);
            this._haloMc0 = _loc2_;
            this.onAddHaloMc(_loc2_);
            _loc4_ = _loc5_.loaderInfo.applicationDomain.getDefinition("halo_1") as Class;
            _loc2_ = new _loc4_();
            _loc2_.cacheAsBitmap = true;
            _loc3_ = this._animator.Display.parent.getChildIndex(this._animator.Display);
            this.gameObject.Display.addChildAt(_loc2_,_loc3_ + 1);
            this.onAddHaloMc(_loc2_);
            this._haloMc1 = _loc2_;
         }
         catch(error:Error)
         {
         }
      }
      
      public function showFashionEffect(param1:String) : void
      {
         if(param1)
         {
            new DragonParamLoader(param1,this.onFashionEffectComplete);
         }
         else
         {
            if(this._fashionEff0)
            {
               this._fashionEff0.Destroy();
            }
            if(this._fashionEff1)
            {
               this._fashionEff1.Destroy();
            }
            _fashionEff0 = null;
            _fashionEff1 = null;
         }
      }
      
      private function onFashionEffectComplete(param1:ManResourceVO) : void
      {
         var _loc3_:DragonBoneAnimator = null;
         var _loc6_:Armature = null;
         if(this.deleted)
         {
            return;
         }
         showFashionEffect(null);
         this._fashionEff0 = new GameObject();
         this._fashionEff1 = new GameObject();
         this._fashionEff0.mouseEnabled = this._fashionEff0.mouseChildren = false;
         this._fashionEff1.mouseEnabled = this._fashionEff1.mouseChildren = false;
         this._fashionEff0.noZsort = true;
         this._fashionEff1.noZsort = true;
         var _loc4_:int = this._animator.Display.parent.getChildIndex(this._animator.Display);
         var _loc5_:int = _loc4_ - 1;
         if(_loc5_ < 0)
         {
            _loc5_ = 0;
         }
         this.gameObject.addChildAt(this._fashionEff0,_loc5_);
         this.gameObject.addChild(this._fashionEff1);
         var _loc2_:NativeFactory = param1.dragonFactory;
         _loc6_ = _loc2_.buildArmature("res");
         _loc3_ = new DragonBoneAnimator();
         _loc3_.addArmature(_loc6_);
         _loc3_.Play("idle0");
         this._fashionEff0.addComponent(_loc3_);
         _loc6_ = _loc2_.buildArmature("res");
         _loc3_ = new DragonBoneAnimator();
         _loc3_.addArmature(_loc6_);
         _loc3_.Play("idle1");
         this._fashionEff1.addComponent(_loc3_);
         this.onAddFashionEffect(this._fashionEff0);
         this.onAddFashionEffect(this._fashionEff1);
         this._fashionEff0.SetCache();
         this._fashionEff1.SetCache();
      }
      
      public function checkMaigcPassive() : void
      {
         var _loc5_:Object = null;
         var _loc4_:MazePropVO = null;
         if(!UserVO(this.userVo))
         {
            return;
         }
         if(!UserVO(this.userVo).equipments)
         {
            return;
         }
         if(!UserVO(this.userVo).equipments.amulet)
         {
            return;
         }
         var _loc6_:LevelParam = GameFrame.battleModelManager.levelInfo;
         if(_loc6_ && _loc6_.Config.closeMagicWeapon)
         {
            return;
         }
         var _loc1_:ItemVo = UserVO(this.userVo).equipments.amulet;
         var _loc2_:MagicweaponEffectVo = MagicweaponManager.getIns().getPassivityEffect(_loc1_);
         var _loc3_:Object = ItemVoManager.getIns().getConfigJsonByName("MagicweaponEffect");
         if(_loc3_ && _loc2_ && _loc2_.triggerWay == 4)
         {
            _loc5_ = _loc3_[_loc2_.id];
            if(_loc5_)
            {
               _loc4_ = new MazePropVO();
               _loc4_.type = "mazeProp";
               _loc4_.useCount = 0;
               _loc4_.totalCount = 0;
               _loc4_.amount = 1;
               _loc4_.config = _loc2_;
               _loc4_.totalCount = 0;
               MagicweaponManager.getIns().createMazeBattleItem(_loc4_,this.userVo as UserVO);
               MagicweaponManager.getIns().createMazeBattleBuff(_loc4_,this.userVo as UserVO);
            }
         }
      }
      
      override public function scaleTo(param1:Number) : void
      {
         var _loc2_:int = 0;
         super.scaleTo(param1);
         if(this._bleedBar)
         {
            _loc2_ = this.manConfig.bodySize * this._scale;
            this._bleedBar.y = -_loc2_ * 2 + this.manConfig.hpBarOffset.y;
         }
      }
      
      public function createPetelf() : void
      {
         if(this is ManDispEntity)
         {
            return;
         }
         if(this.userVo.isDie)
         {
            return;
         }
         if(UserVO(this.userVo).equipments && UserVO(this.userVo).equipments.petElf)
         {
            new Petelf(this,this.gameObject.Position.x,this.gameObject.Position.y,this.userVo.campId);
         }
      }
      
      public function removePetelf() : void
      {
         var _loc3_:int = 0;
         var _loc1_:GameObject = null;
         if(this is ManDispEntity)
         {
            return;
         }
         var _loc2_:Vector.<GameObject> = GameObject.FindGameObjectsByName("petelf_" + this.userVo.entityId);
         _loc3_ = 0;
         while(_loc3_ < _loc2_.length)
         {
            _loc1_ = _loc2_[_loc3_];
            if(_loc1_)
            {
               _loc1_.FlagDelete();
            }
            _loc3_++;
         }
      }
      
      public function getPetelf() : GameObject
      {
         var _loc3_:int = 0;
         var _loc1_:GameObject = null;
         if(this is ManDispEntity)
         {
            return null;
         }
         var _loc2_:Vector.<GameObject> = GameObject.FindGameObjectsByName("petelf_" + this.userVo.entityId);
         _loc3_ = 0;
         while(_loc3_ < _loc2_.length)
         {
            _loc1_ = _loc2_[_loc3_];
            if(_loc1_)
            {
               return _loc1_;
            }
            _loc3_++;
         }
         return null;
      }
      
      public function ShowAssa() : void
      {
         _assaUrl = AssetsURL.getAssetsUrl("ui/showassaV1");
         new DragonBone13Loader(_assaUrl,this.onDragonLoadComplete);
      }
      
      private function onDragonLoadComplete() : void
      {
         if(this.deleted)
         {
            return;
         }
         this._assaArmature = DragonBoneManager.getIns().getBuff(_assaUrl);
         this._assaArmature.animation.gotoAndPlay("idle");
         var _loc1_:Point = manConfig.assaOffset || new Point();
         this._assaArmature.display.x = _loc1_.x;
         this._assaArmature.display.y = _loc1_.y;
         this.gameObject.Display.addChild(this._assaArmature.display as DisplayObject);
      }
      
      override public function releaseMagicTG(param1:SkillParam, param2:EntityBase) : void
      {
         var _loc5_:* = null;
         var _loc11_:* = null;
         var _loc4_:* = null;
         var _loc7_:Tg = null;
         var _loc6_:String = null;
         var _loc8_:int = 0;
         if(!UserVO(this.userVo))
         {
            return;
         }
         if(!UserVO(this.userVo).equipments)
         {
            return;
         }
         if(!UserVO(this.userVo).equipments.amulet)
         {
            return;
         }
         if(param2.userVo && param2.userVo.configVo && UserModelManager.getIns().isRoleSummon(param2.userVo.configVo.id))
         {
            return;
         }
         var _loc10_:Number = 0;
         var _loc9_:Vector.<GameObject> = GameObject.FindGameObjectsWithTag("magicWeapon");
         for each(var _loc3_:GameObject in _loc9_)
         {
            if(_loc3_.campId == this.gameObject.campId)
            {
               _loc7_ = _loc3_.getComponent(MagicWeaponEntity) as Tg;
               if(_loc7_ && _loc7_.getFollowParentGameObject() == this.gameObject)
               {
                  if(param1.skillConfig && param1.skillConfig.magicweaponDefault > 0)
                  {
                     _loc6_ = "skill" + param1.skillConfig.magicweaponDefault;
                  }
                  _loc8_ = param1.skillConfig.id;
                  if(param1.skillConfig.parentSkillId > 0)
                  {
                     _loc8_ = param1.skillConfig.parentSkillId;
                  }
                  if(_loc6_)
                  {
                     _loc7_.ToAttackByRole(_loc6_,_loc8_,param2.GetPosition());
                  }
               }
            }
         }
      }
      
      private function getTgac(param1:String) : String
      {
         var _loc2_:String = null;
         if(ActionState.isAttack(param1) || ActionState.isAttack2(param1))
         {
            _loc2_ = "skill2";
         }
         else if(ActionState.isSkillKey(param1))
         {
            _loc2_ = "skill3";
            if(CurrentState == "skillXp" || CurrentState == "skillXp1" || CurrentState == "skillXp2")
            {
               _loc2_ = "skill4";
            }
         }
         return _loc2_;
      }
      
      override public function releaseMagicTGBySon(param1:SkillParam, param2:EntityBase, param3:EntityBase) : void
      {
         var _loc6_:* = null;
         var _loc12_:* = null;
         var _loc5_:* = null;
         var _loc8_:Tg = null;
         var _loc7_:String = null;
         var _loc9_:int = 0;
         if(!UserVO(this.userVo))
         {
            return;
         }
         if(!UserVO(this.userVo).equipments)
         {
            return;
         }
         if(!UserVO(this.userVo).equipments.amulet)
         {
            return;
         }
         if(param3.userVo && param3.userVo.configVo && UserModelManager.getIns().isRoleSummon(param3.userVo.configVo.id))
         {
            return;
         }
         var _loc11_:Number = 0;
         var _loc10_:Vector.<GameObject> = GameObject.FindGameObjectsWithTag("magicWeapon");
         for each(var _loc4_:GameObject in _loc10_)
         {
            if(_loc4_.campId == this.gameObject.campId)
            {
               _loc8_ = _loc4_.getComponent(MagicWeaponEntity) as Tg;
               if(_loc8_ && _loc8_.getFollowParentGameObject() == this.gameObject)
               {
                  if(param1.skillConfig && param1.skillConfig.magicweaponDefault > 0)
                  {
                     _loc7_ = "skill" + param1.skillConfig.magicweaponDefault;
                  }
                  _loc9_ = param1.skillConfig.id;
                  if(param1.skillConfig.parentSkillId > 0)
                  {
                     _loc9_ = param1.skillConfig.parentSkillId;
                  }
                  if(_loc7_)
                  {
                     _loc8_.ToAttackByRole(_loc7_,_loc9_,param3.GetPosition());
                  }
               }
            }
         }
      }
      
      public function resetMagicWeapon_tgSkill(param1:int) : void
      {
         var _loc4_:* = null;
         var _loc8_:* = null;
         var _loc3_:* = null;
         var _loc5_:Tg = null;
         if(!UserVO(this.userVo))
         {
            return;
         }
         if(!UserVO(this.userVo).equipments)
         {
            return;
         }
         if(!UserVO(this.userVo).equipments.amulet)
         {
            return;
         }
         var _loc7_:Number = 0;
         var _loc6_:Vector.<GameObject> = GameObject.FindGameObjectsWithTag("magicWeapon");
         for each(var _loc2_:GameObject in _loc6_)
         {
            if(_loc2_.campId == this.gameObject.campId)
            {
               _loc5_ = _loc2_.getComponent(MagicWeaponEntity) as Tg;
               if(_loc5_ && _loc5_.getFollowParentGameObject() == this.gameObject)
               {
                  _loc5_.ResetSkill(param1);
               }
            }
         }
      }
      
      public function SetHuDunToTarget(param1:GameObject, param2:Boolean) : void
      {
      }
      
      public function GetCanNotAddBuff() : Boolean
      {
         return false;
      }
   }
}

