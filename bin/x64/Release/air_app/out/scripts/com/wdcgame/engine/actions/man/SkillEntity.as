package com.wdcgame.engine.actions.man
{
   import com.wdcgame.engine.animation.Animator;
   import com.wdcgame.engine.animation.BuildAnimator;
   import com.wdcgame.engine.animation.DragonBoneAnimator;
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.ComponentBase;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.entitys.CharEntity;
   import com.wdcgame.engine.entitys.controls.skill.Skill10Control;
   import com.wdcgame.engine.entitys.controls.skill.Skill11Control;
   import com.wdcgame.engine.entitys.controls.skill.Skill14Control;
   import com.wdcgame.engine.entitys.controls.skill.Skill15Control;
   import com.wdcgame.engine.entitys.controls.skill.Skill16Control;
   import com.wdcgame.engine.entitys.controls.skill.Skill17Control;
   import com.wdcgame.engine.entitys.controls.skill.Skill19Contorl;
   import com.wdcgame.engine.entitys.controls.skill.Skill30Control;
   import com.wdcgame.engine.entitys.controls.skill.Skill31Control;
   import com.wdcgame.engine.entitys.controls.skill.Skill4Control;
   import com.wdcgame.engine.entitys.controls.skill.Skill5Control;
   import com.wdcgame.engine.entitys.controls.skill.Skill6Control;
   import com.wdcgame.engine.entitys.controls.skill.Skill7Control;
   import com.wdcgame.engine.entitys.controls.skill.Skill8Control;
   import com.wdcgame.engine.entitys.controls.skill.SkillControl;
   import com.wdcgame.engine.entitys.controls.skill.SkillSeekControl;
   import com.wdcgame.engine.managers.ManResourceManager;
   import com.wdcgame.engine.managers.Map;
   import com.wdcgame.engine.managers.ResourceManager;
   import com.wdcgame.engine.model.ABRectConfigVO;
   import com.wdcgame.engine.model.ManResourceVO;
   import com.wdcgame.engine.model.ResourceVO;
   import com.wdcgame.engine.model.SkillConfigVO;
   import com.wdcgame.engine.model.SkillParam;
   import com.wdcgame.engine.model.TargetPosition;
   import com.wdcgame.engine.nape.utils.BodyEntity;
   import com.wdcgame.engine.nape.utils.BodyUserData;
   import com.wdcgame.engine.nape.utils.CBTypes;
   import com.wdcgame.engine.nape.utils.CollisionGroup;
   import com.wdcgame.engine.phys.RigidBody;
   import com.wdcgame.frame.ApplicationFacade;
   import com.wdcgame.utils.MathUtils;
   import com.wdcgame.utils.Vector2D;
   import dragonBones.factories.NativeFactory;
   import flash.display.Shape;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import models.managers.BattleModelManager;
   import models.managers.CacheManager;
   import models.managers.ModelManager;
   import models.managers.UserModelManager;
   import models.vo.UserVO;
   import nape.phys.Material;
   import prefabs.controls.ManFrameControl;
   import prefabs.scripts.ManEntity;
   import viewers.container.layers.UIBattleLayerMediator;
   
   public class SkillEntity extends ComponentBase
   {
      
      public static var SkillDict:Object = {};
      
      private var _effLink:String;
      
      private var _skill:SkillParam;
      
      private var _shootTotalTime:Number = -100;
      
      private var _collider:Rectangle = new Rectangle();
      
      private var _debugshape:Shape;
      
      private var _stayTime:int;
      
      private var _oldp:Vector2D;
      
      private var _isCollided:Boolean;
      
      protected var _colliders:Vector.<BodyUserData> = new Vector.<BodyUserData>();
      
      protected var _nowFrame:int = 0;
      
      protected var _abs:Vector.<ABRectConfigVO>;
      
      protected var _followAcState:String;
      
      protected var _body:BodyEntity;
      
      protected var _startFrame:int;
      
      protected var _parent:CharEntity;
      
      protected var _parentState:String;
      
      protected var _enabled:Boolean;
      
      private var _pos:Vector2D;
      
      private var manres:ManResourceVO;
      
      private var ani:Animator;
      
      protected var rigidbody:RigidBody;
      
      private var _ga:GameObject;
      
      private var _direction:Vector2D;
      
      private var loopMode:int;
      
      private var _shootTime:Number = 0;
      
      private var _tags:Vector.<String>;
      
      private var _campid:int;
      
      public var collionGroup:int;
      
      public var collionMask:int;
      
      public var hitWallbounce:Boolean = true;
      
      public var controlScript:Class;
      
      public var damageScript:Class;
      
      private var delayTime:Number;
      
      private var _started:Boolean;
      
      private var _prefixParentStateID:Number;
      
      public var isNoShoot:Boolean;
      
      public var isInStart1:Boolean;
      
      public var timeScale:Number;
      
      public function SkillEntity(param1:CharEntity, param2:String, param3:SkillParam, param4:ManResourceVO, param5:Vector2D, param6:Vector2D, param7:Vector.<String>, param8:int)
      {
         super();
         this._campid = param8;
         if(!param4)
         {
            param4;
         }
         this.manres = param4;
         this.pos = param5;
         this._parent = param1;
         this._skill = param3;
         this._effLink = param2;
         this._direction = param6;
         this._tags = param7;
         if(param3.followParent)
         {
            _parentState = param1.CurrentState;
         }
         if(this._parent)
         {
            if(!SkillDict[this._parent.Id])
            {
               SkillDict[this._parent.Id] = [];
            }
            SkillDict[this._parent.Id].push(this);
         }
      }
      
      public static function getByParentAndEffLink(param1:CharEntity, param2:String) : SkillEntity
      {
         var _loc4_:SkillEntity = null;
         var _loc5_:int = 0;
         if(!param1)
         {
            return null;
         }
         var _loc3_:Array = SkillEntity.SkillDict[param1.Id];
         if(!_loc3_)
         {
            return null;
         }
         _loc5_ = 0;
         while(_loc5_ < _loc3_.length)
         {
            _loc4_ = _loc3_[_loc5_];
            if(_loc4_.parent.Id == param1.Id && _loc4_.effLink == param2)
            {
               return _loc4_;
            }
            _loc5_++;
         }
         return null;
      }
      
      public static function getByParents(param1:CharEntity) : Vector.<SkillEntity>
      {
         var _loc5_:int = 0;
         var _loc4_:SkillEntity = null;
         var _loc2_:Vector.<SkillEntity> = new Vector.<SkillEntity>();
         var _loc3_:Array = SkillEntity.SkillDict[param1.Id];
         if(!_loc3_)
         {
            return _loc2_;
         }
         _loc5_ = 0;
         while(_loc5_ < _loc3_.length)
         {
            _loc4_ = _loc3_[_loc5_];
            if(_loc4_.parent == param1)
            {
               _loc2_.push(_loc4_);
            }
            _loc5_++;
         }
         return _loc2_;
      }
      
      public static function Del(param1:SkillEntity) : void
      {
         var _loc4_:SkillEntity = null;
         var _loc5_:int = 0;
         var _loc2_:CharEntity = param1.parent;
         if(!_loc2_)
         {
            return;
         }
         var _loc3_:Array = SkillEntity.SkillDict[_loc2_.Id];
         if(!_loc3_)
         {
            return;
         }
         _loc5_ = 0;
         while(_loc5_ < _loc3_.length)
         {
            _loc4_ = _loc3_[_loc5_];
            if(_loc4_ == param1)
            {
               _loc3_.splice(_loc5_,1);
               break;
            }
            _loc5_++;
         }
      }
      
      public static function DelByGameObjectId(param1:int, param2:int) : void
      {
         var _loc4_:SkillEntity = null;
         var _loc5_:int = 0;
         var _loc3_:Array = SkillEntity.SkillDict[param1];
         if(!_loc3_)
         {
            return;
         }
         _loc5_ = 0;
         while(_loc5_ < _loc3_.length)
         {
            _loc4_ = _loc3_[_loc5_];
            if(_loc4_.ga && _loc4_.ga.Id == param2)
            {
               _loc3_.splice(_loc5_,1);
               break;
            }
            _loc5_++;
         }
      }
      
      public static function Clear() : void
      {
         var _loc2_:int = 0;
         for each(var _loc1_:Array in SkillDict)
         {
            _loc2_ = 0;
            while(_loc2_ < _loc1_.length)
            {
               _loc1_[_loc2_].destroyBySelf();
               _loc2_++;
            }
            _loc1_.length = 0;
         }
         SkillEntity.SkillDict = {};
      }
      
      public static function RemoveByParId(param1:int) : void
      {
         var _loc2_:Array = SkillDict[param1];
         if(!_loc2_)
         {
            return;
         }
         _loc2_.length = 0;
         delete SkillDict[param1];
      }
      
      public function get pos() : Vector2D
      {
         return _pos;
      }
      
      public function set pos(param1:Vector2D) : void
      {
         _pos = param1;
      }
      
      public function get skillParam() : SkillParam
      {
         return _skill;
      }
      
      public function set started(param1:Boolean) : void
      {
         _started = param1;
      }
      
      public function get ga() : GameObject
      {
         return _ga;
      }
      
      public function get parent() : CharEntity
      {
         return _parent;
      }
      
      public function get effLink() : String
      {
         return _effLink;
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         super.doInAdvance(param1);
         if(!this._skill)
         {
            return;
         }
         if(this._skill.lastHurtGameObject)
         {
            if(this.delayTime > 0)
            {
               this.delayTime -= param1;
               if(this.delayTime <= 0)
               {
                  start1();
               }
               return;
            }
            return;
         }
         if(this.delayTime > 0)
         {
            if(this._skill.linkParentState)
            {
               if(this._parent.currentStateID != _prefixParentStateID)
               {
                  Destroy();
                  this.isNoShoot = true;
               }
               else if(_parent.getCurrentAnimationTime() >= delayTime && this._parent.currentStateID == _prefixParentStateID)
               {
                  start1();
               }
            }
         }
      }
      
      public function start(param1:Number, param2:Number) : void
      {
         this._prefixParentStateID = param2;
         this.delayTime = param1;
         if(this._skill.linkParentState)
         {
            if(param1 <= 0)
            {
               start1();
            }
         }
         else if(param1 > 0)
         {
            GameFrame.juggler.delayCall(start1,param1 / timeScale);
         }
         else
         {
            this.start1();
         }
      }
      
      public function Fire() : void
      {
         start1();
      }
      
      protected function start1() : void
      {
         var _loc28_:int = 0;
         var _loc21_:BuildAnimator = null;
         var _loc40_:ResourceVO = null;
         var _loc22_:String = null;
         _loc40_ = null;
         _loc22_ = null;
         var _loc6_:DragonBoneAnimator = null;
         var _loc17_:NativeFactory = null;
         var _loc41_:int = 0;
         var _loc32_:String = null;
         var _loc30_:Animator = null;
         var _loc15_:NativeFactory = null;
         var _loc12_:int = 0;
         var _loc38_:Boolean = false;
         var _loc33_:GameObject = null;
         var _loc4_:Vector2D = null;
         var _loc2_:ManEntity = null;
         var _loc42_:Vector2D = null;
         var _loc9_:Vector2D = null;
         var _loc5_:int = 0;
         _loc5_ = 0;
         var _loc25_:int = 0;
         var _loc18_:SkillControl = null;
         var _loc14_:int = 0;
         var _loc16_:int = 0;
         var _loc29_:Vector2D = null;
         var _loc1_:Vector2D = null;
         var _loc10_:Vector2D = null;
         _loc10_ = null;
         var _loc3_:Number = NaN;
         _loc9_ = null;
         _loc9_ = null;
         var _loc24_:Boolean = false;
         var _loc35_:String = null;
         var _loc34_:Array = null;
         var _loc36_:int = 0;
         var _loc26_:int = 0;
         var _loc19_:String = null;
         var _loc31_:Array = null;
         _loc14_ = 0;
         _loc16_ = 0;
         var _loc39_:int = 0;
         _loc1_ = null;
         _loc10_ = null;
         GameFrame.juggler.remove(this);
         this.isInStart1 = true;
         if(!this._skill || !this._parent)
         {
            return;
         }
         if(_parentState != null)
         {
            if(this._parent.CurrentState != _parentState)
            {
               SkillEntity.Del(this);
               return;
            }
         }
         if(this._parent && this._parent.gameObject && (this._parent.gameObject.deleted || this._parent.gameObject.canNotSkill))
         {
            SkillEntity.Del(this);
            return;
         }
         if(_ga || _started || GameFrame.scene.Deleted)
         {
            SkillEntity.Del(this);
            return;
         }
         _started = true;
         if(_skill.changeTargetWhenDead)
         {
            this.calPos(pos);
         }
         if(this._skill.type == 9)
         {
            if(this._skill.summonMonster == 2032 || this._skill.summonMonster == 2052 || this._skill.summonMonster == 2053 || this._skill.summonMonster == 1700202 || this._skill.summonMonster == 1700213)
            {
               this._skill.summonSkillLevel = this._skill.skillConfig.level;
            }
            this._skill.x = this.pos.x;
            this._skill.y = this.pos.y;
            GameFrame.scene.Summon(this._skill,this._parent.gameObject);
            Destroy();
            SkillEntity.Del(this);
            return;
         }
         loopMode = 0;
         if(this._skill.shootTime > 0)
         {
            loopMode = 1;
         }
         var _loc11_:String = this._skill.type + "_+skillid=" + _skill.skillConfig.id.toString() + "_" + this._effLink;
         if(this._parent)
         {
            _loc11_ = this._parent.userVo.Id + "_" + _loc11_;
         }
         if(this._skill.replaceRule == 1)
         {
            _ga = GameObject.FindGameObjectByName(_loc11_);
            if(_ga)
            {
               _ga.Destroy();
            }
         }
         _ga = new GameObject();
         _ga.mouseEnabled = _ga.mouseChildren = false;
         _ga.name = _loc11_;
         _ga.start();
         _ga.SetCache();
         _ga.tag = "skill";
         _ga.campId = 0;
         _ga.parentGameObject = this._parent.gameObject;
         _ga.timeScale = this.timeScale;
         if(_skill.gameobjectId > 0)
         {
            _ga.Id = _skill.gameobjectId;
         }
         var _loc8_:int = 0;
         if(this._parent)
         {
            _loc8_ = this._parent.gameObject.zSort;
         }
         if(this._skill.zSort < 10)
         {
         }
         _loc8_ += this._skill.zSort;
         _ga.zSort = _loc8_;
         if(this._tags)
         {
            _loc28_ = 0;
            while(_loc28_ < this._tags.length)
            {
               _ga.addTags(this._tags[_loc28_]);
               _loc28_++;
            }
         }
         _ga.addTags(this._parent.gameObject.tag);
         if(this._skill.useParentNewestDir)
         {
            this._direction = this.parent.GetDirection().clone();
         }
         var _loc20_:Vector2D = this._direction.clone();
         if(_loc20_.x == 0)
         {
            _loc20_.x = 1;
         }
         if(!this._skill.rotationByVel)
         {
            _ga.orientation = "scalex";
         }
         if(this._skill.type == 31)
         {
            _loc20_.angle = MathUtils.jiaoDu2Hudu(this._skill.arrowAngle);
            if(_direction.x == -1)
            {
               _loc20_.angle = MathUtils.jiaoDu2Hudu(180 - this._skill.arrowAngle);
            }
         }
         else if(this._skill.arrowAngle != 0)
         {
            _loc20_.angle = MathUtils.jiaoDu2Hudu(this._skill.arrowAngle);
            if(_direction.x == -1)
            {
               _loc20_.angle = MathUtils.jiaoDu2Hudu(180 - this._skill.arrowAngle);
            }
         }
         _ga.SetDirection(this._direction.clone());
         var _loc27_:String = this._skill.type + "_+skillid=" + _skill.skillConfig.id.toString() + "_" + this._effLink + "+" + manres.Id;
         ani = CacheManager.getIns().getSkillView(_loc27_);
         var _loc13_:Boolean = true;
         if(!ani)
         {
            _loc13_ = false;
            ani = new Animator();
         }
         else
         {
            ani.Display.scaleX = 1;
            ani.Display.scaleY = 1;
            ani.Display.rotation = 0;
         }
         ani.cacheName = _loc27_;
         ani.Fps = 30;
         ani.init();
         if(manres.ArmatureNames.indexOf(this._effLink) > -1)
         {
            if(!_loc13_)
            {
               if(_skill.skillConfig && _skill.skillConfig.owner == "wing")
               {
                  _loc40_ = ResourceManager.getIns().getResourceByID(_skill.skillConfig.resourceId);
                  if(_loc40_.battle != null)
                  {
                     _loc22_ = _loc40_.getManBattleURL();
                     manres = ManResourceManager.getIns().getResourceByURL(_loc22_);
                  }
               }
               else if(_skill.skillConfig && _skill.skillConfig.owner == "weaponSpirit")
               {
                  _loc40_ = ResourceManager.getIns().getResourceByID(_skill.skillConfig.resourceId);
                  if(_loc40_.battle != null)
                  {
                     _loc22_ = _loc40_.getManBattleURL();
                     manres = ManResourceManager.getIns().getResourceByURL(_loc22_);
                  }
               }
               _loc6_ = new DragonBoneAnimator();
               _loc17_ = manres.DragonFactorys[0];
               _loc41_ = 0;
               while(_loc41_ < manres.ArmatureDragonArr.length)
               {
                  if(manres.ArmatureDragonArr[_loc41_].indexOf(this._effLink) > -1)
                  {
                     _loc17_ = manres.ArmatureDragonArr[_loc41_][0];
                     break;
                  }
                  _loc41_++;
               }
               _loc6_.addArmature(_loc17_.buildArmature(this._effLink));
               this.ani = _loc6_;
            }
            this.ani.GodAndPlay(this._effLink,loopMode);
            this.ani.cacheName = _loc27_;
            if(_skill.uiAssetLink)
            {
               _loc32_ = this._skill.type + "_+skillid=" + _skill.skillConfig.id.toString() + "_" + _skill.uiAssetLink + "+" + manres.Id;
               _loc30_ = CacheManager.getIns().getSkillView(_loc32_);
               if(!_loc30_)
               {
                  _loc30_ = new DragonBoneAnimator();
                  _loc15_ = manres.DragonFactorys[0];
                  _loc12_ = 0;
                  while(_loc12_ < manres.ArmatureDragonArr.length)
                  {
                     if(manres.ArmatureDragonArr[_loc12_].indexOf(_skill.uiAssetLink) > -1)
                     {
                        _loc15_ = manres.ArmatureDragonArr[_loc12_][0];
                        break;
                     }
                     _loc12_++;
                  }
                  _loc30_.addArmature(_loc15_.buildArmature(_skill.uiAssetLink));
                  _loc30_.Display.x = GameFrame.stage.stageWidth / 2;
                  _loc30_.Display.y = GameFrame.stage.stageHeight / 2;
               }
               _loc30_.Fps = 30;
               _loc30_.init();
               _loc30_.cacheName = _loc32_;
               _loc30_.GodAndPlay(_skill.uiAssetLink,loopMode);
               UIBattleLayerMediator(ApplicationFacade.getInstance().retrieveMediator("UIBattleLayerMediator")).getLayer0().addChild(_loc30_.Display);
               ga.addComponentNoChild(_loc30_);
            }
         }
         if(this._skill.type != 9)
         {
            if(this._skill.scaleX != 1)
            {
               ani.Display.scaleX = this._skill.scaleX;
            }
            if(this._skill.scaleY != 1)
            {
               ani.Display.scaleY = this._skill.scaleY;
            }
            if(this._skill.rotation != 0)
            {
               ani.Display.rotation = this._skill.rotation;
            }
         }
         if(!(this._skill.type == 4 || this._skill.type == 5 || this._skill.type == 8 || this._skill.type == 6 || this._skill.type == 11 || this._skill.type == 14))
         {
            if(manres.ArmatureNames.indexOf(this._effLink) <= -1)
            {
               if(!_loc13_)
               {
                  _loc21_ = new BuildAnimator(ani,manres,null,this._effLink);
                  if(manres.getTexturesByName(_effLink).length == 0)
                  {
                     throw new Error("找不到=" + _effLink + this._parent.gameObject.name);
                  }
               }
               ani.GodAndPlay(_effLink,loopMode);
            }
            _ga.addComponent(ani);
         }
         if(parent && parent.userVo)
         {
            if(UserModelManager.isBL(parent.userVo.charId))
            {
               ani.Display.filters = null;
            }
            if(_skill.skillConfig && (_skill.skillConfig.owner == "wing" || _skill.skillConfig.owner == "magicWeapon"))
            {
               _loc38_ = true;
            }
            if(parent.userVo.getIsYinYang() && !_loc38_)
            {
               if(parent.userVo.isYinYangSkillEffect)
               {
                  ani.Display.filters = ModelManager.getYinYangFilter();
               }
            }
         }
         var _loc23_:SkillParam = this._skill;
         if(_loc23_.isToTarget)
         {
            _loc33_ = GameFrame.battleModelManager.getHatredEntity(this._parent.gameObject);
            if(_loc33_ && _loc33_.deleted)
            {
               _loc33_ = null;
            }
            if(_loc33_ && _loc33_.tag == "fairy")
            {
               _loc33_ = null;
            }
            if(_loc33_ && _loc33_.tag == "weaponSpirit")
            {
               _loc33_ = null;
            }
            if(_loc33_)
            {
            }
            if(_loc23_.locatePostionType == 6)
            {
               _loc33_ = GameFrame.battleModelManager.getManInFrontNearNoMeCamp(this._parent.GetDirection().x,this._parent.campId,this._parent.GetPosition().x,this._parent.hasNoHideEffect());
            }
            if(_loc23_.locatePostionType == 15)
            {
               _loc33_ = GameFrame.battleModelManager.getManInNearView(pos,this._parent.userVo.campId,false,this._parent.hasNoHideEffect());
            }
            else if(_loc23_.locatePostionType == 31)
            {
               _loc33_ = GameFrame.battleModelManager.getManInNearView(pos,this._parent.userVo.campId == 1 ? 2 : 1,false,this._parent.hasNoHideEffect(),[this.parent.gameObject]);
            }
            if(_loc23_.locatePostionType == 151)
            {
               _loc33_ = GameFrame.battleModelManager.getManInNearView(pos,this._parent.userVo.campId,true,this._parent.hasNoHideEffect());
            }
            if(_loc33_ && _loc23_.turnDirectionByTarget)
            {
               _loc4_ = _loc33_.Position.clone();
               _loc4_.y = _loc4_.y - 60;
               _loc2_ = _loc33_.getComponent(ManEntity) as ManEntity;
               if(_loc2_)
               {
                  if(_loc2_.userVo && _loc2_.userVo.configVo && _loc2_.userVo.configVo.bodyRec)
                  {
                     _loc4_.y += 60;
                     _loc4_.y += _loc2_.userVo.configVo.bodyRec.y;
                     _loc4_.y += _loc2_.userVo.configVo.bodyRec.height / 2;
                  }
               }
               if(_loc23_.useTargetOffset)
               {
                  _loc4_ = _loc33_.Position.clone();
                  _loc4_.x = _loc4_.x + _loc23_.targetOffset.x * this._parent.GetDirection().x;
                  _loc4_.y += _loc23_.targetOffset.y;
               }
               _loc42_ = Vector2D.weak(this._parent.GetPosition().x,this._parent.GetPosition().y);
               _loc9_ = _loc4_.subtract(_loc42_);
               if(_loc23_.turnDirectionByTarget)
               {
                  this._parent.SetDirection(new Vector2D(_loc9_.x > 0 ? 1 : -1,0));
               }
            }
         }
         if(_skill.useParentPos)
         {
            pos.setXY(this._parent.GetPosition().x,this._parent.GetPosition().y);
            if(_skill.useParentPosXY)
            {
               if(this._parent.gameObject)
               {
                  pos.x += this._parent.gameObject.DirectionX * _skill.x;
               }
               else
               {
                  pos.x += ga.DirectionX * _skill.x;
               }
               pos.y += _skill.y;
            }
         }
         pos.x += _skill.arrowCenterDistanceX;
         pos.y += _skill.arrowCenterDistanceY;
         if(_skill.useLocateNewest)
         {
            pos = getLocalNewest(_skill);
            if(_skill.turnDirectionByLocalPos)
            {
               _loc5_ = 1;
               if(pos.x < this._parent.GetPosition().x)
               {
                  _loc5_ = -1;
               }
               this._parent.SetDirection(Vector2D.weak(_loc5_,0));
            }
            if(_skill.addSkillXY)
            {
               pos.x += this._parent.GetDirection().x * _skill.x;
               pos.y += _skill.y;
            }
            else if(_skill.addSkillX)
            {
               pos.x += this._parent.GetDirection().x * _skill.x;
            }
         }
         if(_skill.turnDirectionByRange && _skill.directionByRange.length > 1)
         {
            _loc5_ = 1;
            _loc25_ = 0;
            while(_loc25_ < _skill.directionByRange.length)
            {
               if(_skill.directionByRange[_loc25_])
               {
                  if(_skill.directionByRange[_loc25_].contains(pos.x,pos.y))
                  {
                     _loc5_ = _loc25_;
                     if(_loc5_ == 0)
                     {
                        _loc5_ = -1;
                     }
                  }
               }
               _loc25_++;
            }
            this._direction.x = _loc5_;
            this._parent.SetDirection(Vector2D.weak(_loc5_,0));
         }
         this._parent.OnSkillPos(pos,this.skillParam);
         _ga.Position = pos;
         var _loc7_:String = "dy";
         if(this._skill.setBody)
         {
            _loc7_ = this._skill.bodyType;
            collionGroup = this._skill.collisionGroup;
            collionMask = this._skill.collisionMask;
         }
         if(this._skill.type == 10)
         {
            collionGroup = 1;
            collionMask = 2 | 0x80 | 0x080000 | 0x100000 | 0x01000000;
         }
         var _loc37_:Boolean = true;
         if(this._skill.type == 11 || this._skill.type == 8 || this._skill.type == 5)
         {
            _loc37_ = false;
         }
         if(_loc37_)
         {
            rigidbody = new RigidBody(_loc7_,pos);
            rigidbody.position = pos;
            rigidbody.once = 1;
            rigidbody.addBoxCollider(0,0,1,1);
            rigidbody.collisionGroup = collionGroup;
            if(collionMask == 2)
            {
               rigidbody.collisionMask = -1;
            }
            else
            {
               rigidbody.collisionMask = collionMask;
            }
            rigidbody.fluidEnabled = false;
            rigidbody.fluidGroup = 0;
            if(this._skill.gravity == 0)
            {
               rigidbody.gravMass = 0;
            }
            if(this._skill.sensor)
            {
               rigidbody.setSensor(true,collionGroup,collionMask);
               rigidbody.collisionGroup = 0;
            }
            if(rigidbody.sensorGroup == 1 && rigidbody.sensorMask == -1)
            {
            }
            if(this._skill.setBody && this._skill.material0)
            {
               rigidbody.material = new Material(0,0,0,1,0);
            }
            if(this._skill.setBody && this._skill.collisionGroup == 512 && this.skillParam.collisionMask == 2)
            {
               rigidbody.addCbTypes(CBTypes.floorCbType);
               Map.getIns().addFloor(rigidbody);
               rigidbody.addCollisionMask(CollisionGroup.RAY);
               rigidbody.addCollisionMask(512);
               rigidbody.addCollisionMask(2);
            }
            _ga.addComponent(rigidbody);
         }
         if(this._skill.type == 4)
         {
            controlScript = Skill4Control;
         }
         else if(this._skill.type == 5)
         {
            controlScript = Skill5Control;
         }
         else if(this._skill.type == 6)
         {
            controlScript = Skill6Control;
         }
         else if(this._skill.type == 8)
         {
            controlScript = Skill8Control;
         }
         else if(this._skill.type == 11)
         {
            controlScript = Skill11Control;
         }
         else if(this._skill.type == 21)
         {
            controlScript = SkillSeekControl;
         }
         else if(this._skill.type == 19)
         {
            controlScript = Skill19Contorl;
         }
         else if(this._skill.type == 30)
         {
            controlScript = Skill30Control;
         }
         else if(this._skill.type == 31)
         {
            controlScript = Skill31Control;
            this._skill.followParentPostion = true;
         }
         else if(this._skill.type == 7)
         {
            controlScript = Skill7Control;
         }
         else if(this._skill.type == 14)
         {
            controlScript = Skill14Control;
         }
         else if(this._skill.type == 10)
         {
            controlScript = Skill10Control;
         }
         else if(this._skill.type == 15)
         {
            controlScript = Skill15Control;
         }
         else if(this._skill.type == 16)
         {
            controlScript = Skill16Control;
         }
         else if(this._skill.type == 17)
         {
            controlScript = Skill17Control;
         }
         if(controlScript != null)
         {
            _loc18_ = new controlScript(this._parent,this._effLink,this._skill,this.manres,this.pos,this._direction.clone(),loopMode);
            _loc18_.SetFollowState(_parentState);
            _ga.addComponent(_loc18_);
         }
         if(damageScript != null)
         {
            _ga.addComponent(new damageScript(this._skill,getDamage()));
         }
         checkIsToTargetNewest();
         if(this._skill.shootSpeed != 0)
         {
            _loc14_ = this._skill.shootSpeed * Math.cos(this._direction.angle);
            _loc16_ = this._skill.shootSpeed * Math.sin(this._direction.angle);
            if(this._skill.type == 3)
            {
               _loc16_ = -this._skill.shootSpeed;
               if(this._skill.isToTarget)
               {
                  _loc14_ = this._skill.toTargetDistance / this._skill.shootTime * (_loc14_ >= 0 ? 1 : -1);
               }
               else if(this._skill.toTargetPoint)
               {
                  _loc14_ = this._skill.toTargetDistance / this._skill.shootTime;
               }
               else if(isNaN(this._skill.throwUseShootSpeedX) == false && this._skill.throwUseShootSpeedX != 0)
               {
                  _loc14_ = this._skill.throwUseShootSpeedX * (_loc14_ >= 0 ? 1 : -1);
               }
               else if(this._skill.toTargetSummonRec)
               {
                  _loc14_ = this._skill.toTargetDistance / this._skill.shootTime;
               }
               else
               {
                  _loc14_ = this._skill.toTargetDistance / this._skill.shootTime * this._direction.x;
               }
            }
            else if(this._skill.type != 12)
            {
               if(this._skill.type == 5)
               {
                  if(this._skill.isToTarget)
                  {
                     if(this._skill.onTargetshootSpeedY2 > 0)
                     {
                        if(!this._skill.targetPostion)
                        {
                           this._skill.targetPostion = this.pos.clone();
                        }
                        _loc1_ = this._skill.targetPostion.clone();
                        if(this._skill.useTargetOffset)
                        {
                           _loc1_.x += this._skill.targetOffset.x;
                           _loc1_.y += this._skill.targetOffset.y;
                        }
                        _loc10_ = _loc1_.subtract(this._parent.gameObject.Position);
                        _loc14_ = _loc10_.x > 0 ? this._skill.shootSpeed : -this._skill.shootSpeed;
                        _loc16_ = _loc10_.y / Math.abs(_loc10_.x) * this._skill.shootSpeed;
                        if(_loc16_ > this._skill.onTargetshootSpeedY2)
                        {
                           _loc16_ = this._skill.onTargetshootSpeedY2;
                        }
                        else if(_loc16_ < this._skill.onTargetshootSpeedY)
                        {
                           _loc16_ = this._skill.onTargetshootSpeedY;
                        }
                     }
                     else if(this._skill.targetPostion)
                     {
                        _loc10_ = this._skill.targetPostion.subtract(this.pos);
                        _loc14_ = this._skill.shootSpeed * Math.cos(_loc10_.angle);
                        _loc16_ = this._skill.shootSpeed * Math.sin(_loc10_.angle);
                        _loc3_ = _loc10_.length / this._skill.shootSpeed;
                        if(_loc3_ < 0.1)
                        {
                           _loc3_ = 0.1;
                        }
                        this._skill.shootTime = _loc3_;
                     }
                  }
               }
               else if(this._skill.type == 23)
               {
                  _loc9_ = new Vector2D();
                  _loc9_ = _skill.targetPostion.clone();
                  _loc9_ = _loc9_.subtract(pos);
                  if(_skill.turnDirectionByTarget)
                  {
                     this._parent.SetDirection(new Vector2D(_loc9_.x > 0 ? 1 : -1,0));
                  }
                  this._skill.shootSpeed = _loc9_.length / this._skill.shootTime;
                  _loc14_ = this._skill.shootSpeed * Math.cos(_loc9_.angle);
                  _loc16_ = this._skill.shootSpeed * Math.sin(_loc9_.angle);
               }
               else if(this._skill.type == 8)
               {
                  pos = this._parent.GetPosition().clone();
                  _loc9_ = new Vector2D();
                  _loc24_ = false;
                  if(_skill.toTargetPoint)
                  {
                     _loc9_ = new Vector2D(_skill.toTargetPoint.x,_skill.toTargetPoint.y);
                     _loc24_ = true;
                  }
                  if(_skill.toTargetPoints && _skill.toTargetPoints != "")
                  {
                     _loc24_ = true;
                     _loc35_ = _skill.toTargetPoints;
                     _loc34_ = _loc35_.split("|");
                     _loc36_ = GameFrame.battleModelManager.getRandom("sash3") * _loc34_.length;
                     _loc26_ = 0;
                     while(_loc26_ < _loc34_.length)
                     {
                        _loc19_ = _loc34_[_loc26_];
                        _loc31_ = _loc19_.split(";");
                        if(_loc36_ == _loc26_)
                        {
                           _loc9_ = new Vector2D(_loc31_[0],_loc31_[1]);
                           break;
                        }
                        _loc26_++;
                     }
                  }
                  if(_loc24_)
                  {
                     _loc9_ = _loc9_.subtract(pos);
                     if(_skill.turnDirectionByTarget)
                     {
                        this._parent.SetDirection(new Vector2D(_loc9_.x > 0 ? 1 : -1,0));
                     }
                     this._skill.shootSpeed = _loc9_.length / (this._skill.shootTime + 0.0333);
                     _loc14_ = this._skill.shootSpeed * Math.cos(_loc9_.angle);
                     _loc16_ = this._skill.shootSpeed * Math.sin(_loc9_.angle);
                  }
               }
            }
            if(this._skill.gravity != 1)
            {
               _loc16_ += this._skill.gravity;
            }
            _ga.setMaxVelocity(Vector2D.weak(_loc14_,_loc16_));
            _loc29_ = GameFrame.normalToBodyVelocity(_loc14_,_loc16_);
            if(rigidbody)
            {
               rigidbody.Velocity = _loc29_;
            }
         }
         if(isNaN(this._skill.onTargetshootSpeedY) == false && this._skill.onTargetshootSpeedY != 0)
         {
            if(this._skill.type == 5)
            {
               _loc14_ = this._skill.shootSpeed;
               _loc16_ = this._skill.onTargetshootSpeedY;
               _loc39_ = this._skill.onTargetshootSpeedY2;
               if(this._skill.isToTarget && this._skill.locatePostionType == 27)
               {
                  this._skill.useLocateNewest = true;
                  _loc1_ = getLocalNewest(this._skill);
                  if(_loc1_)
                  {
                     if(_loc1_.y < this._parent.gameObject.Position.y + this._skill.locateFixedPostion.y)
                     {
                        _loc16_ *= -1;
                     }
                     if(isNaN(_loc39_) == false && _loc39_ > 0)
                     {
                        if(this._skill.useTargetOffset)
                        {
                           _loc1_.x += this._skill.targetOffset.x;
                           _loc1_.y += this._skill.targetOffset.y;
                        }
                        _loc10_ = _loc1_.subtract(this._parent.gameObject.Position);
                        _loc16_ = _loc10_.y / Math.abs(_loc10_.x) * this._skill.shootSpeed;
                        if(_loc16_ > this._skill.onTargetshootSpeedY2)
                        {
                           _loc16_ = this._skill.onTargetshootSpeedY2;
                        }
                        else if(_loc16_ < this._skill.onTargetshootSpeedY)
                        {
                           _loc16_ = this._skill.onTargetshootSpeedY;
                        }
                     }
                     if(this._skill.turnDirectionByTarget)
                     {
                        if(_loc1_ && _loc1_.x < this._parent.gameObject.Position.x + this._skill.locateFixedPostion.x)
                        {
                           _loc14_ *= -1;
                        }
                        this._parent.SetDirection(new Vector2D(_loc14_ > 0 ? 1 : -1,0));
                     }
                  }
               }
               ga.setMaxVelocity(Vector2D.weak(_loc14_,_loc16_));
               _loc29_ = GameFrame.normalToBodyVelocity(_loc14_,_loc16_);
               if(rigidbody)
               {
                  rigidbody.Velocity = _loc29_;
               }
            }
         }
         if(rigidbody)
         {
            rigidbody.allowRotation = this._skill.rotationByVel;
            if(_parent.GetDirection().x == -1 && this._skill.rotationByVel && this._skill.rotationMirror)
            {
               rigidbody.rotationMirror = true;
            }
         }
         if(rigidbody && rigidbody.allowRotation)
         {
            rigidbody.rotation = _direction.angle;
            if(this._skill.type == 31)
            {
               rigidbody.rotation = _loc20_.angle;
            }
            else if(this._skill.rotationMirror && this._skill.shootSpeed == 0)
            {
               if(_parent.GetDirection().x == -1)
               {
                  ga.scaleX = -1;
                  rigidbody.rotation = -_loc20_.angle;
               }
            }
         }
         _parent.OnCreateSkill(_ga,rigidbody,_skill);
         _ga.Awake();
         GameFrame.scene.addChild(_ga);
         Destroy();
         if(this._parent && this._parent.gameObject && this._parent.gameObject.noSkin)
         {
            _ga.visible = false;
         }
      }
      
      private function calPos(param1:Vector2D) : void
      {
         var _loc5_:Vector.<GameObject> = undefined;
         var _loc7_:int = 0;
         var _loc3_:GameObject = null;
         var _loc6_:ManEntity = null;
         var _loc2_:Vector2D = null;
         if(!this._skill)
         {
            return;
         }
         this.skillParam.selectMonsters ||= [];
         var _loc4_:GameObject = this.skillParam.selectMonsters[0];
         switch(this.skillParam.locatePostionType - 5)
         {
            case 0:
               if(!_loc4_ || _loc4_.isDie || _loc4_.deleted)
               {
                  this.skillParam.selectMonsters.shift();
                  _loc5_ = BattleModelManager.getIns().getManNoMeCampHatred(this.parent.gameObject);
                  _loc7_ = 0;
                  while(_loc7_ < _loc5_.length)
                  {
                     _loc3_ = _loc5_[_loc7_];
                     _loc6_ = _loc3_.getComponent(ManEntity) as ManEntity;
                     if(_loc3_ && _loc6_ && _loc6_.userVo && _loc6_.userVo.configVo.isHatredZero == false && _loc3_.tags.indexOf("man") > 1)
                     {
                        _loc4_ = _loc5_[_loc7_];
                     }
                     _loc7_++;
                  }
               }
               if(_loc4_)
               {
                  _loc2_ = _loc4_.Position.clone();
                  param1.x = _loc2_.x;
                  param1.y = _loc2_.y;
                  skillParam.selectMonsters.push(_loc4_);
               }
         }
      }
      
      private function getLocalNewest(param1:SkillParam) : Vector2D
      {
         var _loc2_:Vector.<GameObject> = undefined;
         var _loc9_:GameObject = null;
         var _loc3_:UserVO = null;
         var _loc7_:int = 0;
         var _loc13_:CharEntity = null;
         var _loc4_:UserVO = null;
         var _loc12_:Point = null;
         var _loc11_:Rectangle = null;
         _loc12_ = null;
         _loc11_ = null;
         var _loc5_:Vector2D = null;
         _loc12_ = null;
         _loc11_ = null;
         _loc12_ = null;
         _loc11_ = null;
         _loc12_ = null;
         _loc11_ = null;
         var _loc10_:Number = NaN;
         var _loc8_:Vector2D = pos.clone();
         var _loc6_:int = 0;
         if(skillParam.useLocateNewest)
         {
            if(skillParam.locatePostionType == 10 || skillParam.locatePostionType == 17 || skillParam.locatePostionType == 11 || skillParam.locatePostionType == 27)
            {
               if(GameFrame.battleModelManager.levelInfo)
               {
                  _loc7_ = 0;
                  while(_loc7_ < GameFrame.battleModelManager.levelInfo.users.length)
                  {
                     _loc3_ = GameFrame.battleModelManager.levelInfo.users[_loc7_] as UserVO;
                     if(_loc3_ && _loc3_.isDie == false && _loc3_.isNotJoinBattle == false)
                     {
                        _loc9_ = GameFrame.battleModelManager.getEntityByUserVo(_loc3_);
                        break;
                     }
                     _loc7_++;
                  }
               }
               if(!_loc9_)
               {
                  _loc9_ = UserModelManager.getIns().getPlayerHorses();
               }
               if(_loc9_)
               {
                  _loc8_ = _loc9_.Position.clone();
                  if(skillParam.locatePostionType == 17)
                  {
                     _loc8_.y = param1.y;
                  }
                  pos.x = _loc8_.x;
                  pos.y = _loc8_.y;
               }
            }
            else if(skillParam.locatePostionType == 21)
            {
               _loc9_ = skillParam.lastHurtGameObject;
               if(_loc9_)
               {
                  _loc8_ = _loc9_.Position.clone();
                  pos.x = _loc8_.x;
                  pos.y = _loc8_.y;
               }
            }
            else if(skillParam.locatePostionType == 22)
            {
               _loc9_ = skillParam.lastHurtGameObject;
               if(_loc9_)
               {
                  _loc8_ = _loc9_.Position.clone();
               }
               _loc8_.y = param1.y;
            }
            else if(skillParam.locatePostionType == 9)
            {
               _loc2_ = GameFrame.battleModelManager.getManNoMeCamp(this._parent.campId,this._parent.hasNoHideEffect());
               _loc6_ = 0;
               while(_loc6_ < _loc2_.length)
               {
                  _loc9_ = _loc2_[_loc6_];
                  if(_loc9_)
                  {
                     _loc13_ = _loc9_.getComponent(CharEntity) as CharEntity;
                     if(_loc13_ && _loc13_.userVo)
                     {
                        _loc4_ = _loc13_.userVo as UserVO;
                        if(_loc4_ && _loc4_.isRobot && _loc4_.isUnionBossFriend)
                        {
                           _loc6_++;
                           continue;
                        }
                     }
                  }
                  break;
               }
               if(_loc9_)
               {
                  _loc8_.x = _loc9_.Position.x;
               }
               _loc8_.y = param1.y;
            }
            else if(skillParam.locatePostionType == 91)
            {
               _loc2_ = GameFrame.battleModelManager.getManNoMeCamp(this._parent.campId,this._parent.hasNoHideEffect());
               _loc6_ = 0;
               if(_loc6_ < _loc2_.length)
               {
                  _loc9_ = _loc2_[_loc6_];
               }
               if(_loc9_)
               {
                  _loc8_.x = _loc9_.Position.x;
               }
               _loc8_.y = param1.y;
            }
            else if(skillParam.locatePostionType == 92)
            {
               _loc2_ = GameFrame.battleModelManager.getManNoMeCampPlayerPriority(this._parent.gameObject);
               _loc6_ = 0;
               if(_loc6_ < _loc2_.length)
               {
                  _loc9_ = _loc2_[_loc6_];
               }
               if(_loc9_)
               {
                  _loc8_.x = _loc9_.Position.x;
               }
               _loc8_.y = param1.y;
            }
            else if(skillParam.locatePostionType == 16)
            {
               _loc2_ = GameFrame.battleModelManager.getManNoMeCamp(this._parent.campId,this._parent.hasNoHideEffect());
               _loc6_ = 0;
               while(_loc6_ < _loc2_.length)
               {
                  _loc9_ = _loc2_[_loc6_];
                  if(_loc9_)
                  {
                     _loc12_ = new Point(0,0);
                     _loc12_ = _loc9_.localToGlobal(_loc12_);
                     _loc11_ = new Rectangle(0,0,940,590);
                     if(GameFrame.battleModelManager.levelInfo && GameFrame.battleModelManager.levelInfo.isMultiplayer)
                     {
                        break;
                     }
                     if(_loc11_.containsPoint(_loc12_))
                     {
                        break;
                     }
                     _loc9_ = null;
                  }
                  _loc6_++;
               }
               if(_loc9_)
               {
                  pos.x = _loc9_.Position.x;
                  pos.y = _loc9_.Position.y;
               }
            }
            else if(skillParam.locatePostionType == 61 || skillParam.locatePostionType == 63)
            {
               _loc9_ = GameFrame.battleModelManager.getManInFrontNearNoMeCamp(this._parent.GetDirection().x,this._parent.campId,this._parent.GetPosition().x,this._parent.hasNoHideEffect());
               if(_loc9_)
               {
                  if(GameFrame.battleModelManager.levelInfo && GameFrame.battleModelManager.levelInfo.isMultiplayer)
                  {
                     _loc12_ = new Point(0,0);
                     _loc12_ = _loc9_.localToGlobal(_loc12_);
                     _loc11_ = new Rectangle(0,0,940,590);
                     if(!_loc11_.containsPoint(_loc12_))
                     {
                        _loc9_ = null;
                     }
                  }
                  if(_loc9_)
                  {
                     pos.x = _loc9_.Position.x;
                     _loc8_.x = pos.x;
                  }
               }
               else if(skillParam.noTargetLocateParent)
               {
                  pos.x = this._parent.GetPosition().x;
                  _loc8_.x = pos.x;
               }
            }
            else if(skillParam.locatePostionType == 64)
            {
               _loc5_ = TargetPosition.getPos(skillParam.locatePostionType,skillParam,this.gameObject || this.parent.gameObject);
               _loc8_.setXY(_loc5_.x,_loc5_.y);
            }
            else if(skillParam.locatePostionType == 71)
            {
               _loc9_ = GameFrame.battleModelManager.getManInFrontFarNoMeCamp(this._parent.GetDirection().x,this._parent.campId,this._parent.GetPosition().x,this._parent.hasNoHideEffect());
               if(_loc9_)
               {
                  if(GameFrame.battleModelManager.levelInfo && GameFrame.battleModelManager.levelInfo.isMultiplayer)
                  {
                     _loc12_ = new Point(0,0);
                     _loc12_ = _loc9_.localToGlobal(_loc12_);
                     _loc11_ = new Rectangle(0,0,940,590);
                     if(!_loc11_.containsPoint(_loc12_))
                     {
                        _loc9_ = null;
                     }
                  }
                  if(_loc9_)
                  {
                     pos.x = _loc9_.Position.x;
                     _loc8_.x = pos.x;
                  }
               }
            }
            else if(skillParam.locatePostionType == 5)
            {
               _loc2_ = GameFrame.battleModelManager.getManNoMeCampHatred(this._parent.gameObject);
               if(_loc2_ && _loc2_.length > 0)
               {
                  _loc9_ = _loc2_[0];
               }
               else
               {
                  _loc2_ = GameFrame.battleModelManager.getManNoMeCamp(this._parent.campId,this._parent.hasNoHideEffect());
                  _loc6_ = 0;
                  while(_loc6_ < _loc2_.length)
                  {
                     _loc9_ = _loc2_[_loc6_];
                     if(_loc9_)
                     {
                        break;
                     }
                     _loc6_++;
                  }
               }
               if(_loc9_)
               {
                  pos.x = _loc9_.Position.x;
                  pos.y = _loc9_.Position.y;
                  _loc8_.x = pos.x;
                  _loc8_.y = pos.y;
               }
            }
            else if(skillParam.locatePostionType == 26 || skillParam.locatePostionType == 261 || skillParam.locatePostionType == 262 || skillParam.locatePostionType == 264 || skillParam.locatePostionType == 265)
            {
               _loc2_ = GameFrame.battleModelManager.getManNoMeCampPlayerPriority(this._parent.gameObject);
               _loc6_ = 0;
               while(_loc6_ < _loc2_.length)
               {
                  _loc9_ = _loc2_[_loc6_];
                  if(_loc9_)
                  {
                     _loc12_ = new Point(0,0);
                     _loc12_ = _loc9_.localToGlobal(_loc12_);
                     _loc11_ = new Rectangle(0,0,940,590);
                     if(GameFrame.battleModelManager.levelInfo && GameFrame.battleModelManager.levelInfo.isMultiplayer)
                     {
                        break;
                     }
                     if(GameFrame.battleModelManager.levelInfo.Config.shareScreen == false)
                     {
                        break;
                     }
                     if(_loc11_.containsPoint(_loc12_))
                     {
                        break;
                     }
                     _loc9_ = null;
                  }
                  _loc6_++;
               }
               if(skillParam.locatePostionType == 261)
               {
                  pos.y = param1.y;
                  _loc8_.y = pos.y;
               }
               if(skillParam.locatePostionType == 262)
               {
                  pos.x = param1.x;
                  _loc8_.x = pos.x;
               }
               if(_loc9_)
               {
                  pos.x = _loc9_.Position.x;
                  pos.y = _loc9_.Position.y;
                  if(skillParam.locatePostionType == 261)
                  {
                     pos.y = param1.y;
                     if(this._skill.x != 0)
                     {
                        pos.x += this.parent.GetDirection().x * this._skill.x;
                     }
                  }
                  if(skillParam.locatePostionType == 262)
                  {
                     pos.x = param1.x;
                     if(this._skill.y != 0)
                     {
                        pos.y += this.parent.GetDirection().y;
                     }
                  }
                  if(skillParam.locatePostionType == 265)
                  {
                     pos.x += param1.summonCoord.x;
                     pos.y += param1.summonCoord.y;
                     if(param1.useTargetOffsetLimitScreen)
                     {
                        try
                        {
                           if(pos.x <= this._parent.gameObject.screenRangeConfigVo.x + 100)
                           {
                              pos.x = this._parent.gameObject.screenRangeConfigVo.x + 100;
                           }
                           else if(pos.x >= this._parent.gameObject.screenRangeConfigVo.x + this._parent.gameObject.screenRangeConfigVo.width - 100)
                           {
                              pos.x = this._parent.gameObject.screenRangeConfigVo.x + this._parent.gameObject.screenRangeConfigVo.width - 100;
                           }
                           if(pos.y <= this._parent.gameObject.screenRangeConfigVo.y + 100)
                           {
                              pos.y = this._parent.gameObject.screenRangeConfigVo.y + 100;
                           }
                           else if(pos.y >= this._parent.gameObject.screenRangeConfigVo.y + this._parent.gameObject.screenRangeConfigVo.height - 100)
                           {
                              pos.y = this._parent.gameObject.screenRangeConfigVo.y + this._parent.gameObject.screenRangeConfigVo.height - 100;
                           }
                        }
                        catch(error:Error)
                        {
                        }
                     }
                  }
                  _loc8_.x = pos.x;
                  _loc8_.y = pos.y;
               }
            }
            else if(skillParam.locatePostionType == 263 || skillParam.locatePostionType == 266)
            {
               _loc2_ = GameFrame.battleModelManager.getManNoMeCampPlayerPriority(this._parent.gameObject);
               _loc6_ = 0;
               while(_loc6_ < _loc2_.length)
               {
                  _loc9_ = _loc2_[_loc6_];
                  if(_loc9_)
                  {
                     _loc12_ = new Point(_loc9_.Position.x,_loc9_.Position.y);
                     _loc11_ = new Rectangle(this._parent.gameObject.screenRangeConfigVo.x,this._parent.gameObject.screenRangeConfigVo.y,this._parent.gameObject.screenRangeConfigVo.width,this._parent.gameObject.screenRangeConfigVo.height);
                     if(_loc11_.containsPoint(_loc12_))
                     {
                        break;
                     }
                     _loc9_ = null;
                  }
                  _loc6_++;
               }
               pos.y = param1.y;
               _loc8_.y = pos.y;
               if(_loc9_)
               {
                  pos.x = _loc9_.Position.x;
                  pos.y = param1.y;
                  if(this._skill.x != 0)
                  {
                     pos.x += this.parent.GetDirection().x * this._skill.x;
                  }
                  if(skillParam.locatePostionType == 266)
                  {
                     pos.x = this._parent.gameObject.screenRangeConfigVo.x + this.parent.GetDirection().x * this._skill.x;
                     pos.y = _loc9_.Position.y;
                  }
                  _loc8_.x = pos.x;
                  _loc8_.y = pos.y;
               }
            }
            else if(skillParam.locatePostionType == 24)
            {
               _loc8_.y = param1.y;
            }
            else if(skillParam.locatePostionType == 62)
            {
               _loc9_ = GameFrame.battleModelManager.getManInFrontNearNoMeCamp(this._parent.GetDirection().x,this._parent.campId,this._parent.GetPosition().x,this._parent.hasNoHideEffect());
               if(_loc9_)
               {
                  if(isNaN(skillParam.limitXDistanceChangeX) == false)
                  {
                     _loc10_ = Math.abs(this._parent.GetPosition().x - _loc9_.Position.x);
                     if(_loc10_ < skillParam.limitXDistanceChangeX)
                     {
                        skillParam.x = 0 + skillParam.targetOffset.x;
                        _loc8_.x = _loc9_.Position.x;
                     }
                  }
                  else
                  {
                     _loc8_.x = _loc9_.Position.x;
                  }
               }
            }
            else if(skillParam.locatePostionType == 19)
            {
               _loc8_.x = this.parent.GetPosition().x;
            }
         }
         return _loc8_;
      }
      
      private function checkIsToTargetNewest() : void
      {
         var _loc7_:Vector2D = null;
         var _loc11_:GameObject = null;
         var _loc3_:Vector.<GameObject> = undefined;
         var _loc6_:int = 0;
         var _loc13_:Point = null;
         var _loc12_:Rectangle = null;
         var _loc5_:Vector.<GameObject> = undefined;
         _loc5_ = undefined;
         var _loc14_:CharEntity = null;
         var _loc4_:Vector2D = null;
         var _loc1_:ManEntity = null;
         var _loc15_:Vector2D = null;
         var _loc9_:Vector2D = null;
         var _loc16_:Vector2D = null;
         var _loc8_:Vector2D = null;
         var _loc10_:* = undefined;
         var _loc2_:Number = NaN;
         if(this._skill.isToTarget && this._skill.isToTargetNewest)
         {
            _loc11_ = GameFrame.battleModelManager.getHatredEntity(this._parent.gameObject);
            if(_loc11_ && _loc11_.deleted)
            {
               _loc11_ = null;
            }
            if(_loc11_ && _loc11_.tag == "fairy")
            {
               _loc11_ = null;
            }
            if(_loc11_ && _loc11_.tag == "weaponSpirit")
            {
               _loc11_ = null;
            }
            if(_loc11_)
            {
            }
            if(this._skill.locatePostionType == 6 || this._skill.locatePostionType == 61 || this._skill.locatePostionType == 63 || this._skill.locatePostionType == 71 || this._skill.locatePostionType == 16)
            {
               _loc7_ = this._parent.GetPosition().clone();
               _loc11_ = GameFrame.battleModelManager.getManInFrontNearNoMeCamp(this._parent.GetDirection().x,this._parent.campId,this._parent.GetPosition().x,this._parent.hasNoHideEffect());
            }
            else if(this._skill.locatePostionType == 23)
            {
               _loc7_ = this._parent.GetPosition().clone();
               _loc11_ = this._parent.gameObject;
            }
            else if(this._skill.locatePostionType == 26)
            {
               _loc3_ = GameFrame.battleModelManager.getManNoMeCampPlayerPriority(this._parent.gameObject);
               _loc6_ = 0;
               while(_loc6_ < _loc3_.length)
               {
                  _loc11_ = _loc3_[_loc6_];
                  if(_loc11_)
                  {
                     _loc13_ = new Point(0,0);
                     _loc13_ = _loc11_.localToGlobal(_loc13_);
                     _loc12_ = new Rectangle(0,0,940,590);
                     if(GameFrame.battleModelManager.levelInfo && GameFrame.battleModelManager.levelInfo.isMultiplayer)
                     {
                        break;
                     }
                     if(GameFrame.battleModelManager.levelInfo.Config.shareScreen == false)
                     {
                        break;
                     }
                     if(_loc12_.containsPoint(_loc13_))
                     {
                        break;
                     }
                     _loc11_ = null;
                  }
                  _loc6_++;
               }
            }
            else if(this._skill.locatePostionType == 112)
            {
               _loc11_ = BattleModelManager.getIns().getManMeCampByMinHp(this._parent.campId);
            }
            else if(this._skill.locatePostionType == 31)
            {
               _loc11_ = GameFrame.battleModelManager.getManInNearView(this._parent.GetPosition(),this._parent.userVo.campId == 1 ? 2 : 1,false,this._parent.hasNoHideEffect(),[this.parent.gameObject]);
            }
            if(!_loc11_ && this._parent.gameObject.getComponent(ManFrameControl))
            {
               _loc11_ = GameFrame.battleModelManager.getManInFrontNearNoMeCamp(this._parent.GetDirection().x,this._parent.campId,this._parent.GetPosition().x,this._parent.hasNoHideEffect());
               if(!_loc11_)
               {
                  _loc5_ = GameFrame.battleModelManager.getManNoMeCamp(this._parent.campId,this._parent.hasNoHideEffect());
                  if(_loc5_.length > 0)
                  {
                     _loc11_ = _loc5_[0];
                  }
               }
            }
            if(!_loc11_)
            {
               _loc5_ = GameFrame.battleModelManager.getManNoMeCamp(this._parent.campId,this._parent.hasNoHideEffect());
               if(_loc5_.length > 0)
               {
                  _loc11_ = _loc5_[0];
               }
            }
            if(this._skill.fixedTarget)
            {
               if(!this._skill.skillConfig.custom2)
               {
                  this._skill.skillConfig.custom2 = {};
               }
               if(!this._skill.skillConfig.custom2.fixedTarget && _loc11_)
               {
                  this._skill.skillConfig.custom2.fixedTarget = _loc11_;
               }
               if(this._skill.skillConfig.custom2.fixedTarget)
               {
                  _loc14_ = this._skill.skillConfig.custom2.fixedTarget.getComponent(CharEntity);
                  if(_loc14_ && _loc14_.userVo && _loc14_.userVo.isDie)
                  {
                     if(_loc11_ && _loc11_ != this._skill.skillConfig.custom2.fixedTarget)
                     {
                        this._skill.skillConfig.custom2.fixedTarget = _loc11_;
                     }
                  }
                  _loc11_ = this._skill.skillConfig.custom2.fixedTarget;
               }
            }
            if(_loc11_)
            {
               _loc4_ = _loc11_.Position.clone();
               _loc4_.y = _loc4_.y - 60;
               _loc1_ = _loc11_.getComponent(ManEntity) as ManEntity;
               if(_loc1_)
               {
                  if(_loc1_.userVo && _loc1_.userVo.configVo && _loc1_.userVo.configVo.bodyRec)
                  {
                     _loc4_.y += 60;
                     _loc4_.y += _loc1_.userVo.configVo.bodyRec.y;
                     _loc4_.y += _loc1_.userVo.configVo.bodyRec.height / 2;
                  }
               }
               if(this._skill.useLocateFixedPostion)
               {
                  if(this._skill.locateFixedPostion.x != 0)
                  {
                     _loc4_.x = this._skill.locateFixedPostion.x;
                  }
                  if(this._skill.locateFixedPostion.y != 0)
                  {
                     _loc4_.y = this._skill.locateFixedPostion.y;
                  }
               }
               if(_parent)
               {
                  _parent.onGetTargetPos(_skill,_loc11_,_loc4_);
               }
               _loc15_ = this._parent.GetPosition().clone();
               _loc9_ = this._parent.GetDirection();
               _loc16_ = Vector2D.weak(_loc15_.x + _loc9_.x * this._skill.x,_loc15_.y + this._skill.y);
               _loc16_ = this.ga.Position;
               if(this._skill.locatePostionType == 27 && this._skill.type == 5)
               {
                  _loc16_ = this._parent.gameObject.Position.clone();
               }
               if(_skill.useTargetOffset)
               {
                  _loc4_ = _loc11_.Position.clone();
                  _loc4_.x = _loc4_.x + _skill.targetOffset.x * _loc9_.x;
                  if(_loc4_.x < 0)
                  {
                     _loc4_.x = 10;
                  }
                  _loc4_.y += _skill.targetOffset.y;
                  if(_skill.useTargetOffsetLimitScreen)
                  {
                     if(_loc4_.y < 0)
                     {
                        _loc4_.y = 10;
                     }
                     try
                     {
                        if(_loc4_.x >= this._parent.gameObject.screenRangeConfigVo.x + this._parent.gameObject.screenRangeConfigVo.width)
                        {
                           _loc4_.x = this._parent.gameObject.screenRangeConfigVo.x + this._parent.gameObject.screenRangeConfigVo.width - 100;
                        }
                     }
                     catch(error:Error)
                     {
                     }
                  }
               }
               if(this._skill.locatePostionType == 267)
               {
                  _loc4_ = TargetPosition.getPos(this._skill.locatePostionType,this._skill,this._parent.gameObject);
               }
               _loc8_ = _loc4_.subtract(_loc16_);
               this._direction.angle = _loc8_.angle;
               if(this._skill.turnDirectionByTarget)
               {
                  if(this._skill.turnDirectionByTargetUseMePos)
                  {
                     _loc10_ = _loc4_.subtract(Vector2D.weak(_loc15_.x,_loc15_.y));
                     this._parent.SetDirection(new Vector2D(_loc10_.x > 0 ? 1 : -1,0));
                  }
                  else
                  {
                     this._parent.SetDirection(new Vector2D(_loc8_.x > 0 ? 1 : -1,0));
                  }
               }
               this._skill.toTargetDistance = Math.abs(_loc8_.x);
               if(this._skill.adjustSpeed)
               {
                  this._skill.adjustSpeedTarget = _loc4_;
                  this._skill.shootSpeed = _loc8_.length / this._skill.shootTime;
               }
               _loc2_ = _loc4_.subtract(_loc16_).x / (this._skill.shootSpeed / 5 + _loc11_.Velocity.length);
               this._skill.targetPostion = _loc4_.clone();
               if(!(this._skill.type == 19 || this._skill.isFixedSpeed))
               {
                  if(!this._skill.noAddTargetSpeed)
                  {
                     this._skill.targetPostion.x += _loc11_.Velocity.x * _loc2_;
                     this._skill.targetPostion.y += _loc11_.Velocity.y * _loc2_;
                  }
               }
            }
         }
      }
      
      private function Summon(param1:Object, param2:Object) : void
      {
      }
      
      private function getDamage() : Object
      {
         if(isNaN(this._skill.damage))
         {
            this._skill.damage = 100;
         }
         return this._skill.damage;
      }
      
      public function get skillConfigVo() : SkillConfigVO
      {
         return _skill.skillConfig;
      }
      
      override public function OnDestroy() : void
      {
         super.OnDestroy();
         GameFrame.juggler.remove(this);
      }
      
      public function destroyBySelf() : void
      {
         this._skill = null;
         this._body = null;
         this._parent = null;
         this._ga = null;
      }
      
      public function closeDisplay() : void
      {
         if(this.ga)
         {
            this.ga.Display.visible = false;
         }
      }
   }
}

