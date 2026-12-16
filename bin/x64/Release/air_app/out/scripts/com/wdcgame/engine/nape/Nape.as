package com.wdcgame.engine.nape
{
   import com.wdcgame.engine.nape.utils.BodyEntity;
   import com.wdcgame.engine.nape.utils.BodyUserData;
   import com.wdcgame.engine.phys.RigidBody;
   import com.wdcgame.utils.Debug;
   import com.wdcgame.utils.Vector2D;
   import flash.display.DisplayObjectContainer;
   import flash.display.Sprite;
   import flash.utils.Dictionary;
   import models.managers.BattleModelManager;
   import nape.constraint.PivotJoint;
   import nape.geom.Vec2;
   import nape.phys.Body;
   import nape.phys.BodyList;
   import nape.space.Space;
   import nape.util.ShapeDebug;
   
   public class Nape
   {
      
      public static var Ins:Nape;
      
      private static var _ignoreCollision:Dictionary = new Dictionary();
      
      private var _gv:Vec2;
      
      private var _space:Space;
      
      private var stage:DisplayObjectContainer;
      
      private var _debug:ShapeDebug;
      
      private var _deltaTime:Number;
      
      private var _roleGroupIds:Array = [1,2,4,8,16,32,64];
      
      private var _shapeFactory:NapeShapeFactory;
      
      private var hand:PivotJoint;
      
      private var mouseVec2:Vec2;
      
      private var _rigids:Vector.<RigidBody> = new Vector.<RigidBody>();
      
      public function Nape(param1:DisplayObjectContainer, param2:int = 0, param3:int = 200, param4:Number = 0.1)
      {
         super();
         Debug.Log("init Nape");
         if(!param1)
         {
            throw new Error("stage=null");
         }
         this._deltaTime = param4;
         this.stage = param1;
         _gv = new Vec2(param2,param3);
         _space = new Space(_gv);
         _space.worldAngularDrag = 0;
         _space.worldLinearDrag = 0;
         Ins = this;
         _shapeFactory = new NapeShapeFactory(_space);
         new InteractionListeners(_space);
      }
      
      public static function IgnoreCollision(param1:RigidBody, param2:RigidBody, param3:Boolean) : void
      {
         var _loc4_:String = param1.body.id + "_" + param2.body.id;
         var _loc5_:Object = _ignoreCollision[_loc4_];
         if(!_loc5_)
         {
            _loc5_ = {};
            _ignoreCollision[_loc4_] = _loc5_;
         }
         _loc5_.a = param1;
         _loc5_.b = param2;
         _loc5_.ignore = param3;
      }
      
      public static function getIgnoreCollision(param1:RigidBody, param2:RigidBody) : Boolean
      {
         var _loc3_:String = param1.body.id + "_" + param2.body.id;
         if(_ignoreCollision[_loc3_])
         {
            return _ignoreCollision[_loc3_].ignore;
         }
         return false;
      }
      
      public static function Clear() : void
      {
         if(Nape.Ins)
         {
            if(Nape.Ins.space)
            {
               Nape.Ins.Clear();
            }
            Nape.Ins = null;
            for(var _loc1_ in _ignoreCollision)
            {
               delete _ignoreCollision[_loc1_];
            }
         }
      }
      
      public function get hasDebug() : Boolean
      {
         return _debug != null;
      }
      
      public function get space() : Space
      {
         return _space;
      }
      
      public function get shapeFactory() : NapeShapeFactory
      {
         return _shapeFactory;
      }
      
      public function get deltaTime() : Number
      {
         return _deltaTime;
      }
      
      public function createDebug(param1:Sprite = null) : void
      {
         var _loc2_:Number = 25000;
         var _loc3_:Number = 11500;
         if(!_debug)
         {
            _debug = new ShapeDebug(_loc2_,_loc3_);
            _debug.drawConstraints = true;
         }
         if(param1)
         {
            stage = param1;
         }
         stage.addChild(_debug.display);
      }
      
      public function removeDebug() : void
      {
         if(_debug)
         {
            _debug.display.parent.removeChild(_debug.display);
         }
         _debug = null;
      }
      
      public function step() : void
      {
         var _loc2_:* = null;
         var _loc3_:* = null;
         var _loc1_:* = null;
         if(!BattleModelManager.openNape)
         {
            return;
         }
         if(!_space)
         {
            return;
         }
         if(_debug)
         {
            _debug.clear();
         }
         _space.step(deltaTime);
         if(_debug)
         {
            _debug.draw(_space);
            _debug.flush();
         }
         if(hand != null)
         {
            if(hand.active)
            {
               hand.anchor1.setxy(stage.mouseX,stage.mouseY);
            }
         }
      }
      
      public function isAllSleep() : Boolean
      {
         return _space.liveBodies.length == 0;
      }
      
      public function freeze() : void
      {
         var _loc2_:Body = null;
         var _loc1_:BodyEntity = null;
         var _loc3_:int = 0;
         _loc3_ = 0;
         while(_loc3_ < _space.bodies.length)
         {
            _loc2_ = _space.bodies.at(_loc3_);
            _loc1_ = BodyUserData(_loc2_.userData.data).bodyEntity;
            _loc1_.freeze();
            _loc3_++;
         }
      }
      
      public function unfreeze() : void
      {
         var _loc2_:Body = null;
         var _loc1_:BodyEntity = null;
         var _loc3_:int = 0;
         _loc3_ = 0;
         while(_loc3_ < _space.bodies.length)
         {
            _loc2_ = _space.bodies.at(_loc3_);
            _loc1_ = BodyUserData(_loc2_.userData.data).bodyEntity;
            _loc1_.unfreeze();
            _loc3_++;
         }
      }
      
      public function getBodyAtMouse() : Body
      {
         var bodyPressed:Body;
         mouseVec2 = new Vec2(stage.mouseX,stage.mouseY);
         var bodiesUnderMouse:BodyList = space.bodiesUnderPoint(mouseVec2);
         bodiesUnderMouse.foreach(function(param1:Body):void
         {
            bodyPressed = param1;
         });
         return bodyPressed;
      }
      
      public function stopDragBody() : void
      {
         if(hand != null)
         {
            hand.active = false;
         }
      }
      
      public function startDragBody(param1:Body) : void
      {
         if(param1 == null || !param1.isDynamic())
         {
            return;
         }
         if(hand == null)
         {
            hand = new PivotJoint(space.world,null,new Vec2(),new Vec2());
            hand.space = space;
            hand.stiff = false;
         }
         hand.active = true;
         hand.body2 = param1;
         hand.anchor1.set(mouseVec2);
         hand.anchor2 = param1.worldPointToLocal(mouseVec2);
      }
      
      public function Clear() : void
      {
         var _loc1_:Body = null;
         while(this.space.bodies.length > 0)
         {
            _loc1_ = this.space.bodies.at(0);
            this.space.bodies.remove(_loc1_);
         }
         _shapeFactory = null;
         stage = null;
      }
      
      public function createPreRigid() : void
      {
         var _loc2_:int = 0;
         var _loc1_:RigidBody = null;
         _loc2_ = 0;
         while(_loc2_ < 500)
         {
            _loc1_ = new RigidBody("dy",Vector2D.zero);
            _rigids.push(_loc1_);
            _loc2_++;
         }
      }
      
      public function getRigid() : RigidBody
      {
         return _rigids.shift();
      }
   }
}

