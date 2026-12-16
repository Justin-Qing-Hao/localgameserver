package com.wdcgame.engine.phys
{
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.ComponentBase;
   import com.wdcgame.engine.managers.Map;
   import com.wdcgame.engine.nape.Nape;
   import com.wdcgame.engine.nape.utils.BodyUserData;
   import com.wdcgame.utils.MathUtils;
   import com.wdcgame.utils.Vector2D;
   import flash.geom.Rectangle;
   import nape.callbacks.CbType;
   import nape.geom.Mat23;
   import nape.geom.Vec2;
   import nape.phys.Body;
   import nape.phys.BodyType;
   import nape.phys.Material;
   import nape.shape.Circle;
   import nape.shape.Polygon;
   import nape.shape.Shape;
   import nape.space.Space;
   
   public class RigidBody extends ComponentBase
   {
      
      private var _allowRotation:Boolean;
      
      private var _body:Body;
      
      private var _Velocity:Vector2D = Vector2D.zero;
      
      private var _material:Material;
      
      private var _collisionGroup:int = 1;
      
      private var _sensorGroup:int = 1;
      
      private var _collisionMask:int = -1;
      
      private var _sensorMask:int = -1;
      
      private var _width:int;
      
      private var _gravMass:Number;
      
      private var oldMat:Mat23;
      
      private var _type:BodyType;
      
      private var _oldP:Vector2D = new Vector2D();
      
      private var _oldRotation:Number = 0;
      
      private var _position:Vector2D;
      
      private var bType:String;
      
      private var _collisionMaskArr:Array = [];
      
      private var _space:Space;
      
      public var once:int = -1;
      
      private var _rotation:Number;
      
      public var rotationMirror:Boolean;
      
      public var noUpdateGameObjctPos:Boolean;
      
      private var t:Boolean = false;
      
      private var _fluidEnabled:Boolean;
      
      private var _fluidGroup:int;
      
      public var noTrigger:Boolean;
      
      private var _lastRec:Rectangle;
      
      public function RigidBody(param1:String, param2:Vector2D)
      {
         var _loc3_:BodyType = null;
         super();
         this.bType = param1;
         if(param1 == "st")
         {
            _loc3_ = BodyType.STATIC;
         }
         else if(param1 == "dy")
         {
            _loc3_ = BodyType.DYNAMIC;
         }
         else if(param1 == "kc")
         {
            _loc3_ = BodyType.KINEMATIC;
         }
         _body = new Body(_loc3_,new Vec2(param2.x,param2.y));
         _position = new Vector2D(param2.x,param2.y);
      }
      
      public function get lastRec() : Rectangle
      {
         return _lastRec;
      }
      
      public function get fluidEnabled() : Boolean
      {
         return _fluidEnabled;
      }
      
      public function set fluidEnabled(param1:Boolean) : void
      {
         var _loc2_:int = 0;
         _fluidEnabled = param1;
         _loc2_ = 0;
         while(_loc2_ < this._body.shapes.length)
         {
            this._body.shapes.at(_loc2_).fluidEnabled = param1;
            _loc2_++;
         }
      }
      
      public function get rotation() : Number
      {
         return this.body.rotation;
      }
      
      public function set rotation(param1:Number) : void
      {
         _rotation = param1;
         this.body.rotation = param1;
      }
      
      override public function get active() : Boolean
      {
         return super.active;
      }
      
      override public function set active(param1:Boolean) : void
      {
         super.active = param1;
         if(!_space)
         {
            _space = this.body.space;
         }
         if(active == false)
         {
            this.body.space = null;
         }
         else
         {
            this.body.space = _space;
         }
      }
      
      public function get position() : Vector2D
      {
         _position.setXY(this._body.position.x,this._body.position.y);
         return _position;
      }
      
      public function set position(param1:Vector2D) : void
      {
         _position = param1;
         this._body.position.setxy(param1.x,param1.y);
      }
      
      public function positionXY(param1:Number, param2:Number) : void
      {
         _position.setXY(param1,param2);
         this._body.position.setxy(param1,param2);
      }
      
      public function get type() : BodyType
      {
         return _type;
      }
      
      public function set type(param1:BodyType) : void
      {
         _type = param1;
         this.body.type = param1;
      }
      
      override public function Awake() : void
      {
         super.Awake();
         var _loc1_:BodyUserData = new BodyUserData();
         _loc1_.body = this;
         _loc1_.gameObject = this.gameObject;
         _body.userData.data = _loc1_;
         _loc1_.graphic = this.gameObject;
         doInAdvance(0);
      }
      
      public function get gravMass() : Number
      {
         return body.gravMass;
      }
      
      public function set gravMass(param1:Number) : void
      {
         body.gravMass = param1;
      }
      
      public function get collisionMask() : Number
      {
         return _collisionMask;
      }
      
      public function set collisionMask(param1:Number) : void
      {
         var _loc2_:int = 0;
         _collisionMask = param1;
         _loc2_ = 0;
         while(_loc2_ < this._body.shapes.length)
         {
            this._body.shapes.at(_loc2_).filter.collisionMask = _collisionMask;
            _loc2_++;
         }
      }
      
      public function addCollisionMask(param1:int) : void
      {
         if(_collisionMaskArr.indexOf(param1) == -1)
         {
            _collisionMaskArr.push(param1);
            reSetCollisionMask();
         }
      }
      
      public function removeCollisionMask(param1:int) : void
      {
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < _collisionMaskArr.length)
         {
            if(_collisionMaskArr[_loc2_] == param1)
            {
               _collisionMaskArr.splice(_loc2_,1);
               break;
            }
            _loc2_++;
         }
         reSetCollisionMask();
      }
      
      private function reSetCollisionMask() : void
      {
         var _loc2_:int = 0;
         var _loc1_:int = int(_collisionMaskArr[0]);
         _loc2_ = 1;
         while(_loc2_ < _collisionMaskArr.length)
         {
            _loc1_ |= _collisionMaskArr[_loc2_];
            _loc2_++;
         }
         this.collisionMask = _loc1_;
      }
      
      public function get width() : int
      {
         return this.body.bounds.width;
      }
      
      public function get fluidGroup() : int
      {
         return _fluidGroup;
      }
      
      public function set fluidGroup(param1:int) : void
      {
         var _loc2_:int = 0;
         this._fluidGroup = param1;
         _loc2_ = 0;
         while(_loc2_ < this._body.shapes.length)
         {
            this._body.shapes.at(_loc2_).filter.fluidGroup = param1;
            _loc2_++;
         }
      }
      
      public function get collisionGroup() : int
      {
         return _collisionGroup;
      }
      
      public function set collisionGroup(param1:int) : void
      {
         var _loc2_:int = 0;
         _collisionGroup = param1;
         _loc2_ = 0;
         while(_loc2_ < this._body.shapes.length)
         {
            this._body.shapes.at(_loc2_).filter.collisionGroup = param1;
            _loc2_++;
         }
      }
      
      public function set sensorGroup(param1:int) : void
      {
         var _loc2_:int = 0;
         _sensorGroup = param1;
         _loc2_ = 0;
         while(_loc2_ < this._body.shapes.length)
         {
            this._body.shapes.at(_loc2_).filter.sensorGroup = param1;
            _loc2_++;
         }
      }
      
      public function set isBullet(param1:Boolean) : void
      {
         this.body.isBullet = param1;
      }
      
      public function get sensorGroup() : int
      {
         return _sensorGroup;
      }
      
      public function set sensorMask(param1:int) : void
      {
         var _loc2_:int = 0;
         _sensorMask = param1;
         _loc2_ = 0;
         while(_loc2_ < this._body.shapes.length)
         {
            this._body.shapes.at(_loc2_).filter.sensorMask = param1;
            _loc2_++;
         }
      }
      
      public function get sensorMask() : int
      {
         return _sensorMask;
      }
      
      public function get material() : Material
      {
         return _material;
      }
      
      public function set material(param1:Material) : void
      {
         _material = param1;
         body.setShapeMaterials(_material);
      }
      
      public function get body() : Body
      {
         return _body;
      }
      
      public function get Velocity() : Vector2D
      {
         _Velocity.setXY(this._body.velocity.x,this._body.velocity.y);
         return _Velocity;
      }
      
      public function set Velocity(param1:Vector2D) : void
      {
         _Velocity.setXY(param1.x,param1.y);
         if(isNaN(param1.x) == false)
         {
            this._body.velocity.x = param1.x;
         }
         if(isNaN(param1.y) == false)
         {
            this._body.velocity.y = param1.y;
         }
         var _loc2_:Vector2D = GameFrame.bodyToNormalVeloctiyWeak(this._body.velocity.x,this._body.velocity.y);
         this.gameObject.Velocity.setXY(_loc2_.x,_loc2_.y);
         _loc2_.dispose();
      }
      
      public function get bodyVelocity() : Vector2D
      {
         return new Vector2D(this._body.velocity.x,this._body.velocity.y);
      }
      
      public function get allowRotation() : Boolean
      {
         return _allowRotation;
      }
      
      public function set allowRotation(param1:Boolean) : void
      {
         _allowRotation = param1;
         body.allowRotation = param1;
      }
      
      public function set allowMovement(param1:Boolean) : void
      {
         if(body)
         {
            body.allowMovement = param1;
         }
      }
      
      public function get allowMovement() : Boolean
      {
         return body.allowMovement;
      }
      
      public function addCircleCollider(param1:Number, param2:Number, param3:Number, param4:Material = null) : void
      {
         var _loc5_:Circle = new Circle(param1,null,param4);
         _loc5_.translate(new Vec2(param2,param3));
         _body.shapes.add(_loc5_);
         initShapeGroupMask(_loc5_);
         initSpace();
      }
      
      private function initSpace() : void
      {
         if(_body.space)
         {
            return;
         }
         _body.space = Nape.Ins.space;
      }
      
      public function addBoxCollider(param1:Number, param2:Number, param3:Number, param4:Number, param5:Material = null) : void
      {
         var _loc6_:Polygon = new Polygon(Polygon.box(param3,param4),param5);
         _loc6_.translate(new Vec2(param1,param2));
         _body.shapes.add(_loc6_);
         initShapeGroupMask(_loc6_);
         initSpace();
      }
      
      private function initShapeGroupMask(param1:Shape) : void
      {
         param1.filter.collisionGroup = collisionGroup;
         param1.filter.collisionMask = collisionMask;
         param1.filter.sensorGroup = sensorGroup;
         param1.filter.sensorMask = sensorMask;
      }
      
      public function addViewRange(param1:Number, param2:Number, param3:Number, param4:Number) : void
      {
         var _loc5_:Polygon = new Polygon(Polygon.box(param3,param4),null);
         _loc5_.translate(new Vec2(param1,param2));
         _body.shapes.add(_loc5_);
         _loc5_.sensorEnabled = true;
         _loc5_.filter.collisionGroup = 0;
         initSpace();
      }
      
      public function setSensor(param1:Boolean, param2:int, param3:int) : void
      {
         var _loc5_:int = 0;
         var _loc4_:Shape = null;
         _loc5_ = 0;
         while(_loc5_ < this.body.shapes.length)
         {
            _loc4_ = this.body.shapes.at(_loc5_);
            _loc4_.sensorEnabled = param1;
            if(param1)
            {
               _loc4_.filter.sensorGroup = param2;
               _loc4_.filter.sensorMask = param3;
            }
            _loc5_++;
         }
         this._sensorGroup = param2;
         this._sensorMask = param3;
      }
      
      public function removeFluid() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Shape = null;
         _loc2_ = 0;
         while(_loc2_ < this.body.shapes.length)
         {
            _loc1_ = this.body.shapes.at(_loc2_);
            _loc1_.fluidEnabled = false;
            _loc1_.filter.fluidGroup = 0;
            _loc1_.filter.fluidMask = 0;
            _loc2_++;
         }
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         var _loc2_:Vector2D = null;
         if(noUpdateGameObjctPos)
         {
            return;
         }
         super.doInAdvance(param1);
         if(!updateEnabled)
         {
            if(this.bType != "st")
            {
               this._body.position = new Vec2(gameObject.x,gameObject.y);
            }
            return;
         }
         if(!(_oldP.x == this._body.position.x && _oldP.y == this._body.position.y))
         {
            if(gameObject)
            {
               gameObject.Position = new Vector2D(this._body.position.x,this._body.position.y);
            }
            _oldP.x = this._body.position.x;
            _oldP.y = this._body.position.y;
         }
         if(_oldRotation != this.body.rotation)
         {
            if(gameObject)
            {
               gameObject.rotation = MathUtils.hudu2JiaoDu(this.body.rotation);
            }
            _oldRotation = this.body.rotation;
         }
         if(Velocity.length > 0 && allowRotation)
         {
            if(!gameObject)
            {
            }
            this.body.rotation = Velocity.angle;
            _oldRotation = this.body.rotation;
            if(gameObject)
            {
               _loc2_ = Velocity.clone();
               _loc2_.normalize();
               if(rotationMirror)
               {
                  gameObject.scaleX = -1;
                  gameObject.rotation = -(180 - _loc2_.angle2);
               }
               else
               {
                  gameObject.SetDirection(_loc2_);
               }
            }
         }
      }
      
      public function addCbTypes(param1:CbType) : void
      {
         body.cbTypes.add(param1);
      }
      
      public function setSize(param1:Rectangle) : void
      {
         if(this._lastRec && param1)
         {
            if(this._lastRec.equals(param1))
            {
               return;
            }
         }
         this._lastRec = param1;
         var _loc7_:Shape = this.body.shapes.at(this.body.shapes.length - 1);
         if(t)
         {
         }
         var _loc2_:Number = this.rotation;
         this.rotation = 0;
         var _loc10_:Number = param1.width / _loc7_.bounds.width;
         var _loc8_:Number = param1.height / _loc7_.bounds.height;
         _loc7_.scale(_loc10_,_loc8_);
         _loc7_.translate(new Vec2(param1.x - _loc7_.bounds.x + this.position.x,param1.y - _loc7_.bounds.y + this.position.y));
         this.rotation = _loc2_;
      }
      
      override public function Destroy() : void
      {
         isDie = true;
         if(this.body)
         {
            if(this.collisionGroup == 512)
            {
               Map.getIns().removeFloor(this);
            }
            if(!this.body.space)
            {
               this.body.space = Nape.Ins.space;
            }
            this.body.space.bodies.remove(this.body);
            this._body = null;
         }
         super.Destroy();
      }
      
      public function Clear() : void
      {
         var _loc1_:BodyUserData = null;
         if(this.body)
         {
            _loc1_ = this.body.userData.data;
            _loc1_.body = null;
            _loc1_.gameObject = null;
            _loc1_.graphic = null;
            this.body.userData.data = null;
         }
      }
      
      public function addPolygon(param1:Vector.<Vector2D>, param2:Material = null) : void
      {
         var _loc6_:int = 0;
         var _loc3_:Vec2 = null;
         var _loc5_:Vector.<Vec2> = new Vector.<Vec2>();
         _loc6_ = 0;
         while(_loc6_ < param1.length)
         {
            _loc3_ = new Vec2();
            _loc3_.x = param1[_loc6_].x;
            _loc3_.y = param1[_loc6_].y;
            _loc5_.push(_loc3_);
            _loc6_++;
         }
         var _loc4_:Polygon = new Polygon(_loc5_,param2);
         _body.shapes.add(_loc4_);
         _body.align();
         initShapeGroupMask(_loc4_);
         initSpace();
      }
      
      public function SetBody(param1:Body) : void
      {
         this._body = param1;
      }
      
      public function addColliderByBody(param1:Body) : void
      {
         var _loc3_:int = 0;
         var _loc2_:Shape = null;
         _loc3_ = 0;
         while(_loc3_ < param1.shapes.length)
         {
            _loc2_ = param1.shapes.at(_loc3_);
            this.body.shapes.add(_loc2_);
            _loc3_++;
         }
      }
      
      public function enableGrav(param1:Boolean) : void
      {
         if(deleted)
         {
            return;
         }
         if(isNaN(_gravMass))
         {
            _gravMass = _body.gravMass;
         }
         if(param1)
         {
            gravMass = this._gravMass;
         }
         else
         {
            gravMass = 0;
         }
      }
      
      public function SetOffset(param1:Vec2) : void
      {
         this.body.translateShapes(param1);
      }
      
      public function allowMove(param1:Boolean) : void
      {
         if(deleted)
         {
            return;
         }
         if(param1 == false)
         {
            allowMovement = false;
            this.Velocity = Vector2D.zero;
            enableGrav(false);
         }
         else
         {
            allowMovement = true;
            enableGrav(true);
         }
      }
      
      public function setFluidProperties(param1:Object) : void
      {
         var _loc3_:int = 0;
         var _loc2_:Shape = null;
         _loc3_ = 0;
         while(_loc3_ < this.body.shapes.length)
         {
            _loc2_ = this.body.shapes.at(_loc3_);
            _loc2_.fluidProperties.density = param1.density;
            _loc2_.fluidProperties.viscosity = param1.viscosity;
            _loc2_.fluidProperties.gravity = param1.gravity;
            _loc3_++;
         }
      }
      
      public function reCreateBodyCircle(param1:Number) : void
      {
         var _loc3_:int = 0;
         var _loc2_:Shape = null;
         _loc3_ = 0;
         while(_loc3_ < this._body.shapes.length)
         {
            _loc2_ = this._body.shapes.at(_loc3_);
            if(_loc2_ && _loc2_.isCircle())
            {
               Circle(_loc2_).scale(param1 / _loc2_.bounds.width,param1 / _loc2_.bounds.width);
               break;
            }
            _loc3_++;
         }
      }
   }
}

