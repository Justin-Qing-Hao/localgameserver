package nape.constraint
{
   import nape.geom.MatMN;
   import nape.geom.Vec2;
   import nape.geom.Vec3;
   import nape.phys.Body;
   import nape.space.Space;
   import zpp_nape.constraint.ZPP_PivotJoint;
   import zpp_nape.geom.ZPP_Vec2;
   import zpp_nape.phys.ZPP_Body;
   import zpp_nape.space.ZPP_Space;
   import zpp_nape.util.ZPP_PubPool;
   
   public final class PivotJoint extends Constraint
   {
      
      public var zpp_inner_zn:ZPP_PivotJoint = null;
      
      public function PivotJoint(param1:Body, param2:Body, param3:Vec2, param4:Vec2)
      {
         var _loc5_:* = null as ZPP_Body;
         var _loc9_:* = null as ZPP_Vec2;
         var _loc11_:* = null as Vec2;
         var _loc12_:* = null as ZPP_Vec2;
         zpp_inner_zn = new ZPP_PivotJoint();
         zpp_inner = zpp_inner_zn;
         zpp_inner.outer = this;
         zpp_inner_zn.outer_zn = this;
         super();
         zpp_inner.immutable_midstep("Constraint::" + "body1");
         if(param1 == null)
         {
            _loc5_ = null;
         }
         else
         {
            _loc5_ = param1.zpp_inner;
         }
         if(_loc5_ != zpp_inner_zn.b1)
         {
            if(zpp_inner_zn.b1 != null)
            {
               if((zpp_inner.space == null ? null : zpp_inner.space.outer) != null && zpp_inner_zn.b2 != zpp_inner_zn.b1)
               {
                  if(zpp_inner_zn.b1 != null)
                  {
                     zpp_inner_zn.b1.constraints.remove(zpp_inner);
                  }
               }
               if(zpp_inner.active && (zpp_inner.space == null ? null : zpp_inner.space.outer) != null)
               {
                  zpp_inner_zn.b1.wake();
               }
            }
            zpp_inner_zn.b1 = _loc5_;
            if((zpp_inner.space == null ? null : zpp_inner.space.outer) != null && _loc5_ != null && zpp_inner_zn.b2 != _loc5_)
            {
               if(_loc5_ != null)
               {
                  _loc5_.constraints.add(zpp_inner);
               }
            }
            if(zpp_inner.active && (zpp_inner.space == null ? null : zpp_inner.space.outer) != null)
            {
               zpp_inner.wake();
               if(_loc5_ != null)
               {
                  _loc5_.wake();
               }
            }
         }
         if(zpp_inner_zn.b1 == null)
         {
            null;
         }
         else
         {
            zpp_inner_zn.b1.outer;
         }
         zpp_inner.immutable_midstep("Constraint::" + "body2");
         if(param2 == null)
         {
            _loc5_ = null;
         }
         else
         {
            _loc5_ = param2.zpp_inner;
         }
         if(_loc5_ != zpp_inner_zn.b2)
         {
            if(zpp_inner_zn.b2 != null)
            {
               if((zpp_inner.space == null ? null : zpp_inner.space.outer) != null && zpp_inner_zn.b1 != zpp_inner_zn.b2)
               {
                  if(zpp_inner_zn.b2 != null)
                  {
                     zpp_inner_zn.b2.constraints.remove(zpp_inner);
                  }
               }
               if(zpp_inner.active && (zpp_inner.space == null ? null : zpp_inner.space.outer) != null)
               {
                  zpp_inner_zn.b2.wake();
               }
            }
            zpp_inner_zn.b2 = _loc5_;
            if((zpp_inner.space == null ? null : zpp_inner.space.outer) != null && _loc5_ != null && zpp_inner_zn.b1 != _loc5_)
            {
               if(_loc5_ != null)
               {
                  _loc5_.constraints.add(zpp_inner);
               }
            }
            if(zpp_inner.active && (zpp_inner.space == null ? null : zpp_inner.space.outer) != null)
            {
               zpp_inner.wake();
               if(_loc5_ != null)
               {
                  _loc5_.wake();
               }
            }
         }
         if(zpp_inner_zn.b2 == null)
         {
            null;
         }
         else
         {
            zpp_inner_zn.b2.outer;
         }
         if(zpp_inner_zn.wrap_a1 == null)
         {
            zpp_inner_zn.setup_a1();
         }
         var _loc6_:Vec2 = zpp_inner_zn.wrap_a1;
         _loc9_ = param3.zpp_inner;
         if(_loc9_._validate != null)
         {
            _loc9_._validate();
         }
         var _loc8_:Number = param3.zpp_inner.x;
         _loc9_ = param3.zpp_inner;
         if(_loc9_._validate != null)
         {
            _loc9_._validate();
         }
         var _loc10_:Number = param3.zpp_inner.y;
         §§push(false);
         if((_loc9_ = _loc6_.zpp_inner)._validate != null)
         {
            _loc9_._validate();
         }
         if(_loc6_.zpp_inner.x == _loc8_)
         {
            §§pop();
            _loc9_ = _loc6_.zpp_inner;
            if(_loc9_._validate != null)
            {
               _loc9_._validate();
            }
            §§push(_loc6_.zpp_inner.y == _loc10_);
         }
         if(!§§pop())
         {
            _loc6_.zpp_inner.x = _loc8_;
            _loc6_.zpp_inner.y = _loc10_;
            _loc9_ = _loc6_.zpp_inner;
            if(_loc9_._invalidate != null)
            {
               _loc9_._invalidate(_loc9_);
            }
         }
         var _loc7_:Vec2 = _loc6_;
         if(param3.zpp_inner.weak)
         {
            _loc9_ = param3.zpp_inner;
            param3.zpp_inner.outer = null;
            param3.zpp_inner = null;
            _loc11_ = param3;
            _loc11_.zpp_pool = ZPP_PubPool.poolVec2;
            ZPP_PubPool.poolVec2 = _loc11_;
            _loc12_ = _loc9_;
            if(_loc12_.outer != null)
            {
               _loc12_.outer.zpp_inner = null;
               _loc12_.outer = null;
            }
            _loc12_._isimmutable = null;
            _loc12_._validate = null;
            _loc12_._invalidate = null;
            _loc12_.next = ZPP_Vec2.zpp_pool;
            ZPP_Vec2.zpp_pool = _loc12_;
            true;
         }
         else
         {
            false;
         }
         _loc7_;
         if(zpp_inner_zn.wrap_a1 == null)
         {
            zpp_inner_zn.setup_a1();
         }
         zpp_inner_zn.wrap_a1;
         if(zpp_inner_zn.wrap_a2 == null)
         {
            zpp_inner_zn.setup_a2();
         }
         _loc6_ = zpp_inner_zn.wrap_a2;
         _loc9_ = param4.zpp_inner;
         if(_loc9_._validate != null)
         {
            _loc9_._validate();
         }
         _loc8_ = param4.zpp_inner.x;
         _loc9_ = param4.zpp_inner;
         if(_loc9_._validate != null)
         {
            _loc9_._validate();
         }
         _loc10_ = param4.zpp_inner.y;
         §§push(false);
         if((_loc9_ = _loc6_.zpp_inner)._validate != null)
         {
            _loc9_._validate();
         }
         if(_loc6_.zpp_inner.x == _loc8_)
         {
            §§pop();
            _loc9_ = _loc6_.zpp_inner;
            if(_loc9_._validate != null)
            {
               _loc9_._validate();
            }
            §§push(_loc6_.zpp_inner.y == _loc10_);
         }
         if(!§§pop())
         {
            _loc6_.zpp_inner.x = _loc8_;
            _loc6_.zpp_inner.y = _loc10_;
            _loc9_ = _loc6_.zpp_inner;
            if(_loc9_._invalidate != null)
            {
               _loc9_._invalidate(_loc9_);
            }
         }
         _loc7_ = _loc6_;
         if(param4.zpp_inner.weak)
         {
            _loc9_ = param4.zpp_inner;
            param4.zpp_inner.outer = null;
            param4.zpp_inner = null;
            _loc11_ = param4;
            _loc11_.zpp_pool = ZPP_PubPool.poolVec2;
            ZPP_PubPool.poolVec2 = _loc11_;
            _loc12_ = _loc9_;
            if(_loc12_.outer != null)
            {
               _loc12_.outer.zpp_inner = null;
               _loc12_.outer = null;
            }
            _loc12_._isimmutable = null;
            _loc12_._validate = null;
            _loc12_._invalidate = null;
            _loc12_.next = ZPP_Vec2.zpp_pool;
            ZPP_Vec2.zpp_pool = _loc12_;
            true;
         }
         else
         {
            false;
         }
         _loc7_;
         if(zpp_inner_zn.wrap_a2 == null)
         {
            zpp_inner_zn.setup_a2();
         }
         zpp_inner_zn.wrap_a2;
      }
      
      override public function visitBodies(param1:Function) : void
      {
         if((zpp_inner_zn.b1 == null ? null : zpp_inner_zn.b1.outer) != null)
         {
            param1(zpp_inner_zn.b1 == null ? null : zpp_inner_zn.b1.outer);
         }
         if((zpp_inner_zn.b2 == null ? null : zpp_inner_zn.b2.outer) != null && (zpp_inner_zn.b2 == null ? null : zpp_inner_zn.b2.outer) != (zpp_inner_zn.b1 == null ? null : zpp_inner_zn.b1.outer))
         {
            param1(zpp_inner_zn.b2 == null ? null : zpp_inner_zn.b2.outer);
         }
      }
      
      public function set body2(param1:Body) : Body
      {
         var _loc2_:* = null as ZPP_Body;
         zpp_inner.immutable_midstep("Constraint::" + "body2");
         if(param1 == null)
         {
            _loc2_ = null;
         }
         else
         {
            _loc2_ = param1.zpp_inner;
         }
         if(_loc2_ != zpp_inner_zn.b2)
         {
            if(zpp_inner_zn.b2 != null)
            {
               if((zpp_inner.space == null ? null : zpp_inner.space.outer) != null && zpp_inner_zn.b1 != zpp_inner_zn.b2)
               {
                  if(zpp_inner_zn.b2 != null)
                  {
                     zpp_inner_zn.b2.constraints.remove(zpp_inner);
                  }
               }
               if(zpp_inner.active && (zpp_inner.space == null ? null : zpp_inner.space.outer) != null)
               {
                  zpp_inner_zn.b2.wake();
               }
            }
            zpp_inner_zn.b2 = _loc2_;
            if((zpp_inner.space == null ? null : zpp_inner.space.outer) != null && _loc2_ != null && zpp_inner_zn.b1 != _loc2_)
            {
               if(_loc2_ != null)
               {
                  _loc2_.constraints.add(zpp_inner);
               }
            }
            if(zpp_inner.active && (zpp_inner.space == null ? null : zpp_inner.space.outer) != null)
            {
               zpp_inner.wake();
               if(_loc2_ != null)
               {
                  _loc2_.wake();
               }
            }
         }
         if(zpp_inner_zn.b2 == null)
         {
            return null;
         }
         return zpp_inner_zn.b2.outer;
      }
      
      public function set body1(param1:Body) : Body
      {
         var _loc2_:* = null as ZPP_Body;
         zpp_inner.immutable_midstep("Constraint::" + "body1");
         if(param1 == null)
         {
            _loc2_ = null;
         }
         else
         {
            _loc2_ = param1.zpp_inner;
         }
         if(_loc2_ != zpp_inner_zn.b1)
         {
            if(zpp_inner_zn.b1 != null)
            {
               if((zpp_inner.space == null ? null : zpp_inner.space.outer) != null && zpp_inner_zn.b2 != zpp_inner_zn.b1)
               {
                  if(zpp_inner_zn.b1 != null)
                  {
                     zpp_inner_zn.b1.constraints.remove(zpp_inner);
                  }
               }
               if(zpp_inner.active && (zpp_inner.space == null ? null : zpp_inner.space.outer) != null)
               {
                  zpp_inner_zn.b1.wake();
               }
            }
            zpp_inner_zn.b1 = _loc2_;
            if((zpp_inner.space == null ? null : zpp_inner.space.outer) != null && _loc2_ != null && zpp_inner_zn.b2 != _loc2_)
            {
               if(_loc2_ != null)
               {
                  _loc2_.constraints.add(zpp_inner);
               }
            }
            if(zpp_inner.active && (zpp_inner.space == null ? null : zpp_inner.space.outer) != null)
            {
               zpp_inner.wake();
               if(_loc2_ != null)
               {
                  _loc2_.wake();
               }
            }
         }
         if(zpp_inner_zn.b1 == null)
         {
            return null;
         }
         return zpp_inner_zn.b1.outer;
      }
      
      public function set anchor2(param1:Vec2) : Vec2
      {
         var _loc5_:* = null as ZPP_Vec2;
         var _loc7_:* = null as Vec2;
         var _loc8_:* = null as ZPP_Vec2;
         if(zpp_inner_zn.wrap_a2 == null)
         {
            zpp_inner_zn.setup_a2();
         }
         var _loc2_:Vec2 = zpp_inner_zn.wrap_a2;
         _loc5_ = param1.zpp_inner;
         if(_loc5_._validate != null)
         {
            _loc5_._validate();
         }
         var _loc4_:Number = param1.zpp_inner.x;
         _loc5_ = param1.zpp_inner;
         if(_loc5_._validate != null)
         {
            _loc5_._validate();
         }
         var _loc6_:Number = param1.zpp_inner.y;
         §§push(false);
         if((_loc5_ = _loc2_.zpp_inner)._validate != null)
         {
            _loc5_._validate();
         }
         if(_loc2_.zpp_inner.x == _loc4_)
         {
            §§pop();
            _loc5_ = _loc2_.zpp_inner;
            if(_loc5_._validate != null)
            {
               _loc5_._validate();
            }
            §§push(_loc2_.zpp_inner.y == _loc6_);
         }
         if(!§§pop())
         {
            _loc2_.zpp_inner.x = _loc4_;
            _loc2_.zpp_inner.y = _loc6_;
            _loc5_ = _loc2_.zpp_inner;
            if(_loc5_._invalidate != null)
            {
               _loc5_._invalidate(_loc5_);
            }
         }
         var _loc3_:Vec2 = _loc2_;
         if(param1.zpp_inner.weak)
         {
            _loc5_ = param1.zpp_inner;
            param1.zpp_inner.outer = null;
            param1.zpp_inner = null;
            _loc7_ = param1;
            _loc7_.zpp_pool = ZPP_PubPool.poolVec2;
            ZPP_PubPool.poolVec2 = _loc7_;
            _loc8_ = _loc5_;
            if(_loc8_.outer != null)
            {
               _loc8_.outer.zpp_inner = null;
               _loc8_.outer = null;
            }
            _loc8_._isimmutable = null;
            _loc8_._validate = null;
            _loc8_._invalidate = null;
            _loc8_.next = ZPP_Vec2.zpp_pool;
            ZPP_Vec2.zpp_pool = _loc8_;
            true;
         }
         else
         {
            false;
         }
         _loc3_;
         if(zpp_inner_zn.wrap_a2 == null)
         {
            zpp_inner_zn.setup_a2();
         }
         return zpp_inner_zn.wrap_a2;
      }
      
      public function set anchor1(param1:Vec2) : Vec2
      {
         var _loc5_:* = null as ZPP_Vec2;
         var _loc7_:* = null as Vec2;
         var _loc8_:* = null as ZPP_Vec2;
         if(zpp_inner_zn.wrap_a1 == null)
         {
            zpp_inner_zn.setup_a1();
         }
         var _loc2_:Vec2 = zpp_inner_zn.wrap_a1;
         _loc5_ = param1.zpp_inner;
         if(_loc5_._validate != null)
         {
            _loc5_._validate();
         }
         var _loc4_:Number = param1.zpp_inner.x;
         _loc5_ = param1.zpp_inner;
         if(_loc5_._validate != null)
         {
            _loc5_._validate();
         }
         var _loc6_:Number = param1.zpp_inner.y;
         §§push(false);
         if((_loc5_ = _loc2_.zpp_inner)._validate != null)
         {
            _loc5_._validate();
         }
         if(_loc2_.zpp_inner.x == _loc4_)
         {
            §§pop();
            _loc5_ = _loc2_.zpp_inner;
            if(_loc5_._validate != null)
            {
               _loc5_._validate();
            }
            §§push(_loc2_.zpp_inner.y == _loc6_);
         }
         if(!§§pop())
         {
            _loc2_.zpp_inner.x = _loc4_;
            _loc2_.zpp_inner.y = _loc6_;
            _loc5_ = _loc2_.zpp_inner;
            if(_loc5_._invalidate != null)
            {
               _loc5_._invalidate(_loc5_);
            }
         }
         var _loc3_:Vec2 = _loc2_;
         if(param1.zpp_inner.weak)
         {
            _loc5_ = param1.zpp_inner;
            param1.zpp_inner.outer = null;
            param1.zpp_inner = null;
            _loc7_ = param1;
            _loc7_.zpp_pool = ZPP_PubPool.poolVec2;
            ZPP_PubPool.poolVec2 = _loc7_;
            _loc8_ = _loc5_;
            if(_loc8_.outer != null)
            {
               _loc8_.outer.zpp_inner = null;
               _loc8_.outer = null;
            }
            _loc8_._isimmutable = null;
            _loc8_._validate = null;
            _loc8_._invalidate = null;
            _loc8_.next = ZPP_Vec2.zpp_pool;
            ZPP_Vec2.zpp_pool = _loc8_;
            true;
         }
         else
         {
            false;
         }
         _loc3_;
         if(zpp_inner_zn.wrap_a1 == null)
         {
            zpp_inner_zn.setup_a1();
         }
         return zpp_inner_zn.wrap_a1;
      }
      
      override public function impulse() : MatMN
      {
         var _loc1_:MatMN = new MatMN(2,1);
         _loc1_.zpp_inner.x[0 * _loc1_.zpp_inner.n] = zpp_inner_zn.jAccx;
         _loc1_.zpp_inner.x[_loc1_.zpp_inner.n] = zpp_inner_zn.jAccy;
         return _loc1_;
      }
      
      public function get body2() : Body
      {
         if(zpp_inner_zn.b2 == null)
         {
            return null;
         }
         return zpp_inner_zn.b2.outer;
      }
      
      public function get body1() : Body
      {
         if(zpp_inner_zn.b1 == null)
         {
            return null;
         }
         return zpp_inner_zn.b1.outer;
      }
      
      public function get anchor2() : Vec2
      {
         if(zpp_inner_zn.wrap_a2 == null)
         {
            zpp_inner_zn.setup_a2();
         }
         return zpp_inner_zn.wrap_a2;
      }
      
      public function get anchor1() : Vec2
      {
         if(zpp_inner_zn.wrap_a1 == null)
         {
            zpp_inner_zn.setup_a1();
         }
         return zpp_inner_zn.wrap_a1;
      }
      
      override public function bodyImpulse(param1:Body) : Vec3
      {
         if(!zpp_inner.active)
         {
            return Vec3.get();
         }
         return zpp_inner_zn.bodyImpulse(param1.zpp_inner);
      }
   }
}

