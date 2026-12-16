package com.wdcgame.engine.nape.utils
{
   import com.wdcgame.utils.Vector2D;
   import nape.callbacks.CbType;
   import nape.dynamics.InteractionFilter;
   import nape.geom.AABB;
   import nape.geom.Mat23;
   import nape.geom.Vec2;
   import nape.phys.Body;
   import nape.phys.BodyType;
   import nape.phys.MassMode;
   import nape.phys.Material;
   
   public class BodyEntity
   {
      
      public var name:String;
      
      public var tag:String;
      
      private var _rotation:Number;
      
      private var _gravMass:Number;
      
      private var _sourceGravMass:Number;
      
      private var _position:Vector2D;
      
      private var _body:Body;
      
      private var _data:BodyUserData;
      
      private var _item:Object;
      
      private var _userData:BodyUserData;
      
      private var _collisionMask:int;
      
      private var _cen:Vec2;
      
      private var _collisionGroup:int;
      
      private var _oldPos:Vec2;
      
      private var _bodyType:BodyType;
      
      private var _oldMax:Mat23;
      
      private var _oldcollisionMask:int = -1;
      
      public function BodyEntity(param1:Body, param2:Object, param3:Vec2 = null)
      {
         super();
         this._cen = param3;
         _item = param2;
         _body = param1;
         _bodyType = param1.type;
         if(!_cen)
         {
            _cen = new Vec2();
         }
         position = new Vector2D();
         _userData = new BodyUserData();
         _userData.bodyEntity = this;
         _body.userData.data = userData;
         if(_item)
         {
            initGroupMask();
            createConstraint();
         }
         _oldPos = param1.position.copy();
         _sourceGravMass = param1.gravMass;
      }
      
      public function get collisionMask() : int
      {
         _collisionMask = _body.shapes.at(0).filter.collisionMask;
         return _collisionMask;
      }
      
      public function get OldcollisionMask() : int
      {
         return _oldcollisionMask;
      }
      
      public function set OldcollisionMask(param1:int) : void
      {
         _oldcollisionMask = param1;
      }
      
      public function get height() : Number
      {
         return _body.bounds.height;
      }
      
      public function get width() : Number
      {
         return _body.bounds.width;
      }
      
      public function get bound() : AABB
      {
         return _body.bounds;
      }
      
      public function set collisionMask(param1:int) : void
      {
         var _loc2_:int = 0;
         _collisionMask = param1;
         _loc2_ = 0;
         while(_loc2_ < _body.shapes.length)
         {
            _body.shapes.at(_loc2_).filter.collisionMask = _collisionMask;
            _loc2_++;
         }
      }
      
      public function set collisionGroup(param1:int) : void
      {
         var _loc2_:int = 0;
         _collisionGroup = param1;
         _loc2_ = 0;
         while(_loc2_ < _body.shapes.length)
         {
            _body.shapes.at(_loc2_).filter.collisionGroup = _collisionGroup;
            _loc2_++;
         }
      }
      
      public function set sensorMask(param1:int) : void
      {
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < _body.shapes.length)
         {
            _body.shapes.at(_loc2_).filter.sensorMask = param1;
            _loc2_++;
         }
      }
      
      public function get sensorMask() : int
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         if(_loc1_ >= _body.shapes.length)
         {
            return -1;
         }
         return _body.shapes.at(_loc1_).filter.sensorMask;
      }
      
      public function set sensorGroup(param1:int) : void
      {
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < _body.shapes.length)
         {
            _body.shapes.at(_loc2_).filter.sensorGroup = param1;
            _loc2_++;
         }
      }
      
      public function get sensorGroup() : int
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         if(_loc1_ >= _body.shapes.length)
         {
            return -1;
         }
         return _body.shapes.at(_loc1_).filter.sensorGroup;
      }
      
      private function createConstraint() : void
      {
         if(_item.hasOwnProperty("collisionGroup"))
         {
            switch(_item.collisionGroup)
            {
               case 256:
                  _body.cbTypes.add(CBTypes.groundType);
                  userData.group = "ground";
                  break;
               case 512:
                  _body.cbTypes.add(CBTypes.floorCbType);
                  userData.group = "floor";
                  break;
               case 1024:
                  _body.cbTypes.add(CBTypes.wallType);
                  userData.group = "wall";
                  break;
               case 8192:
                  _body.cbTypes.add(CBTypes.wallType);
                  userData.group = "wall";
                  break;
               case 65536:
                  _body.cbTypes.add(CBTypes.deadType);
                  userData.group = "ground";
            }
         }
      }
      
      private function initGroupMask() : void
      {
         var _loc1_:int = 0;
         if(_item.hasOwnProperty("collisionGroup"))
         {
            collisionGroup = _item.collisionGroup;
         }
         if(_item.hasOwnProperty("collisionMask"))
         {
            collisionMask = _item.collisionMask;
         }
         if(_item.hasOwnProperty("sensorEnabled"))
         {
            _loc1_ = 0;
            while(_loc1_ < _body.shapes.length)
            {
               _body.shapes.at(_loc1_).sensorEnabled = _item.sensorEnabled == 1 ? true : false;
               _loc1_++;
            }
         }
      }
      
      public function setRole() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < _body.shapes.length)
         {
            _body.shapes.at(_loc1_).material.elasticity = 0;
            _loc1_++;
         }
         userData.group = "role";
      }
      
      public function setSensorEnabled(param1:Boolean) : void
      {
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < _body.shapes.length)
         {
            _body.shapes.at(_loc2_).sensorEnabled = param1;
            _loc2_++;
         }
      }
      
      public function get material() : Material
      {
         return _body.shapes.at(0).material;
      }
      
      public function set material(param1:Material) : void
      {
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < _body.shapes.length)
         {
            _body.shapes.at(_loc2_).material = param1;
            _loc2_++;
         }
      }
      
      public function addCbTypes(param1:CbType) : void
      {
         _body.cbTypes.add(param1);
      }
      
      public function get data() : BodyUserData
      {
         return _data;
      }
      
      public function set data(param1:BodyUserData) : void
      {
         _data = param1;
         param1.bodyEntity = this;
         _body.userData.data = param1;
      }
      
      public function get position() : Vector2D
      {
         _position.setXY(_body.position.x,_body.position.y);
         return _position;
      }
      
      public function set position(param1:Vector2D) : void
      {
         _position = param1;
      }
      
      public function setBodyVelocity(param1:Number, param2:Number) : void
      {
         if(isNaN(param1) == false)
         {
            _body.velocity.x = param1;
         }
         if(isNaN(param2) == false)
         {
            _body.velocity.y = param2;
         }
      }
      
      public function setBodyPosition(param1:Number, param2:Number) : void
      {
         _body.position.x = param1;
         _body.position.y = param2;
         _position.setXY(param1,param2);
      }
      
      public function setBodyRotation(param1:Number) : void
      {
         _body.rotation = param1;
         _rotation = param1;
      }
      
      public function get velocity() : Vec2
      {
         return _body.velocity;
      }
      
      public function set velocity(param1:Vec2) : void
      {
         _body.velocity.setxy(param1.x,param1.y);
      }
      
      public function set gravMass(param1:Number) : void
      {
         _gravMass = param1;
         _body.gravMass = param1;
         _body.massMode = MassMode.FIXED;
      }
      
      public function get gravMass() : Number
      {
         return _body.gravMass;
      }
      
      public function get realBody() : Body
      {
         return _body;
      }
      
      public function get userData() : BodyUserData
      {
         return _userData;
      }
      
      public function get filter() : InteractionFilter
      {
         return _body.shapes.at(0).filter;
      }
      
      public function get collisionGroup() : int
      {
         return _collisionGroup;
      }
      
      public function get rotation() : Number
      {
         return _body.rotation;
      }
      
      public function get Id() : int
      {
         return realBody.id;
      }
      
      public function set rotation(param1:Number) : void
      {
         _rotation = param1;
         _body.rotation = param1;
      }
      
      public function invertCollisionMask(param1:int) : void
      {
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < _body.shapes.length)
         {
            _body.shapes.at(_loc2_).filter.collisionMask = ~param1;
            _loc2_++;
         }
      }
      
      public function destroy() : void
      {
         if(_body && _body.space)
         {
            _body.space.bodies.remove(_body);
         }
         _body = null;
      }
      
      public function setPosition(param1:Number, param2:Number) : void
      {
         _body.position.setxy(param1,param2);
      }
      
      public function freeze() : void
      {
         if(_body.isStatic())
         {
            return;
         }
         _body.type = BodyType.STATIC;
      }
      
      public function unfreeze() : void
      {
         if(_body.isStatic())
         {
            _body.type = BodyType.DYNAMIC;
         }
      }
      
      public function setSize(param1:int, param2:Number, param3:Number, param4:Number, param5:Number) : void
      {
         var _loc7_:int = 0;
         var _loc6_:int = 0;
         var _loc8_:Mat23 = null;
         if(!_oldMax)
         {
            _oldMax = new Mat23();
         }
         if(param4 == 0)
         {
            param4 = 1;
         }
         if(param5 == 0)
         {
            param5 = 1;
         }
         var _loc10_:Number = param4 / _body.shapes.at(0).bounds.width;
         var _loc9_:Number = param5 / _body.shapes.at(0).bounds.height;
         _loc7_ = param2 + param4 / 2;
         _loc6_ = param3 + param5 / 2;
         _loc7_ *= param1;
         if(_oldMax.a != param4 || _oldMax.d != param5)
         {
            _loc8_ = new Mat23(_loc10_,0,0,_loc9_,0,0);
            _body.shapes.at(0).transform(_loc8_);
            _body.shapes.at(0).localCOM = new Vec2(_loc7_,_loc6_);
         }
         _oldMax.a = param4;
         _oldMax.d = param5;
         _oldMax.tx += _loc7_;
         _oldMax.ty += _loc6_;
      }
      
      public function CloseCollide() : void
      {
         collisionGroup = collisionMask = 0;
         sensorGroup = sensorMask = 0;
      }
      
      public function setShapePostion(param1:Number, param2:Number) : void
      {
         _body.shapes.at(0).translate(new Vec2(param1,param2));
      }
      
      public function setShapeScale(param1:Number, param2:Number) : void
      {
         _body.shapes.at(0).scale(param1,param2);
      }
      
      public function setGravMass(param1:Boolean) : void
      {
         if(param1 == false)
         {
            gravMass = 0;
         }
         else
         {
            gravMass = _sourceGravMass;
         }
      }
   }
}

