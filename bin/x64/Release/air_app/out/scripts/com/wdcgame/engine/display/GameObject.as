package com.wdcgame.engine.display
{
   import com.wdcgame.engine.actions.man.IBuff;
   import com.wdcgame.engine.animation.IAnimatable;
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.model.Collision2D;
   import com.wdcgame.engine.model.MonsterBirthVO;
   import com.wdcgame.engine.model.ScreenRangeConfigVO;
   import com.wdcgame.engine.model.UserVOBase;
   import com.wdcgame.engine.model.buff.BuffVO;
   import com.wdcgame.engine.phys.RigidBody;
   import com.wdcgame.tile.model.ObjectVO;
   import com.wdcgame.utils.EID;
   import com.wdcgame.utils.SimpleTextLog;
   import com.wdcgame.utils.Vector2D;
   import controllers.battle.qc.QCOnServerFrame;
   import flash.display.Shape;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.geom.Rectangle;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import models.GameData;
   import nape.callbacks.PreFlag;
   
   public class GameObject extends Sprite implements IAnimatable, IComponent, IBuff
   {
      
      private static var USE_SORT_2:Boolean = false;
      
      private static const _objs:Vector.<GameObject> = new Vector.<GameObject>();
      
      private static const _deleted_components:Array = [];
      
      private var _position:Vector2D = new Vector2D();
      
      private var _velocity:Vector2D = new Vector2D();
      
      private var _direction:Vector2D = new Vector2D(1,0);
      
      private var _components:Vector.<IComponent> = new Vector.<IComponent>();
      
      private var _Id:Number = 0;
      
      private var _isDie:Boolean;
      
      protected var _zSort:Number = 0;
      
      private var _tag:String;
      
      private var _updateEnabled:Boolean;
      
      private var _parentGameObject:GameObject;
      
      private var _childrensGameObject:Vector.<GameObject> = new Vector.<GameObject>();
      
      private var _tags:Vector.<String> = new Vector.<String>();
      
      public var data:Object = {};
      
      public var other:Object;
      
      public var campId:int = -1;
      
      private var _orientation:String = "rotation";
      
      private var _moveType:uint = 1;
      
      private var _active:Boolean = true;
      
      public var deleted:Boolean;
      
      private var _useKeyE:Object;
      
      private var _flagDelete:Boolean;
      
      public var canOperate:Boolean = true;
      
      public var canCollide:Boolean = true;
      
      private var _maxVelocity:Vector2D = Vector2D.zero;
      
      public var rect:Rectangle = new Rectangle(-20,-70,40,70);
      
      public var screenRangeConfigVo:ScreenRangeConfigVO;
      
      private var _lockedBySummon:Boolean;
      
      public var objectVo:ObjectVO;
      
      private var _uservo:UserVOBase;
      
      public var monsterBirthVo:MonsterBirthVO;
      
      public var buffTagetType:String;
      
      private var _preFlg:Object;
      
      public var includeScreen:Boolean = true;
      
      public var parentUserVo:UserVOBase;
      
      public var canNotSkill:Boolean;
      
      public var noZsort:Boolean;
      
      public var noSkin:Boolean;
      
      private var _componentNoChilds:Vector.<IComponent> = new Vector.<IComponent>();
      
      public var test_on:Boolean = true;
      
      private var _timeScale:Number = 1;
      
      // 北冥的鲲背也是战斗地面，死亡后禁止物理同步继续移动它。
      public var lockPosition:Boolean;

      public function GameObject()
      {
         this.cacheAsBitmap = true;
         super();
         _Id = EID.getId();
         _objs.push(this);
         addEventListener("addedToStage",onAddToStage);
         this.name = "gameobject_" + _Id;
         this._preFlg = PreFlag.ACCEPT;
      }
      
      public static function Clear() : void
      {
         var _loc2_:GameObject = null;
         var _loc1_:* = undefined;
         while(_objs.length > 0)
         {
            _loc2_ = _objs[0];
            _loc2_.Clear();
            _loc2_.Destroy();
            _loc2_.data = null;
         }
         _objs.length = 0;
         while(_deleted_components.length > 0)
         {
            _loc1_ = _deleted_components.shift();
            try
            {
               _loc1_.Clear();
            }
            catch(error:Error)
            {
            }
         }
      }
      
      public static function FindGameObjectWithTag(param1:String) : GameObject
      {
         for each(var _loc2_:GameObject in _objs)
         {
            if(_loc2_.tags.indexOf(param1) > -1)
            {
               return _loc2_;
            }
         }
         return null;
      }
      
      public static function FindGameObjectsWithTag(param1:String) : Vector.<GameObject>
      {
         var _loc3_:Vector.<GameObject> = new Vector.<GameObject>();
         for each(var _loc2_:GameObject in _objs)
         {
            if(_loc2_.tags.indexOf(param1) > -1)
            {
               _loc3_.push(_loc2_);
            }
         }
         return _loc3_;
      }
      
      public static function FindGameObjectByName(param1:String) : GameObject
      {
         var _loc3_:Object = GameObject._objs;
         for each(var _loc2_:GameObject in _objs)
         {
            if(_loc2_.name == param1)
            {
               return _loc2_;
            }
         }
         return null;
      }
      
      public static function FindGameObjectsByName(param1:String) : Vector.<GameObject>
      {
         var _loc3_:Vector.<GameObject> = new Vector.<GameObject>();
         for each(var _loc2_:GameObject in _objs)
         {
            if(_loc2_.name == param1)
            {
               _loc3_.push(_loc2_);
            }
         }
         return _loc3_;
      }
      
      public static function Sort() : void
      {
         var _loc4_:int = 0;
         var _loc1_:Array = null;
         var _loc6_:int = 0;
         var _loc3_:GameObject = null;
         var _loc5_:int = 0;
         var _loc2_:Object = null;
         if(!USE_SORT_2)
         {
            _loc4_ = int(_objs.length);
            _loc1_ = [];
            _loc6_ = 0;
            while(_loc6_ < _loc4_)
            {
               _loc3_ = _objs[_loc6_];
               if(_loc3_)
               {
                  if(!(_loc3_.deleted || !_loc3_.parent || _loc3_.zSort < 0 || _loc3_.noZsort))
                  {
                     _loc1_.push({
                        "item":_loc3_,
                        "z":_loc3_.zSort
                     });
                  }
               }
               _loc6_++;
            }
            _loc1_ = _loc1_.sortOn("z",16);
            _loc5_ = 0;
            while(_loc5_ < _loc1_.length)
            {
               _loc2_ = _loc1_[_loc5_];
               _loc2_.z;
               if(_loc2_.item.parent && _loc2_.item.parent.getChildIndex(_loc2_.item) != _loc5_)
               {
                  try
                  {
                     _loc2_.item.parent.setChildIndex(_loc2_.item,_loc5_);
                  }
                  catch(error:Error)
                  {
                  }
               }
               _loc5_++;
            }
         }
      }
      
      public static function FindGameObjectsByCampId(param1:int) : Vector.<GameObject>
      {
         var _loc4_:int = 0;
         var _loc2_:GameObject = null;
         var _loc3_:Vector.<GameObject> = new Vector.<GameObject>();
         _loc4_ = 0;
         while(_loc4_ < _objs.length)
         {
            _loc2_ = _objs[_loc4_];
            if(_loc2_.campId == param1)
            {
               _loc3_.push(_loc2_);
            }
            _loc4_++;
         }
         return _loc3_;
      }
      
      public static function FindGameObjectsByNoCampId(param1:int) : Vector.<GameObject>
      {
         var _loc4_:int = 0;
         var _loc2_:GameObject = null;
         var _loc3_:Vector.<GameObject> = new Vector.<GameObject>();
         _loc4_ = 0;
         while(_loc4_ < _objs.length)
         {
            _loc2_ = _objs[_loc4_];
            if(!_loc2_.isDie)
            {
               if(_loc2_.campId > 0 && _loc2_.campId != param1)
               {
                  _loc3_.push(_loc2_);
               }
            }
            _loc4_++;
         }
         return _loc3_;
      }
      
      public static function FindGameObjectsByNoCampIdMan(param1:int) : Vector.<GameObject>
      {
         var _loc4_:int = 0;
         var _loc2_:GameObject = null;
         var _loc3_:Vector.<GameObject> = new Vector.<GameObject>();
         _loc4_ = 0;
         while(_loc4_ < _objs.length)
         {
            _loc2_ = _objs[_loc4_];
            if(!_loc2_.isDie)
            {
               if(_loc2_.tags.indexOf("man") >= 0)
               {
                  if(_loc2_.campId > 0 && _loc2_.campId != param1)
                  {
                     _loc3_.push(_loc2_);
                  }
               }
            }
            _loc4_++;
         }
         return _loc3_;
      }
      
      public static function getAllObjs() : Vector.<GameObject>
      {
         return _objs;
      }
      
      public function get timeScale() : Number
      {
         return _timeScale;
      }
      
      public function set timeScale(param1:Number) : void
      {
         _timeScale = param1;
      }
      
      public function get preFlg() : Object
      {
         return _preFlg;
      }
      
      public function set preFlg(param1:Object) : void
      {
         _preFlg = param1;
      }
      
      public function start() : void
      {
         if(GameFrame.current)
         {
            GameFrame.juggler.add(this);
         }
      }
      
      public function get maxVelocity() : Vector2D
      {
         return _maxVelocity;
      }
      
      private function onAddToStage(param1:Event) : void
      {
         removeEventListener("addedToStage",onAddToStage);
         if(this.zSort < 0 || noZsort)
         {
            return;
         }
         GameObject.Sort();
      }
      
      public function SetCache() : void
      {
         this.cacheAsBitmap = true;
         this.mouseEnabled = this.mouseChildren = false;
      }
      
      public function get orientation() : String
      {
         return _orientation;
      }
      
      public function set orientation(param1:String) : void
      {
         _orientation = param1;
      }
      
      public function get moveType() : uint
      {
         return _moveType;
      }
      
      public function set moveType(param1:uint) : void
      {
         _moveType = param1;
      }
      
      public function get tags() : Vector.<String>
      {
         return _tags;
      }
      
      public function get tag() : String
      {
         return _tag;
      }
      
      public function set tag(param1:String) : void
      {
         _tag = param1;
         _tags.push(param1);
      }
      
      public function get parentGameObject() : GameObject
      {
         return _parentGameObject;
      }
      
      public function get childrensGameObject() : Vector.<GameObject>
      {
         return _childrensGameObject;
      }
      
      public function set parentGameObject(param1:GameObject) : void
      {
         _parentGameObject = param1;
      }
      
      public function ShowCenter() : void
      {
         var _loc2_:int = 10;
         var _loc1_:Shape = new Shape();
         _loc1_.graphics.beginFill(16711680);
         _loc1_.graphics.drawCircle(0,0,_loc2_ / 2);
         _loc1_.graphics.endFill();
         addChild(_loc1_);
      }
      
      public function Debug() : void
      {
         var _loc2_:Shape = null;
         ShowCenter();
         _loc2_ = new Shape();
         _loc2_.graphics.lineStyle(2);
         _loc2_.graphics.beginFill(0,0);
         _loc2_.graphics.drawRect(this.rect.x,this.rect.y,this.rect.width,this.rect.height);
         _loc2_.graphics.endFill();
         addChild(_loc2_);
         var _loc1_:TextField = new TextField();
         _loc1_.mouseEnabled = false;
         _loc1_.width = 100;
         _loc1_.selectable = false;
         var _loc3_:TextFormat = new TextFormat();
         _loc3_.align = "center";
         _loc1_.defaultTextFormat = _loc3_;
         _loc1_.x = -_loc1_.width / 2;
         addChild(_loc1_);
         _loc1_.text = this.getName();
         _loc1_.y = -200;
      }
      
      public function get zSort() : Number
      {
         return _zSort;
      }
      
      public function set zSort(param1:Number) : void
      {
         _zSort = param1;
      }
      
      public function addComponent(param1:IComponent) : void
      {
         if(deleted)
         {
            return;
         }
         _components.push(param1);
         param1.gameObject = this;
         if(param1.Display)
         {
            this.addChild(param1.Display);
         }
      }
      
      public function RemoveComponent(param1:IComponent) : void
      {
         var _loc2_:IComponent = null;
         var _loc3_:int = 0;
         if(_components)
         {
            _loc3_ = 0;
            while(_loc3_ < _components.length)
            {
               _loc2_ = _components[_loc3_];
               if(_loc2_ == param1)
               {
                  if(param1.Display && this.contains(param1.Display))
                  {
                     this.removeChild(param1.Display);
                  }
                  _components.splice(_loc3_,1);
                  param1.gameObject = null;
                  break;
               }
               _loc3_++;
            }
         }
      }
      
      public function RemoveComponentClass(param1:Class) : void
      {
         var _loc2_:IComponent = null;
         var _loc3_:int = 0;
         if(_components)
         {
            _loc3_ = 0;
            while(_loc3_ < _components.length)
            {
               _loc2_ = _components[_loc3_];
               if(_loc2_ is param1)
               {
                  this.RemoveComponent(_loc2_);
                  break;
               }
               _loc3_++;
            }
         }
      }
      
      public function getComponent(param1:Class) : IComponent
      {
         for each(var _loc2_:IComponent in this._components)
         {
            if(_loc2_ is param1)
            {
               return _loc2_;
            }
         }
         return null;
      }
      
      public function getComponents(param1:Class) : Vector.<IComponent>
      {
         var _loc2_:Vector.<IComponent> = new Vector.<IComponent>();
         for each(var _loc3_:IComponent in this._components)
         {
            if(_loc3_ is param1)
            {
               _loc2_.push(_loc3_);
            }
         }
         return _loc2_;
      }
      
      public function get Direction() : Vector2D
      {
         return _direction.clone();
      }
      
      public function get DirectionX() : Number
      {
         return _direction.x;
      }
      
      public function get DirectionY() : Number
      {
         return _direction.y;
      }
      
      public function set Velocity(param1:Vector2D) : void
      {
         _velocity = param1;
      }
      
      public function get Velocity() : Vector2D
      {
         return _velocity;
      }
      
      public function get Position() : Vector2D
      {
         return _position;
      }
      
      public function set Position(param1:Vector2D) : void
      {
         if(this.lockPosition)
         {
            return;
         }
         _position = param1;
         x = param1.x;
         y = param1.y;
      }
      
      public function setPosition(param1:Vector2D) : void
      {
         if(this.lockPosition)
         {
            return;
         }
         Position = param1;
         for each(var _loc2_:IComponent in _components)
         {
            if(_loc2_ is RigidBody)
            {
               RigidBody(_loc2_).position = param1;
            }
         }
      }
      
      public function setPositionXY(param1:Number, param2:Number) : void
      {
         if(this.lockPosition)
         {
            return;
         }
         _position.setXY(param1,param2);
         x = param1;
         y = param2;
         for each(var _loc3_:IComponent in _components)
         {
            if(_loc3_ is RigidBody)
            {
               RigidBody(_loc3_).positionXY(param1,param2);
            }
         }
      }
      
      public function advanceTime(param1:Number) : void
      {
         if(this.name == "天墉城弓箭兵")
         {
         }
         if(this.active == false || !this.test_on)
         {
            return;
         }
         if(flagDelete)
         {
            Destroy();
            return;
         }
         if(timeScale != 1)
         {
            param1 *= timeScale;
         }
         var _loc3_:int = 0;
         for each(var _loc2_:IComponent in this._components)
         {
            if(_loc2_.updateEnabled != false)
            {
               _loc3_++;
               _loc2_.advanceTime(param1);
               try
               {
               }
               catch(error:Error)
               {
                  SimpleTextLog.getIns().log("gameobject.advanceTime",error.message);
               }
            }
         }
         for each(_loc2_ in this._componentNoChilds)
         {
            if(_loc2_.updateEnabled != false)
            {
               _loc2_.advanceTime(param1);
            }
         }
      }
      
      public function get Id() : Number
      {
         return _Id;
      }
      
      public function set Id(param1:Number) : void
      {
         _Id = param1;
      }
      
      public function Awake() : void
      {
         for each(var _loc1_:IComponent in this._components)
         {
            _loc1_.Awake();
         }
      }
      
      public function SetDirection(param1:Vector2D) : void
      {
         if(_direction.equals(param1) || param1.length == 0)
         {
            return;
         }
         if(this.orientation == "scalex")
         {
            param1.y = 0;
         }
         _direction.setXY(param1.x,param1.y);
         if(this.orientation == "rotation")
         {
            this.rotation = param1.angle2;
         }
         else if(this.orientation == "scalex")
         {
            if(param1.x > 0)
            {
               this.scaleX = 1;
            }
            else if(param1.x < 0)
            {
               this.scaleX = -1;
            }
            else if(GameData.isRelease == false)
            {
            }
         }
      }
      
      public function get Display() : Sprite
      {
         return this;
      }
      
      public function Clear() : void
      {
         var _loc1_:* = undefined;
         if(this.deleted)
         {
            return;
         }
         var _loc2_:int = 0;
         while(_loc2_ < this._components.length)
         {
            _loc1_ = this._components[_loc2_];
            try
            {
               _loc1_.Clear();
            }
            catch(error:Error)
            {
            }
            _loc2_++;
         }
      }
      
      public function Destroy() : void
      {
         var _loc1_:IComponent = null;
         var _loc2_:int = 0;
         if(this.deleted)
         {
            return;
         }
         this.deleted = true;
         if(GameFrame.juggler)
         {
            GameFrame.juggler.remove(this);
         }
         while(this._components.length > 0)
         {
            _loc1_ = this._components.shift();
            _loc1_.Destroy();
         }
         this._components = null;
         while(this._componentNoChilds.length > 0)
         {
            _loc1_ = this._componentNoChilds.shift();
            _loc1_.Destroy();
         }
         this._componentNoChilds = null;
         if(this.parent && this.parent.contains(this))
         {
            this.parent.removeChild(this);
         }
         if(GameFrame.battleModelManager)
         {
            GameFrame.battleModelManager.removeEntity(this);
         }
         OnDestroy();
         _loc2_ = 0;
         while(_loc2_ < _objs.length)
         {
            if(_objs[_loc2_] == this)
            {
               _objs.splice(_loc2_,1);
               break;
            }
            _loc2_++;
         }
         this.isDie = true;
      }
      
      public function OnDestroy() : void
      {
         if(GameFrame.scene)
         {
            GameFrame.scene.RemoveEntity(this);
         }
      }
      
      public function get gameObject() : GameObject
      {
         return this;
      }
      
      public function set gameObject(param1:GameObject) : void
      {
      }
      
      public function get isDie() : Boolean
      {
         return _isDie;
      }
      
      public function set isDie(param1:Boolean) : void
      {
         _isDie = param1;
      }
      
      public function get updateEnabled() : Boolean
      {
         return _updateEnabled;
      }
      
      public function set updateEnabled(param1:Boolean) : void
      {
         _updateEnabled = param1;
         if(param1 == false)
         {
            GameFrame.juggler.remove(this);
         }
      }
      
      public function get active() : Boolean
      {
         return _active;
      }
      
      public function set active(param1:Boolean) : void
      {
         _active = param1;
         for each(var _loc2_:IComponent in this._components)
         {
            _loc2_.active = this.active;
         }
         this.Display.visible = param1;
      }
      
      public function get useKeyE() : Object
      {
         return _useKeyE;
      }
      
      public function set useKeyE(param1:Object) : void
      {
         _useKeyE = param1;
         for each(var _loc2_:IComponent in this._components)
         {
            _loc2_.useKeyE = this.useKeyE;
         }
      }
      
      public function get flagDelete() : Boolean
      {
         return _flagDelete;
      }
      
      public function OnCollisionEnter(param1:Collision2D) : void
      {
         for each(var _loc2_:IComponent in this._components)
         {
            _loc2_.OnCollisionEnter(param1);
         }
      }
      
      public function OnCollisionOnGoing(param1:Collision2D) : void
      {
         for each(var _loc2_:IComponent in this._components)
         {
            _loc2_.OnCollisionOnGoing(param1);
         }
      }
      
      public function OnCollisionExit(param1:Collision2D) : void
      {
         for each(var _loc2_:IComponent in this._components)
         {
            _loc2_.OnCollisionExit(param1);
         }
      }
      
      public function OnSensorEnter(param1:Collision2D) : void
      {
         for each(var _loc2_:IComponent in this._components)
         {
            _loc2_.OnSensorEnter(param1);
         }
      }
      
      public function OnSensorOnGoing(param1:Collision2D) : void
      {
         for each(var _loc2_:IComponent in this._components)
         {
            _loc2_.OnSensorOnGoing(param1);
         }
      }
      
      public function OnSensorExit(param1:Collision2D) : void
      {
         for each(var _loc2_:IComponent in this._components)
         {
            _loc2_.OnSensorExit(param1);
         }
      }
      
      public function OnFluidEnter(param1:Collision2D) : void
      {
         for each(var _loc2_:IComponent in this._components)
         {
            _loc2_.OnFluidEnter(param1);
         }
      }
      
      public function OnFluidExit(param1:Collision2D) : void
      {
         for each(var _loc2_:IComponent in this._components)
         {
            _loc2_.OnFluidExit(param1);
         }
      }
      
      public function OnPreCallBack(param1:Collision2D) : void
      {
         for each(var _loc2_:IComponent in this._components)
         {
            _loc2_.OnPreCallBack(param1);
         }
      }
      
      public function GetPreFlag() : *
      {
         return this._preFlg;
      }
      
      public function addTags(param1:String) : void
      {
         _tags.push(param1);
      }
      
      public function removeTag(param1:String) : void
      {
         var _loc2_:int = -1;
         _loc2_ = _tags.indexOf(param1);
         if(_loc2_ > -1)
         {
            _tags.splice(_loc2_,1);
         }
      }
      
      override public function toString() : String
      {
         return "GameObject_" + this.name;
      }
      
      public function FlagDelete() : void
      {
         _flagDelete = true;
      }
      
      public function UpdateVelocity(param1:Vector2D) : void
      {
         for each(var _loc2_:IComponent in this._components)
         {
            _loc2_.UpdateVelocity(param1);
         }
      }
      
      public function setMaxVelocity(param1:Vector2D) : void
      {
         for each(var _loc2_:IComponent in this._components)
         {
            _loc2_.setMaxVelocity(param1);
         }
         _maxVelocity.setXY(param1.x,param1.y);
      }
      
      public function AddOtherVelocity(param1:Vector2D) : void
      {
         for each(var _loc2_:IComponent in this._components)
         {
            _loc2_.AddOtherVelocity(param1);
         }
      }
      
      public function getName() : String
      {
         return this.name + "_" + this.Id;
      }
      
      public function OnHurt(param1:int) : void
      {
         for each(var _loc2_:IComponent in this._components)
         {
            _loc2_.OnHurt(param1);
         }
      }
      
      public function TriggerInPlay(param1:Object) : void
      {
         for each(var _loc2_:IComponent in this._components)
         {
            _loc2_.TriggerInPlay(param1);
         }
      }
      
      public function TriggerIn(param1:Object) : void
      {
         for each(var _loc2_:IComponent in this._components)
         {
            _loc2_.TriggerIn(param1);
         }
      }
      
      public function TriggerOut(param1:Object) : void
      {
         for each(var _loc2_:IComponent in this._components)
         {
            _loc2_.TriggerOut(param1);
         }
      }
      
      public function removeChildrenGameObject(param1:GameObject) : void
      {
         var _loc2_:int = this.childrensGameObject.indexOf(param1);
         if(_loc2_ > -1)
         {
            this.childrensGameObject.splice(_loc2_,1);
         }
      }
      
      public function addBuffVo(param1:BuffVO) : void
      {
      }
      
      public function delBuffVo(param1:BuffVO) : void
      {
      }
      
      public function updateBuffVo(param1:BuffVO) : void
      {
      }
      
      public function get userVo() : UserVOBase
      {
         return _uservo;
      }
      
      public function get lockedBySummon() : Boolean
      {
         return _lockedBySummon;
      }
      
      public function set lockedBySummon(param1:Boolean) : void
      {
         _lockedBySummon = param1;
         if(param1)
         {
            GameFrame.juggler.delayCall(setlockedBySummon0,1);
         }
      }
      
      private function setlockedBySummon0() : void
      {
         lockedBySummon = false;
      }
      
      public function SendMessage(param1:String, param2:Object) : void
      {
         for each(var _loc3_:IComponent in this._components)
         {
            _loc3_.SendMessage(param1,param2);
         }
      }
      
      public function updateStackBuff(param1:BuffVO) : void
      {
      }
      
      public function SetUserVo(param1:UserVOBase) : void
      {
         _uservo = param1;
      }
      
      public function OnBullet(param1:GameObject) : void
      {
         for each(var _loc2_:IComponent in this._components)
         {
            _loc2_.OnBullet(param1);
         }
      }
      
      public function AfterInit() : void
      {
         for each(var _loc1_:IComponent in this._components)
         {
            _loc1_.AfterInit();
         }
      }
      
      public function updateBuffVoNoEffect(param1:BuffVO) : void
      {
      }
      
      public function isMianYi() : Boolean
      {
         return false;
      }
      
      public function getBuffAddedTimes(param1:Number, param2:Number) : Number
      {
         return 0;
      }
      
      public function setBuffAddedTimes(param1:Number, param2:Number) : void
      {
      }
      
      public function addComponentNoChild(param1:IComponent) : void
      {
         _componentNoChilds.push(param1);
      }
   }
}
