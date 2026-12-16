package nape.phys
{
   import nape.callbacks.InteractionType;
   import nape.constraint.Constraint;
   import nape.constraint.ConstraintIterator;
   import nape.constraint.ConstraintList;
   import nape.dynamics.Arbiter;
   import nape.dynamics.ArbiterIterator;
   import nape.dynamics.ArbiterList;
   import nape.dynamics.CollisionArbiter;
   import nape.dynamics.FluidArbiter;
   import nape.dynamics.InteractionFilter;
   import nape.geom.AABB;
   import nape.geom.Mat23;
   import nape.geom.Vec2;
   import nape.geom.Vec3;
   import nape.shape.Shape;
   import nape.shape.ShapeList;
   import nape.space.Space;
   import zpp_nape.callbacks.ZPP_CbType;
   import zpp_nape.constraint.ZPP_Constraint;
   import zpp_nape.dynamics.ZPP_Arbiter;
   import zpp_nape.geom.ZPP_Vec2;
   import zpp_nape.geom.ZPP_Vec3;
   import zpp_nape.phys.ZPP_Body;
   import zpp_nape.phys.ZPP_Compound;
   import zpp_nape.phys.ZPP_FluidProperties;
   import zpp_nape.shape.ZPP_Shape;
   import zpp_nape.space.ZPP_Space;
   import zpp_nape.util.ZNPList_ZPP_Arbiter;
   import zpp_nape.util.ZNPNode_ZPP_Constraint;
   import zpp_nape.util.ZNPNode_ZPP_Shape;
   import zpp_nape.util.ZPP_ArbiterList;
   import zpp_nape.util.ZPP_ConstraintList;
   import zpp_nape.util.ZPP_Flags;
   import zpp_nape.util.ZPP_PubPool;
   
   public final class Body extends Interactor
   {
      
      public var zpp_inner:ZPP_Body = null;
      
      public var debugDraw:Boolean = true;
      
      public function Body(param1:BodyType = undefined, param2:Vec2 = undefined)
      {
         var _loc3_:* = null as ZPP_Vec2;
         var _loc4_:* = null as BodyType;
         var _loc5_:int = 0;
         var _loc6_:* = null as Vec2;
         var _loc7_:* = null as ZPP_Vec2;
         super();
         zpp_inner = new ZPP_Body();
         zpp_inner.outer = this;
         zpp_inner.outer_i = this;
         zpp_inner_i = zpp_inner;
         if(param2 != null)
         {
            _loc3_ = param2.zpp_inner;
            if(_loc3_._validate != null)
            {
               _loc3_._validate();
            }
            zpp_inner.posx = param2.zpp_inner.x;
            _loc3_ = param2.zpp_inner;
            if(_loc3_._validate != null)
            {
               _loc3_._validate();
            }
            zpp_inner.posy = param2.zpp_inner.y;
         }
         else
         {
            zpp_inner.posx = 0;
            zpp_inner.posy = 0;
         }
         if(param1 == null)
         {
            if(ZPP_Flags.BodyType_DYNAMIC == null)
            {
               ZPP_Flags.§internal§ = true;
               ZPP_Flags.BodyType_DYNAMIC = new BodyType();
               ZPP_Flags.§internal§ = false;
            }
            _loc4_ = ZPP_Flags.BodyType_DYNAMIC;
         }
         else
         {
            _loc4_ = param1;
         }
         zpp_inner.immutable_midstep("Body::type");
         if(ZPP_Body.types[zpp_inner.type] != _loc4_)
         {
            §§push(_loc4_);
            if(ZPP_Flags.BodyType_DYNAMIC == null)
            {
               ZPP_Flags.§internal§ = true;
               ZPP_Flags.BodyType_DYNAMIC = new BodyType();
               ZPP_Flags.§internal§ = false;
            }
            if(§§pop() == ZPP_Flags.BodyType_DYNAMIC)
            {
               _loc5_ = ZPP_Flags.id_BodyType_DYNAMIC;
            }
            else
            {
               §§push(_loc4_);
               if(ZPP_Flags.BodyType_KINEMATIC == null)
               {
                  ZPP_Flags.§internal§ = true;
                  ZPP_Flags.BodyType_KINEMATIC = new BodyType();
                  ZPP_Flags.§internal§ = false;
               }
               if(§§pop() == ZPP_Flags.BodyType_KINEMATIC)
               {
                  _loc5_ = ZPP_Flags.id_BodyType_KINEMATIC;
               }
               else
               {
                  _loc5_ = ZPP_Flags.id_BodyType_STATIC;
               }
            }
            if(_loc5_ == ZPP_Flags.id_BodyType_STATIC && zpp_inner.space != null)
            {
               zpp_inner.velx = 0;
               zpp_inner.vely = 0;
               zpp_inner.angvel = 0;
            }
            zpp_inner.invalidate_type();
            if(zpp_inner.space != null)
            {
               zpp_inner.space.transmitType(zpp_inner,_loc5_);
            }
            else
            {
               zpp_inner.type = _loc5_;
            }
         }
         ZPP_Body.types[zpp_inner.type];
         if(param2 != null)
         {
            if(param2.zpp_inner.weak)
            {
               _loc3_ = param2.zpp_inner;
               param2.zpp_inner.outer = null;
               param2.zpp_inner = null;
               _loc6_ = param2;
               _loc6_.zpp_pool = ZPP_PubPool.poolVec2;
               ZPP_PubPool.poolVec2 = _loc6_;
               _loc7_ = _loc3_;
               if(_loc7_.outer != null)
               {
                  _loc7_.outer.zpp_inner = null;
                  _loc7_.outer = null;
               }
               _loc7_._isimmutable = null;
               _loc7_._validate = null;
               _loc7_._invalidate = null;
               _loc7_.next = ZPP_Vec2.zpp_pool;
               ZPP_Vec2.zpp_pool = _loc7_;
               true;
            }
            else
            {
               false;
            }
         }
         zpp_inner_i.insert_cbtype(ZPP_CbType.ANY_BODY.zpp_inner);
      }
      
      public function worldVectorToLocal(param1:Vec2, param2:Boolean = false) : Vec2
      {
         var _loc6_:* = null as ZPP_Vec2;
         var _loc7_:* = null as Vec2;
         var _loc8_:* = null as ZPP_Vec2;
         var _loc9_:Boolean = false;
         var _loc3_:ZPP_Body = zpp_inner;
         if(_loc3_.zip_axis)
         {
            _loc3_.zip_axis = false;
            _loc3_.axisx = Math.sin(_loc3_.rot);
            _loc3_.axisy = Math.cos(_loc3_.rot);
            null;
         }
         var _loc4_:Number = 0;
         var _loc5_:Number = 0;
         _loc6_ = param1.zpp_inner;
         if(_loc6_._validate != null)
         {
            _loc6_._validate();
         }
         §§push(param1.zpp_inner.x * zpp_inner.axisy);
         if((_loc6_ = param1.zpp_inner)._validate != null)
         {
            _loc6_._validate();
         }
         _loc4_ = §§pop() + param1.zpp_inner.y * zpp_inner.axisx;
         _loc6_ = param1.zpp_inner;
         if(_loc6_._validate != null)
         {
            _loc6_._validate();
         }
         §§push(param1.zpp_inner.y * zpp_inner.axisy);
         if((_loc6_ = param1.zpp_inner)._validate != null)
         {
            _loc6_._validate();
         }
         _loc5_ = §§pop() - param1.zpp_inner.x * zpp_inner.axisx;
         if(param1.zpp_inner.weak)
         {
            _loc6_ = param1.zpp_inner;
            param1.zpp_inner.outer = null;
            param1.zpp_inner = null;
            _loc7_ = param1;
            _loc7_.zpp_pool = ZPP_PubPool.poolVec2;
            ZPP_PubPool.poolVec2 = _loc7_;
            _loc8_ = _loc6_;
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
         if(ZPP_PubPool.poolVec2 == null)
         {
            _loc7_ = new Vec2();
         }
         else
         {
            _loc7_ = ZPP_PubPool.poolVec2;
            ZPP_PubPool.poolVec2 = _loc7_.zpp_pool;
            _loc7_.zpp_pool = null;
         }
         if(_loc7_.zpp_inner == null)
         {
            _loc9_ = false;
            if(ZPP_Vec2.zpp_pool == null)
            {
               _loc6_ = new ZPP_Vec2();
            }
            else
            {
               _loc6_ = ZPP_Vec2.zpp_pool;
               ZPP_Vec2.zpp_pool = _loc6_.next;
               _loc6_.next = null;
            }
            _loc6_.weak = false;
            _loc6_._immutable = _loc9_;
            _loc6_.x = _loc4_;
            _loc6_.y = _loc5_;
            _loc7_.zpp_inner = _loc6_;
            _loc7_.zpp_inner.outer = _loc7_;
         }
         else
         {
            §§push(false);
            if((_loc6_ = _loc7_.zpp_inner)._validate != null)
            {
               _loc6_._validate();
            }
            if(_loc7_.zpp_inner.x == _loc4_)
            {
               §§pop();
               _loc6_ = _loc7_.zpp_inner;
               if(_loc6_._validate != null)
               {
                  _loc6_._validate();
               }
               §§push(_loc7_.zpp_inner.y == _loc5_);
            }
            if(!§§pop())
            {
               _loc7_.zpp_inner.x = _loc4_;
               _loc7_.zpp_inner.y = _loc5_;
               _loc6_ = _loc7_.zpp_inner;
               if(_loc6_._invalidate != null)
               {
                  _loc6_._invalidate(_loc6_);
               }
            }
            _loc7_;
         }
         _loc7_.zpp_inner.weak = param2;
         return _loc7_;
      }
      
      public function worldPointToLocal(param1:Vec2, param2:Boolean = false) : Vec2
      {
         var _loc8_:* = null as ZPP_Vec2;
         var _loc9_:* = null as Vec2;
         var _loc10_:* = null as ZPP_Vec2;
         var _loc11_:Boolean = false;
         var _loc3_:ZPP_Body = zpp_inner;
         if(_loc3_.zip_axis)
         {
            _loc3_.zip_axis = false;
            _loc3_.axisx = Math.sin(_loc3_.rot);
            _loc3_.axisy = Math.cos(_loc3_.rot);
            null;
         }
         var _loc4_:Number = 0;
         var _loc5_:Number = 0;
         var _loc6_:Number = 0;
         var _loc7_:Number = 0;
         _loc8_ = param1.zpp_inner;
         if(_loc8_._validate != null)
         {
            _loc8_._validate();
         }
         _loc6_ = param1.zpp_inner.x - zpp_inner.posx;
         _loc8_ = param1.zpp_inner;
         if(_loc8_._validate != null)
         {
            _loc8_._validate();
         }
         _loc7_ = param1.zpp_inner.y - zpp_inner.posy;
         _loc4_ = _loc6_ * zpp_inner.axisy + _loc7_ * zpp_inner.axisx;
         _loc5_ = _loc7_ * zpp_inner.axisy - _loc6_ * zpp_inner.axisx;
         if(param1.zpp_inner.weak)
         {
            _loc8_ = param1.zpp_inner;
            param1.zpp_inner.outer = null;
            param1.zpp_inner = null;
            _loc9_ = param1;
            _loc9_.zpp_pool = ZPP_PubPool.poolVec2;
            ZPP_PubPool.poolVec2 = _loc9_;
            _loc10_ = _loc8_;
            if(_loc10_.outer != null)
            {
               _loc10_.outer.zpp_inner = null;
               _loc10_.outer = null;
            }
            _loc10_._isimmutable = null;
            _loc10_._validate = null;
            _loc10_._invalidate = null;
            _loc10_.next = ZPP_Vec2.zpp_pool;
            ZPP_Vec2.zpp_pool = _loc10_;
            true;
         }
         else
         {
            false;
         }
         if(ZPP_PubPool.poolVec2 == null)
         {
            _loc9_ = new Vec2();
         }
         else
         {
            _loc9_ = ZPP_PubPool.poolVec2;
            ZPP_PubPool.poolVec2 = _loc9_.zpp_pool;
            _loc9_.zpp_pool = null;
         }
         if(_loc9_.zpp_inner == null)
         {
            _loc11_ = false;
            if(ZPP_Vec2.zpp_pool == null)
            {
               _loc8_ = new ZPP_Vec2();
            }
            else
            {
               _loc8_ = ZPP_Vec2.zpp_pool;
               ZPP_Vec2.zpp_pool = _loc8_.next;
               _loc8_.next = null;
            }
            _loc8_.weak = false;
            _loc8_._immutable = _loc11_;
            _loc8_.x = _loc4_;
            _loc8_.y = _loc5_;
            _loc9_.zpp_inner = _loc8_;
            _loc9_.zpp_inner.outer = _loc9_;
         }
         else
         {
            §§push(false);
            if((_loc8_ = _loc9_.zpp_inner)._validate != null)
            {
               _loc8_._validate();
            }
            if(_loc9_.zpp_inner.x == _loc4_)
            {
               §§pop();
               _loc8_ = _loc9_.zpp_inner;
               if(_loc8_._validate != null)
               {
                  _loc8_._validate();
               }
               §§push(_loc9_.zpp_inner.y == _loc5_);
            }
            if(!§§pop())
            {
               _loc9_.zpp_inner.x = _loc4_;
               _loc9_.zpp_inner.y = _loc5_;
               _loc8_ = _loc9_.zpp_inner;
               if(_loc8_._invalidate != null)
               {
                  _loc8_._invalidate(_loc8_);
               }
            }
            _loc9_;
         }
         _loc9_.zpp_inner.weak = param2;
         return _loc9_;
      }
      
      public function translateShapes(param1:Vec2) : Body
      {
         var _loc4_:* = null as ZPP_Shape;
         var _loc5_:* = null as ZPP_Vec2;
         var _loc6_:* = null as Vec2;
         var _loc7_:* = null as ZPP_Vec2;
         zpp_inner.immutable_midstep("Body::translateShapes()");
         var _loc2_:Boolean = param1.zpp_inner.weak;
         param1.zpp_inner.weak = false;
         var _loc3_:ZNPNode_ZPP_Shape = zpp_inner.shapes.head;
         while(_loc3_ != null)
         {
            _loc4_ = _loc3_.elt;
            _loc4_.outer.translate(param1);
            _loc3_ = _loc3_.next;
         }
         param1.zpp_inner.weak = _loc2_;
         if(param1.zpp_inner.weak)
         {
            _loc5_ = param1.zpp_inner;
            param1.zpp_inner.outer = null;
            param1.zpp_inner = null;
            _loc6_ = param1;
            _loc6_.zpp_pool = ZPP_PubPool.poolVec2;
            ZPP_PubPool.poolVec2 = _loc6_;
            _loc7_ = _loc5_;
            if(_loc7_.outer != null)
            {
               _loc7_.outer.zpp_inner = null;
               _loc7_.outer = null;
            }
            _loc7_._isimmutable = null;
            _loc7_._validate = null;
            _loc7_._invalidate = null;
            _loc7_.next = ZPP_Vec2.zpp_pool;
            ZPP_Vec2.zpp_pool = _loc7_;
            true;
         }
         else
         {
            false;
         }
         return this;
      }
      
      public function transformShapes(param1:Mat23) : Body
      {
         var _loc3_:* = null as ZPP_Shape;
         zpp_inner.immutable_midstep("Body::transformShapes()");
         var _loc2_:ZNPNode_ZPP_Shape = zpp_inner.shapes.head;
         while(_loc2_ != null)
         {
            _loc3_ = _loc2_.elt;
            _loc3_.outer.transform(param1);
            _loc2_ = _loc2_.next;
         }
         return this;
      }
      
      public function totalImpulse(param1:Body = undefined, param2:Boolean = false) : Vec3
      {
         var _loc8_:* = null as Arbiter;
         var _loc9_:int = 0;
         var _loc10_:* = null as ZPP_Arbiter;
         var _loc11_:* = null as Vec3;
         var _loc12_:int = 0;
         var _loc13_:* = null as ZPP_Vec3;
         var _loc15_:* = null as ZPP_Constraint;
         var _loc3_:Number = 0;
         var _loc4_:Number = 0;
         var _loc5_:Number = 0;
         var _loc6_:ZNPList_ZPP_Arbiter = zpp_inner.arbiters;
         if(zpp_inner.wrap_arbiters == null)
         {
            zpp_inner.wrap_arbiters = ZPP_ArbiterList.get(zpp_inner.arbiters,true);
         }
         var _loc7_:ArbiterIterator = zpp_inner.wrap_arbiters.iterator();
         while(true)
         {
            _loc7_.zpp_inner.zpp_inner.valmod();
            _loc9_ = _loc7_.zpp_inner.zpp_gl();
            _loc7_.zpp_critical = true;
            if(!(_loc7_.zpp_i < _loc9_ ? true : (_loc7_.zpp_next = ArbiterIterator.zpp_pool,ArbiterIterator.zpp_pool = _loc7_,_loc7_.zpp_inner = null,false)))
            {
               break;
            }
            _loc7_.zpp_critical = false;
            var _temp_2:* = _loc7_.zpp_inner;
            _loc7_.zpp_i = int((_loc9_ = _loc7_.zpp_i) + 1);
            _loc8_ = _temp_2.at(_loc9_);
            _loc10_ = _loc8_.zpp_inner;
            if(_loc10_.type != ZPP_Arbiter.SENSOR)
            {
               if(!(param1 != null && _loc10_.b2 != param1.zpp_inner && _loc10_.b1 != param1.zpp_inner))
               {
                  _loc11_ = _loc10_.wrapper().totalImpulse(this,param2);
                  _loc12_ = _loc9_ = 1;
                  §§push(_loc3_);
                  if((_loc13_ = _loc11_.zpp_inner)._validate != null)
                  {
                     _loc13_._validate();
                  }
                  _loc3_ = §§pop() + _loc11_.zpp_inner.x * _loc12_;
                  §§push(_loc4_);
                  if((_loc13_ = _loc11_.zpp_inner)._validate != null)
                  {
                     _loc13_._validate();
                  }
                  _loc4_ = §§pop() + _loc11_.zpp_inner.y * _loc12_;
                  §§push(_loc5_);
                  if((_loc13_ = _loc11_.zpp_inner)._validate != null)
                  {
                     _loc13_._validate();
                  }
                  _loc5_ = §§pop() + _loc11_.zpp_inner.z * _loc9_;
                  _loc11_.dispose();
               }
            }
         }
         var _loc14_:ZNPNode_ZPP_Constraint = zpp_inner.constraints.head;
         while(_loc14_ != null)
         {
            _loc15_ = _loc14_.elt;
            if(_loc15_.active)
            {
               _loc11_ = _loc15_.outer.bodyImpulse(this);
               _loc12_ = _loc9_ = 1;
               §§push(_loc3_);
               if((_loc13_ = _loc11_.zpp_inner)._validate != null)
               {
                  _loc13_._validate();
               }
               _loc3_ = §§pop() + _loc11_.zpp_inner.x * _loc12_;
               §§push(_loc4_);
               if((_loc13_ = _loc11_.zpp_inner)._validate != null)
               {
                  _loc13_._validate();
               }
               _loc4_ = §§pop() + _loc11_.zpp_inner.y * _loc12_;
               §§push(_loc5_);
               if((_loc13_ = _loc11_.zpp_inner)._validate != null)
               {
                  _loc13_._validate();
               }
               _loc5_ = §§pop() + _loc11_.zpp_inner.z * _loc9_;
               _loc11_.dispose();
            }
            _loc14_ = _loc14_.next;
         }
         return Vec3.get(_loc3_,_loc4_,_loc5_);
      }
      
      public function totalFluidImpulse(param1:Body = undefined) : Vec3
      {
         var _loc7_:* = null as Arbiter;
         var _loc8_:int = 0;
         var _loc9_:* = null as ZPP_Arbiter;
         var _loc10_:* = null as Vec3;
         var _loc11_:* = null as Arbiter;
         var _loc12_:int = 0;
         var _loc13_:* = null as ZPP_Vec3;
         var _loc2_:Number = 0;
         var _loc3_:Number = 0;
         var _loc4_:Number = 0;
         var _loc5_:ZNPList_ZPP_Arbiter = zpp_inner.arbiters;
         if(zpp_inner.wrap_arbiters == null)
         {
            zpp_inner.wrap_arbiters = ZPP_ArbiterList.get(zpp_inner.arbiters,true);
         }
         var _loc6_:ArbiterIterator = zpp_inner.wrap_arbiters.iterator();
         while(true)
         {
            _loc6_.zpp_inner.zpp_inner.valmod();
            _loc8_ = _loc6_.zpp_inner.zpp_gl();
            _loc6_.zpp_critical = true;
            if(!(_loc6_.zpp_i < _loc8_ ? true : (_loc6_.zpp_next = ArbiterIterator.zpp_pool,ArbiterIterator.zpp_pool = _loc6_,_loc6_.zpp_inner = null,false)))
            {
               break;
            }
            _loc6_.zpp_critical = false;
            var _temp_2:* = _loc6_.zpp_inner;
            _loc6_.zpp_i = int((_loc8_ = _loc6_.zpp_i) + 1);
            _loc7_ = _temp_2.at(_loc8_);
            _loc9_ = _loc7_.zpp_inner;
            if(_loc9_.type == ZPP_Arbiter.FLUID)
            {
               if(!(param1 != null && _loc9_.b2 != param1.zpp_inner && _loc9_.b1 != param1.zpp_inner))
               {
                  _loc11_ = _loc9_.wrapper();
                  _loc10_ = (_loc11_.zpp_inner.type == ZPP_Arbiter.FLUID ? _loc11_.zpp_inner.fluidarb.outer_zn : null).totalImpulse(this);
                  _loc12_ = _loc8_ = 1;
                  §§push(_loc2_);
                  if((_loc13_ = _loc10_.zpp_inner)._validate != null)
                  {
                     _loc13_._validate();
                  }
                  _loc2_ = §§pop() + _loc10_.zpp_inner.x * _loc12_;
                  §§push(_loc3_);
                  if((_loc13_ = _loc10_.zpp_inner)._validate != null)
                  {
                     _loc13_._validate();
                  }
                  _loc3_ = §§pop() + _loc10_.zpp_inner.y * _loc12_;
                  §§push(_loc4_);
                  if((_loc13_ = _loc10_.zpp_inner)._validate != null)
                  {
                     _loc13_._validate();
                  }
                  _loc4_ = §§pop() + _loc10_.zpp_inner.z * _loc8_;
                  _loc10_.dispose();
               }
            }
         }
         return Vec3.get(_loc2_,_loc3_,_loc4_);
      }
      
      public function totalContactsImpulse(param1:Body = undefined, param2:Boolean = false) : Vec3
      {
         var _loc8_:* = null as Arbiter;
         var _loc9_:int = 0;
         var _loc10_:* = null as ZPP_Arbiter;
         var _loc11_:* = null as Vec3;
         var _loc12_:* = null as Arbiter;
         var _loc13_:int = 0;
         var _loc14_:* = null as ZPP_Vec3;
         var _loc3_:Number = 0;
         var _loc4_:Number = 0;
         var _loc5_:Number = 0;
         var _loc6_:ZNPList_ZPP_Arbiter = zpp_inner.arbiters;
         if(zpp_inner.wrap_arbiters == null)
         {
            zpp_inner.wrap_arbiters = ZPP_ArbiterList.get(zpp_inner.arbiters,true);
         }
         var _loc7_:ArbiterIterator = zpp_inner.wrap_arbiters.iterator();
         while(true)
         {
            _loc7_.zpp_inner.zpp_inner.valmod();
            _loc9_ = _loc7_.zpp_inner.zpp_gl();
            _loc7_.zpp_critical = true;
            if(!(_loc7_.zpp_i < _loc9_ ? true : (_loc7_.zpp_next = ArbiterIterator.zpp_pool,ArbiterIterator.zpp_pool = _loc7_,_loc7_.zpp_inner = null,false)))
            {
               break;
            }
            _loc7_.zpp_critical = false;
            var _temp_2:* = _loc7_.zpp_inner;
            _loc7_.zpp_i = int((_loc9_ = _loc7_.zpp_i) + 1);
            _loc8_ = _temp_2.at(_loc9_);
            _loc10_ = _loc8_.zpp_inner;
            if(_loc10_.type == ZPP_Arbiter.COL)
            {
               if(!(param1 != null && _loc10_.b2 != param1.zpp_inner && _loc10_.b1 != param1.zpp_inner))
               {
                  _loc12_ = _loc10_.wrapper();
                  _loc11_ = (_loc12_.zpp_inner.type == ZPP_Arbiter.COL ? _loc12_.zpp_inner.colarb.outer_zn : null).totalImpulse(this,param2);
                  _loc13_ = _loc9_ = 1;
                  §§push(_loc3_);
                  if((_loc14_ = _loc11_.zpp_inner)._validate != null)
                  {
                     _loc14_._validate();
                  }
                  _loc3_ = §§pop() + _loc11_.zpp_inner.x * _loc13_;
                  §§push(_loc4_);
                  if((_loc14_ = _loc11_.zpp_inner)._validate != null)
                  {
                     _loc14_._validate();
                  }
                  _loc4_ = §§pop() + _loc11_.zpp_inner.y * _loc13_;
                  §§push(_loc5_);
                  if((_loc14_ = _loc11_.zpp_inner)._validate != null)
                  {
                     _loc14_._validate();
                  }
                  _loc5_ = §§pop() + _loc11_.zpp_inner.z * _loc9_;
                  _loc11_.dispose();
               }
            }
         }
         return Vec3.get(_loc3_,_loc4_,_loc5_);
      }
      
      override public function toString() : String
      {
         return (zpp_inner.world ? "(space::world" : "(" + (zpp_inner.type == ZPP_Flags.id_BodyType_DYNAMIC ? "dynamic" : (zpp_inner.type == ZPP_Flags.id_BodyType_STATIC ? "static" : "kinematic"))) + ")#" + zpp_inner_i.id;
      }
      
      public function tangentImpulse(param1:Body = undefined, param2:Boolean = false) : Vec3
      {
         var _loc8_:* = null as Arbiter;
         var _loc9_:int = 0;
         var _loc10_:* = null as ZPP_Arbiter;
         var _loc11_:* = null as Vec3;
         var _loc12_:* = null as Arbiter;
         var _loc13_:int = 0;
         var _loc14_:* = null as ZPP_Vec3;
         var _loc3_:Number = 0;
         var _loc4_:Number = 0;
         var _loc5_:Number = 0;
         var _loc6_:ZNPList_ZPP_Arbiter = zpp_inner.arbiters;
         if(zpp_inner.wrap_arbiters == null)
         {
            zpp_inner.wrap_arbiters = ZPP_ArbiterList.get(zpp_inner.arbiters,true);
         }
         var _loc7_:ArbiterIterator = zpp_inner.wrap_arbiters.iterator();
         while(true)
         {
            _loc7_.zpp_inner.zpp_inner.valmod();
            _loc9_ = _loc7_.zpp_inner.zpp_gl();
            _loc7_.zpp_critical = true;
            if(!(_loc7_.zpp_i < _loc9_ ? true : (_loc7_.zpp_next = ArbiterIterator.zpp_pool,ArbiterIterator.zpp_pool = _loc7_,_loc7_.zpp_inner = null,false)))
            {
               break;
            }
            _loc7_.zpp_critical = false;
            var _temp_2:* = _loc7_.zpp_inner;
            _loc7_.zpp_i = int((_loc9_ = _loc7_.zpp_i) + 1);
            _loc8_ = _temp_2.at(_loc9_);
            _loc10_ = _loc8_.zpp_inner;
            if(_loc10_.type == ZPP_Arbiter.COL)
            {
               if(!(param1 != null && _loc10_.b2 != param1.zpp_inner && _loc10_.b1 != param1.zpp_inner))
               {
                  _loc12_ = _loc10_.wrapper();
                  _loc11_ = (_loc12_.zpp_inner.type == ZPP_Arbiter.COL ? _loc12_.zpp_inner.colarb.outer_zn : null).tangentImpulse(this,param2);
                  _loc13_ = _loc9_ = 1;
                  §§push(_loc3_);
                  if((_loc14_ = _loc11_.zpp_inner)._validate != null)
                  {
                     _loc14_._validate();
                  }
                  _loc3_ = §§pop() + _loc11_.zpp_inner.x * _loc13_;
                  §§push(_loc4_);
                  if((_loc14_ = _loc11_.zpp_inner)._validate != null)
                  {
                     _loc14_._validate();
                  }
                  _loc4_ = §§pop() + _loc11_.zpp_inner.y * _loc13_;
                  §§push(_loc5_);
                  if((_loc14_ = _loc11_.zpp_inner)._validate != null)
                  {
                     _loc14_._validate();
                  }
                  _loc5_ = §§pop() + _loc11_.zpp_inner.z * _loc9_;
                  _loc11_.dispose();
               }
            }
         }
         return Vec3.get(_loc3_,_loc4_,_loc5_);
      }
      
      public function set velocity(param1:Vec2) : Vec2
      {
         var _loc5_:* = null as ZPP_Vec2;
         var _loc7_:* = null as Vec2;
         var _loc8_:* = null as ZPP_Vec2;
         if(zpp_inner.wrap_vel == null)
         {
            zpp_inner.setupVelocity();
         }
         var _loc2_:Vec2 = zpp_inner.wrap_vel;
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
         if(zpp_inner.wrap_vel == null)
         {
            zpp_inner.setupVelocity();
         }
         return zpp_inner.wrap_vel;
      }
      
      public function set type(param1:BodyType) : BodyType
      {
         var _loc2_:int = 0;
         zpp_inner.immutable_midstep("Body::type");
         if(ZPP_Body.types[zpp_inner.type] != param1)
         {
            §§push(param1);
            if(ZPP_Flags.BodyType_DYNAMIC == null)
            {
               ZPP_Flags.§internal§ = true;
               ZPP_Flags.BodyType_DYNAMIC = new BodyType();
               ZPP_Flags.§internal§ = false;
            }
            if(§§pop() == ZPP_Flags.BodyType_DYNAMIC)
            {
               _loc2_ = ZPP_Flags.id_BodyType_DYNAMIC;
            }
            else
            {
               §§push(param1);
               if(ZPP_Flags.BodyType_KINEMATIC == null)
               {
                  ZPP_Flags.§internal§ = true;
                  ZPP_Flags.BodyType_KINEMATIC = new BodyType();
                  ZPP_Flags.§internal§ = false;
               }
               if(§§pop() == ZPP_Flags.BodyType_KINEMATIC)
               {
                  _loc2_ = ZPP_Flags.id_BodyType_KINEMATIC;
               }
               else
               {
                  _loc2_ = ZPP_Flags.id_BodyType_STATIC;
               }
            }
            if(_loc2_ == ZPP_Flags.id_BodyType_STATIC && zpp_inner.space != null)
            {
               zpp_inner.velx = 0;
               zpp_inner.vely = 0;
               zpp_inner.angvel = 0;
            }
            zpp_inner.invalidate_type();
            if(zpp_inner.space != null)
            {
               zpp_inner.space.transmitType(zpp_inner,_loc2_);
            }
            else
            {
               zpp_inner.type = _loc2_;
            }
         }
         return ZPP_Body.types[zpp_inner.type];
      }
      
      public function set torque(param1:Number) : Number
      {
         if(zpp_inner.torque != param1)
         {
            zpp_inner.torque = param1;
            zpp_inner.wake();
         }
         return zpp_inner.torque;
      }
      
      public function set surfaceVel(param1:Vec2) : Vec2
      {
         var _loc5_:* = null as ZPP_Vec2;
         var _loc7_:* = null as Vec2;
         var _loc8_:* = null as ZPP_Vec2;
         if(zpp_inner.wrap_svel == null)
         {
            zpp_inner.setupsvel();
         }
         var _loc2_:Vec2 = zpp_inner.wrap_svel;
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
         if(zpp_inner.wrap_svel == null)
         {
            zpp_inner.setupsvel();
         }
         return zpp_inner.wrap_svel;
      }
      
      public function set space(param1:Space) : Space
      {
         var _loc2_:* = null as BodyList;
         zpp_inner.immutable_midstep("Body::space");
         if((zpp_inner.space == null ? null : zpp_inner.space.outer) != param1)
         {
            if((zpp_inner.space == null ? null : zpp_inner.space.outer) != null)
            {
               zpp_inner.component.woken = false;
            }
            if((zpp_inner.space == null ? null : zpp_inner.space.outer) != null)
            {
               (zpp_inner.space == null ? null : zpp_inner.space.outer).zpp_inner.wrap_bodies.remove(this);
            }
            if(param1 != null)
            {
               _loc2_ = param1.zpp_inner.wrap_bodies;
               if(_loc2_.zpp_inner.reverse_flag)
               {
                  _loc2_.push(this);
               }
               else
               {
                  _loc2_.unshift(this);
               }
            }
         }
         if(zpp_inner.space == null)
         {
            return null;
         }
         return zpp_inner.space.outer;
      }
      
      public function set rotation(param1:Number) : Number
      {
         var _loc2_:* = null as ZPP_Body;
         var _loc3_:* = null as ZNPNode_ZPP_Shape;
         var _loc4_:* = null as ZPP_Shape;
         zpp_inner.immutable_midstep("Body::rotation");
         if(zpp_inner.rot != param1)
         {
            zpp_inner.rot = param1;
            _loc2_ = zpp_inner;
            _loc2_.zip_axis = true;
            _loc3_ = _loc2_.shapes.head;
            while(_loc3_ != null)
            {
               _loc4_ = _loc3_.elt;
               if(_loc4_.type == ZPP_Flags.id_ShapeType_POLYGON)
               {
                  _loc4_.polygon.invalidate_gverts();
                  _loc4_.polygon.invalidate_gaxi();
               }
               _loc4_.invalidate_worldCOM();
               _loc3_ = _loc3_.next;
            }
            _loc2_.zip_worldCOM = true;
            zpp_inner.wake();
         }
         return zpp_inner.rot;
      }
      
      public function set position(param1:Vec2) : Vec2
      {
         var _loc5_:* = null as ZPP_Vec2;
         var _loc7_:* = null as Vec2;
         var _loc8_:* = null as ZPP_Vec2;
         if(zpp_inner.wrap_pos == null)
         {
            zpp_inner.setupPosition();
         }
         var _loc2_:Vec2 = zpp_inner.wrap_pos;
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
         if(zpp_inner.wrap_pos == null)
         {
            zpp_inner.setupPosition();
         }
         return zpp_inner.wrap_pos;
      }
      
      public function set massMode(param1:MassMode) : MassMode
      {
         zpp_inner.immutable_midstep("Body::massMode");
         §§push(param1);
         if(ZPP_Flags.MassMode_DEFAULT == null)
         {
            ZPP_Flags.§internal§ = true;
            ZPP_Flags.MassMode_DEFAULT = new MassMode();
            ZPP_Flags.§internal§ = false;
         }
         if(§§pop() == ZPP_Flags.MassMode_DEFAULT)
         {
            zpp_inner.massMode = ZPP_Flags.id_MassMode_DEFAULT;
         }
         else
         {
            zpp_inner.massMode = ZPP_Flags.id_MassMode_FIXED;
         }
         zpp_inner.invalidate_mass();
         if(ZPP_Flags.MassMode_DEFAULT == null)
         {
            ZPP_Flags.§internal§ = true;
            ZPP_Flags.MassMode_DEFAULT = new MassMode();
            ZPP_Flags.§internal§ = false;
         }
         §§push(ZPP_Flags.MassMode_DEFAULT);
         if(ZPP_Flags.MassMode_FIXED == null)
         {
            ZPP_Flags.§internal§ = true;
            ZPP_Flags.MassMode_FIXED = new MassMode();
            ZPP_Flags.§internal§ = false;
         }
         return null[zpp_inner.massMode];
      }
      
      public function set mass(param1:Number) : Number
      {
         zpp_inner.immutable_midstep("Body::mass");
         zpp_inner.massMode = ZPP_Flags.id_MassMode_FIXED;
         zpp_inner.cmass = param1;
         zpp_inner.invalidate_mass();
         zpp_inner.validate_mass();
         return zpp_inner.cmass;
      }
      
      public function set kinematicVel(param1:Vec2) : Vec2
      {
         var _loc5_:* = null as ZPP_Vec2;
         var _loc7_:* = null as Vec2;
         var _loc8_:* = null as ZPP_Vec2;
         if(zpp_inner.wrap_kinvel == null)
         {
            zpp_inner.setupkinvel();
         }
         var _loc2_:Vec2 = zpp_inner.wrap_kinvel;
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
         if(zpp_inner.wrap_kinvel == null)
         {
            zpp_inner.setupkinvel();
         }
         return zpp_inner.wrap_kinvel;
      }
      
      public function set kinAngVel(param1:Number) : Number
      {
         if(zpp_inner.kinangvel != param1)
         {
            zpp_inner.kinangvel = param1;
            zpp_inner.wake();
         }
         return zpp_inner.kinangvel;
      }
      
      public function set isBullet(param1:Boolean) : Boolean
      {
         zpp_inner.bulletEnabled = param1;
         return zpp_inner.bulletEnabled;
      }
      
      public function set inertiaMode(param1:InertiaMode) : InertiaMode
      {
         zpp_inner.immutable_midstep("Body::inertiaMode");
         §§push(param1);
         if(ZPP_Flags.InertiaMode_FIXED == null)
         {
            ZPP_Flags.§internal§ = true;
            ZPP_Flags.InertiaMode_FIXED = new InertiaMode();
            ZPP_Flags.§internal§ = false;
         }
         if(§§pop() == ZPP_Flags.InertiaMode_FIXED)
         {
            zpp_inner.inertiaMode = ZPP_Flags.id_InertiaMode_FIXED;
         }
         else
         {
            zpp_inner.inertiaMode = ZPP_Flags.id_InertiaMode_DEFAULT;
         }
         zpp_inner.invalidate_inertia();
         if(ZPP_Flags.InertiaMode_DEFAULT == null)
         {
            ZPP_Flags.§internal§ = true;
            ZPP_Flags.InertiaMode_DEFAULT = new InertiaMode();
            ZPP_Flags.§internal§ = false;
         }
         §§push(ZPP_Flags.InertiaMode_DEFAULT);
         if(ZPP_Flags.InertiaMode_FIXED == null)
         {
            ZPP_Flags.§internal§ = true;
            ZPP_Flags.InertiaMode_FIXED = new InertiaMode();
            ZPP_Flags.§internal§ = false;
         }
         return null[zpp_inner.inertiaMode];
      }
      
      public function set inertia(param1:Number) : Number
      {
         zpp_inner.immutable_midstep("Body::inertia");
         zpp_inner.inertiaMode = ZPP_Flags.id_InertiaMode_FIXED;
         zpp_inner.cinertia = param1;
         zpp_inner.invalidate_inertia();
         zpp_inner.validate_inertia();
         return zpp_inner.cinertia;
      }
      
      public function set gravMassScale(param1:Number) : Number
      {
         zpp_inner.immutable_midstep("Body::gravMassScale");
         zpp_inner.gravMassMode = ZPP_Flags.id_GravMassMode_SCALED;
         zpp_inner.gravMassScale = param1;
         zpp_inner.invalidate_gravMassScale();
         zpp_inner.validate_gravMassScale();
         return zpp_inner.gravMassScale;
      }
      
      public function set gravMassMode(param1:GravMassMode) : GravMassMode
      {
         zpp_inner.immutable_midstep("Body::gravMassMode");
         §§push(param1);
         if(ZPP_Flags.GravMassMode_SCALED == null)
         {
            ZPP_Flags.§internal§ = true;
            ZPP_Flags.GravMassMode_SCALED = new GravMassMode();
            ZPP_Flags.§internal§ = false;
         }
         if(§§pop() == ZPP_Flags.GravMassMode_SCALED)
         {
            zpp_inner.gravMassMode = ZPP_Flags.id_GravMassMode_SCALED;
         }
         else
         {
            §§push(param1);
            if(ZPP_Flags.GravMassMode_DEFAULT == null)
            {
               ZPP_Flags.§internal§ = true;
               ZPP_Flags.GravMassMode_DEFAULT = new GravMassMode();
               ZPP_Flags.§internal§ = false;
            }
            if(§§pop() == ZPP_Flags.GravMassMode_DEFAULT)
            {
               zpp_inner.gravMassMode = ZPP_Flags.id_GravMassMode_DEFAULT;
            }
            else
            {
               zpp_inner.gravMassMode = ZPP_Flags.id_GravMassMode_FIXED;
            }
         }
         zpp_inner.invalidate_gravMass();
         if(ZPP_Flags.GravMassMode_DEFAULT == null)
         {
            ZPP_Flags.§internal§ = true;
            ZPP_Flags.GravMassMode_DEFAULT = new GravMassMode();
            ZPP_Flags.§internal§ = false;
         }
         §§push(ZPP_Flags.GravMassMode_DEFAULT);
         if(ZPP_Flags.GravMassMode_FIXED == null)
         {
            ZPP_Flags.§internal§ = true;
            ZPP_Flags.GravMassMode_FIXED = new GravMassMode();
            ZPP_Flags.§internal§ = false;
         }
         §§push(ZPP_Flags.GravMassMode_FIXED);
         if(ZPP_Flags.GravMassMode_SCALED == null)
         {
            ZPP_Flags.§internal§ = true;
            ZPP_Flags.GravMassMode_SCALED = new GravMassMode();
            ZPP_Flags.§internal§ = false;
         }
         return null[zpp_inner.massMode];
      }
      
      public function set gravMass(param1:Number) : Number
      {
         zpp_inner.immutable_midstep("Body::gravMass");
         zpp_inner.gravMassMode = ZPP_Flags.id_GravMassMode_FIXED;
         zpp_inner.gravMass = param1;
         zpp_inner.invalidate_gravMass();
         zpp_inner.validate_gravMass();
         return zpp_inner.gravMass;
      }
      
      public function set force(param1:Vec2) : Vec2
      {
         var _loc5_:* = null as ZPP_Vec2;
         var _loc7_:* = null as Vec2;
         var _loc8_:* = null as ZPP_Vec2;
         if(zpp_inner.wrap_force == null)
         {
            zpp_inner.setupForce();
         }
         var _loc2_:Vec2 = zpp_inner.wrap_force;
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
         if(zpp_inner.wrap_force == null)
         {
            zpp_inner.setupForce();
         }
         return zpp_inner.wrap_force;
      }
      
      public function set disableCCD(param1:Boolean) : Boolean
      {
         zpp_inner.disableCCD = param1;
         return zpp_inner.disableCCD;
      }
      
      public function set compound(param1:Compound) : Compound
      {
         var _loc2_:* = null as BodyList;
         if((zpp_inner.compound == null ? null : zpp_inner.compound.outer) != param1)
         {
            if((zpp_inner.compound == null ? null : zpp_inner.compound.outer) != null)
            {
               (zpp_inner.compound == null ? null : zpp_inner.compound.outer).zpp_inner.wrap_bodies.remove(this);
            }
            if(param1 != null)
            {
               _loc2_ = param1.zpp_inner.wrap_bodies;
               if(_loc2_.zpp_inner.reverse_flag)
               {
                  _loc2_.push(this);
               }
               else
               {
                  _loc2_.unshift(this);
               }
            }
         }
         if(zpp_inner.compound == null)
         {
            return null;
         }
         return zpp_inner.compound.outer;
      }
      
      public function set angularVel(param1:Number) : Number
      {
         if(zpp_inner.angvel != param1)
         {
            zpp_inner.angvel = param1;
            zpp_inner.wake();
         }
         return zpp_inner.angvel;
      }
      
      public function set allowRotation(param1:Boolean) : Boolean
      {
         zpp_inner.immutable_midstep("Body::" + Std.string(param1));
         if(!zpp_inner.norotate != param1)
         {
            zpp_inner.norotate = !param1;
            zpp_inner.invalidate_inertia();
         }
         return !zpp_inner.norotate;
      }
      
      public function set allowMovement(param1:Boolean) : Boolean
      {
         zpp_inner.immutable_midstep("Body::" + Std.string(param1));
         if(!zpp_inner.nomove != param1)
         {
            zpp_inner.nomove = !param1;
            zpp_inner.invalidate_mass();
         }
         return !zpp_inner.nomove;
      }
      
      public function setVelocityFromTarget(param1:Vec2, param2:Number, param3:Number) : Body
      {
         var _loc5_:* = null as Vec2;
         var _loc9_:* = null as ZPP_Vec2;
         var _loc11_:* = null as Vec2;
         var _loc12_:* = null as ZPP_Vec2;
         var _loc4_:Number = 1 / param3;
         if(zpp_inner.wrap_vel == null)
         {
            zpp_inner.setupVelocity();
         }
         _loc5_ = zpp_inner.wrap_vel;
         §§push(param1);
         if(zpp_inner.wrap_pos == null)
         {
            zpp_inner.setupPosition();
         }
         var _loc6_:Vec2 = §§pop().sub(zpp_inner.wrap_pos,true).muleq(_loc4_);
         _loc9_ = _loc6_.zpp_inner;
         if(_loc9_._validate != null)
         {
            _loc9_._validate();
         }
         var _loc8_:Number = _loc6_.zpp_inner.x;
         _loc9_ = _loc6_.zpp_inner;
         if(_loc9_._validate != null)
         {
            _loc9_._validate();
         }
         var _loc10_:Number = _loc6_.zpp_inner.y;
         §§push(false);
         if((_loc9_ = _loc5_.zpp_inner)._validate != null)
         {
            _loc9_._validate();
         }
         if(_loc5_.zpp_inner.x == _loc8_)
         {
            §§pop();
            _loc9_ = _loc5_.zpp_inner;
            if(_loc9_._validate != null)
            {
               _loc9_._validate();
            }
            §§push(_loc5_.zpp_inner.y == _loc10_);
         }
         if(!§§pop())
         {
            _loc5_.zpp_inner.x = _loc8_;
            _loc5_.zpp_inner.y = _loc10_;
            _loc9_ = _loc5_.zpp_inner;
            if(_loc9_._invalidate != null)
            {
               _loc9_._invalidate(_loc9_);
            }
         }
         var _loc7_:Vec2 = _loc5_;
         if(_loc6_.zpp_inner.weak)
         {
            _loc9_ = _loc6_.zpp_inner;
            _loc6_.zpp_inner.outer = null;
            _loc6_.zpp_inner = null;
            _loc11_ = _loc6_;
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
         _loc8_ = (param2 - zpp_inner.rot) * _loc4_;
         if(zpp_inner.angvel != _loc8_)
         {
            zpp_inner.angvel = _loc8_;
            zpp_inner.wake();
         }
         zpp_inner.angvel;
         if(param1.zpp_inner.weak)
         {
            _loc9_ = param1.zpp_inner;
            param1.zpp_inner.outer = null;
            param1.zpp_inner = null;
            _loc5_ = param1;
            _loc5_.zpp_pool = ZPP_PubPool.poolVec2;
            ZPP_PubPool.poolVec2 = _loc5_;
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
         return this;
      }
      
      public function setShapeMaterials(param1:Material) : Body
      {
         var _loc3_:* = null as ZPP_Shape;
         var _loc4_:* = null as Shape;
         zpp_inner.immutable_midstep("Body::setShapeMaterials()");
         var _loc2_:ZNPNode_ZPP_Shape = zpp_inner.shapes.head;
         while(_loc2_ != null)
         {
            _loc3_ = _loc2_.elt;
            _loc4_ = _loc3_.outer;
            _loc4_.zpp_inner.immutable_midstep("Shape::material");
            _loc4_.zpp_inner.setMaterial(param1.zpp_inner);
            _loc4_.zpp_inner.material.wrapper();
            _loc2_ = _loc2_.next;
         }
         return this;
      }
      
      public function setShapeFluidProperties(param1:FluidProperties) : Body
      {
         var _loc3_:* = null as ZPP_Shape;
         var _loc4_:* = null as Shape;
         zpp_inner.immutable_midstep("Body::setShapeFluidProperties()");
         var _loc2_:ZNPNode_ZPP_Shape = zpp_inner.shapes.head;
         while(_loc2_ != null)
         {
            _loc3_ = _loc2_.elt;
            _loc4_ = _loc3_.outer;
            _loc4_.zpp_inner.setFluid(param1.zpp_inner);
            _loc4_.zpp_inner.immutable_midstep("Shape::fluidProperties");
            if(_loc4_.zpp_inner.fluidProperties == null)
            {
               _loc4_.zpp_inner.setFluid(new FluidProperties().zpp_inner);
            }
            _loc4_.zpp_inner.fluidProperties.wrapper();
            _loc2_ = _loc2_.next;
         }
         return this;
      }
      
      public function setShapeFilters(param1:InteractionFilter) : Body
      {
         var _loc3_:* = null as ZPP_Shape;
         var _loc4_:* = null as Shape;
         zpp_inner.immutable_midstep("Body::setShapeFilters()");
         var _loc2_:ZNPNode_ZPP_Shape = zpp_inner.shapes.head;
         while(_loc2_ != null)
         {
            _loc3_ = _loc2_.elt;
            _loc4_ = _loc3_.outer;
            _loc4_.zpp_inner.immutable_midstep("Shape::filter");
            _loc4_.zpp_inner.setFilter(param1.zpp_inner);
            _loc4_.zpp_inner.filter.wrapper();
            _loc2_ = _loc2_.next;
         }
         return this;
      }
      
      public function scaleShapes(param1:Number, param2:Number) : Body
      {
         var _loc4_:* = null as ZPP_Shape;
         zpp_inner.immutable_midstep("Body::scaleShapes()");
         var _loc3_:ZNPNode_ZPP_Shape = zpp_inner.shapes.head;
         while(_loc3_ != null)
         {
            _loc4_ = _loc3_.elt;
            _loc4_.outer.scale(param1,param2);
            _loc3_ = _loc3_.next;
         }
         return this;
      }
      
      public function rotateShapes(param1:Number) : Body
      {
         var _loc3_:* = null as ZPP_Shape;
         zpp_inner.immutable_midstep("Body::rotateShapes()");
         var _loc2_:ZNPNode_ZPP_Shape = zpp_inner.shapes.head;
         while(_loc2_ != null)
         {
            _loc3_ = _loc2_.elt;
            _loc3_.outer.rotate(param1);
            _loc2_ = _loc2_.next;
         }
         return this;
      }
      
      public function rotate(param1:Vec2, param2:Number) : Body
      {
         var _loc5_:* = null as Vec2;
         var _loc9_:* = null as ZPP_Vec2;
         var _loc11_:* = null as Vec2;
         var _loc12_:* = null as ZPP_Vec2;
         var _loc14_:* = null as ZPP_Body;
         var _loc15_:* = null as ZNPNode_ZPP_Shape;
         var _loc16_:* = null as ZPP_Shape;
         var _loc3_:Boolean = param1.zpp_inner.weak;
         param1.zpp_inner.weak = false;
         if(zpp_inner.wrap_pos == null)
         {
            zpp_inner.setupPosition();
         }
         var _loc4_:Vec2 = zpp_inner.wrap_pos.sub(param1);
         _loc4_.rotate(param2);
         _loc5_ = param1.add(_loc4_,true);
         if(zpp_inner.wrap_pos == null)
         {
            zpp_inner.setupPosition();
         }
         var _loc6_:Vec2 = zpp_inner.wrap_pos;
         _loc9_ = _loc5_.zpp_inner;
         if(_loc9_._validate != null)
         {
            _loc9_._validate();
         }
         var _loc8_:Number = _loc5_.zpp_inner.x;
         _loc9_ = _loc5_.zpp_inner;
         if(_loc9_._validate != null)
         {
            _loc9_._validate();
         }
         var _loc10_:Number = _loc5_.zpp_inner.y;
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
         if(_loc5_.zpp_inner.weak)
         {
            _loc9_ = _loc5_.zpp_inner;
            _loc5_.zpp_inner.outer = null;
            _loc5_.zpp_inner = null;
            _loc11_ = _loc5_;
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
         if(zpp_inner.wrap_pos == null)
         {
            zpp_inner.setupPosition();
         }
         zpp_inner.wrap_pos;
         _loc9_ = _loc4_.zpp_inner;
         _loc4_.zpp_inner.outer = null;
         _loc4_.zpp_inner = null;
         _loc5_ = _loc4_;
         _loc5_.zpp_pool = ZPP_PubPool.poolVec2;
         ZPP_PubPool.poolVec2 = _loc5_;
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
         var _loc13_:Body = this;
         _loc8_ = _loc13_.zpp_inner.rot + param2;
         _loc13_.zpp_inner.immutable_midstep("Body::rotation");
         if(_loc13_.zpp_inner.rot != _loc8_)
         {
            _loc13_.zpp_inner.rot = _loc8_;
            _loc14_ = _loc13_.zpp_inner;
            _loc14_.zip_axis = true;
            _loc15_ = _loc14_.shapes.head;
            while(_loc15_ != null)
            {
               _loc16_ = _loc15_.elt;
               if(_loc16_.type == ZPP_Flags.id_ShapeType_POLYGON)
               {
                  _loc16_.polygon.invalidate_gverts();
                  _loc16_.polygon.invalidate_gaxi();
               }
               _loc16_.invalidate_worldCOM();
               _loc15_ = _loc15_.next;
            }
            _loc14_.zip_worldCOM = true;
            _loc13_.zpp_inner.wake();
         }
         _loc13_.zpp_inner.rot;
         param1.zpp_inner.weak = _loc3_;
         if(param1.zpp_inner.weak)
         {
            _loc9_ = param1.zpp_inner;
            param1.zpp_inner.outer = null;
            param1.zpp_inner = null;
            _loc5_ = param1;
            _loc5_.zpp_pool = ZPP_PubPool.poolVec2;
            ZPP_PubPool.poolVec2 = _loc5_;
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
         return this;
      }
      
      public function rollingImpulse(param1:Body = undefined, param2:Boolean = false) : Number
      {
         var _loc6_:* = null as Arbiter;
         var _loc7_:int = 0;
         var _loc8_:* = null as ZPP_Arbiter;
         var _loc9_:* = null as Arbiter;
         var _loc3_:Number = 0;
         var _loc4_:ZNPList_ZPP_Arbiter = zpp_inner.arbiters;
         if(zpp_inner.wrap_arbiters == null)
         {
            zpp_inner.wrap_arbiters = ZPP_ArbiterList.get(zpp_inner.arbiters,true);
         }
         var _loc5_:ArbiterIterator = zpp_inner.wrap_arbiters.iterator();
         while(true)
         {
            _loc5_.zpp_inner.zpp_inner.valmod();
            _loc7_ = _loc5_.zpp_inner.zpp_gl();
            _loc5_.zpp_critical = true;
            if(!(_loc5_.zpp_i < _loc7_ ? true : (_loc5_.zpp_next = ArbiterIterator.zpp_pool,ArbiterIterator.zpp_pool = _loc5_,_loc5_.zpp_inner = null,false)))
            {
               break;
            }
            _loc5_.zpp_critical = false;
            var _temp_2:* = _loc5_.zpp_inner;
            _loc5_.zpp_i = int((_loc7_ = _loc5_.zpp_i) + 1);
            _loc6_ = _temp_2.at(_loc7_);
            _loc8_ = _loc6_.zpp_inner;
            if(_loc8_.type == ZPP_Arbiter.COL)
            {
               if(!(param1 != null && _loc8_.b2 != param1.zpp_inner && _loc8_.b1 != param1.zpp_inner))
               {
                  _loc3_ += ((_loc9_ = _loc8_.wrapper()).zpp_inner.type == ZPP_Arbiter.COL ? _loc9_.zpp_inner.colarb.outer_zn : null).rollingImpulse(this,param2);
               }
            }
         }
         return _loc3_;
      }
      
      public function normalImpulse(param1:Body = undefined, param2:Boolean = false) : Vec3
      {
         var _loc8_:* = null as Arbiter;
         var _loc9_:int = 0;
         var _loc10_:* = null as ZPP_Arbiter;
         var _loc11_:* = null as Vec3;
         var _loc12_:* = null as Arbiter;
         var _loc13_:int = 0;
         var _loc14_:* = null as ZPP_Vec3;
         var _loc3_:Number = 0;
         var _loc4_:Number = 0;
         var _loc5_:Number = 0;
         var _loc6_:ZNPList_ZPP_Arbiter = zpp_inner.arbiters;
         if(zpp_inner.wrap_arbiters == null)
         {
            zpp_inner.wrap_arbiters = ZPP_ArbiterList.get(zpp_inner.arbiters,true);
         }
         var _loc7_:ArbiterIterator = zpp_inner.wrap_arbiters.iterator();
         while(true)
         {
            _loc7_.zpp_inner.zpp_inner.valmod();
            _loc9_ = _loc7_.zpp_inner.zpp_gl();
            _loc7_.zpp_critical = true;
            if(!(_loc7_.zpp_i < _loc9_ ? true : (_loc7_.zpp_next = ArbiterIterator.zpp_pool,ArbiterIterator.zpp_pool = _loc7_,_loc7_.zpp_inner = null,false)))
            {
               break;
            }
            _loc7_.zpp_critical = false;
            var _temp_2:* = _loc7_.zpp_inner;
            _loc7_.zpp_i = int((_loc9_ = _loc7_.zpp_i) + 1);
            _loc8_ = _temp_2.at(_loc9_);
            _loc10_ = _loc8_.zpp_inner;
            if(_loc10_.type == ZPP_Arbiter.COL)
            {
               if(!(param1 != null && _loc10_.b2 != param1.zpp_inner && _loc10_.b1 != param1.zpp_inner))
               {
                  _loc12_ = _loc10_.wrapper();
                  _loc11_ = (_loc12_.zpp_inner.type == ZPP_Arbiter.COL ? _loc12_.zpp_inner.colarb.outer_zn : null).normalImpulse(this,param2);
                  _loc13_ = _loc9_ = 1;
                  §§push(_loc3_);
                  if((_loc14_ = _loc11_.zpp_inner)._validate != null)
                  {
                     _loc14_._validate();
                  }
                  _loc3_ = §§pop() + _loc11_.zpp_inner.x * _loc13_;
                  §§push(_loc4_);
                  if((_loc14_ = _loc11_.zpp_inner)._validate != null)
                  {
                     _loc14_._validate();
                  }
                  _loc4_ = §§pop() + _loc11_.zpp_inner.y * _loc13_;
                  §§push(_loc5_);
                  if((_loc14_ = _loc11_.zpp_inner)._validate != null)
                  {
                     _loc14_._validate();
                  }
                  _loc5_ = §§pop() + _loc11_.zpp_inner.z * _loc9_;
                  _loc11_.dispose();
               }
            }
         }
         return Vec3.get(_loc3_,_loc4_,_loc5_);
      }
      
      public function localVectorToWorld(param1:Vec2, param2:Boolean = false) : Vec2
      {
         var _loc6_:* = null as ZPP_Vec2;
         var _loc7_:* = null as Vec2;
         var _loc8_:* = null as ZPP_Vec2;
         var _loc9_:Boolean = false;
         var _loc3_:ZPP_Body = zpp_inner;
         if(_loc3_.zip_axis)
         {
            _loc3_.zip_axis = false;
            _loc3_.axisx = Math.sin(_loc3_.rot);
            _loc3_.axisy = Math.cos(_loc3_.rot);
            null;
         }
         var _loc4_:Number = 0;
         var _loc5_:Number = 0;
         §§push(zpp_inner.axisy);
         if((_loc6_ = param1.zpp_inner)._validate != null)
         {
            _loc6_._validate();
         }
         §§push(§§pop() * param1.zpp_inner.x);
         §§push(zpp_inner.axisx);
         if((_loc6_ = param1.zpp_inner)._validate != null)
         {
            _loc6_._validate();
         }
         _loc4_ = §§pop() - §§pop() * param1.zpp_inner.y;
         _loc6_ = param1.zpp_inner;
         if(_loc6_._validate != null)
         {
            _loc6_._validate();
         }
         §§push(param1.zpp_inner.x * zpp_inner.axisx);
         if((_loc6_ = param1.zpp_inner)._validate != null)
         {
            _loc6_._validate();
         }
         _loc5_ = §§pop() + param1.zpp_inner.y * zpp_inner.axisy;
         if(param1.zpp_inner.weak)
         {
            _loc6_ = param1.zpp_inner;
            param1.zpp_inner.outer = null;
            param1.zpp_inner = null;
            _loc7_ = param1;
            _loc7_.zpp_pool = ZPP_PubPool.poolVec2;
            ZPP_PubPool.poolVec2 = _loc7_;
            _loc8_ = _loc6_;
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
         if(ZPP_PubPool.poolVec2 == null)
         {
            _loc7_ = new Vec2();
         }
         else
         {
            _loc7_ = ZPP_PubPool.poolVec2;
            ZPP_PubPool.poolVec2 = _loc7_.zpp_pool;
            _loc7_.zpp_pool = null;
         }
         if(_loc7_.zpp_inner == null)
         {
            _loc9_ = false;
            if(ZPP_Vec2.zpp_pool == null)
            {
               _loc6_ = new ZPP_Vec2();
            }
            else
            {
               _loc6_ = ZPP_Vec2.zpp_pool;
               ZPP_Vec2.zpp_pool = _loc6_.next;
               _loc6_.next = null;
            }
            _loc6_.weak = false;
            _loc6_._immutable = _loc9_;
            _loc6_.x = _loc4_;
            _loc6_.y = _loc5_;
            _loc7_.zpp_inner = _loc6_;
            _loc7_.zpp_inner.outer = _loc7_;
         }
         else
         {
            §§push(false);
            if((_loc6_ = _loc7_.zpp_inner)._validate != null)
            {
               _loc6_._validate();
            }
            if(_loc7_.zpp_inner.x == _loc4_)
            {
               §§pop();
               _loc6_ = _loc7_.zpp_inner;
               if(_loc6_._validate != null)
               {
                  _loc6_._validate();
               }
               §§push(_loc7_.zpp_inner.y == _loc5_);
            }
            if(!§§pop())
            {
               _loc7_.zpp_inner.x = _loc4_;
               _loc7_.zpp_inner.y = _loc5_;
               _loc6_ = _loc7_.zpp_inner;
               if(_loc6_._invalidate != null)
               {
                  _loc6_._invalidate(_loc6_);
               }
            }
            _loc7_;
         }
         _loc7_.zpp_inner.weak = param2;
         return _loc7_;
      }
      
      public function localPointToWorld(param1:Vec2, param2:Boolean = false) : Vec2
      {
         var _loc6_:* = null as ZPP_Vec2;
         var _loc7_:* = null as Vec2;
         var _loc8_:* = null as ZPP_Vec2;
         var _loc11_:Boolean = false;
         var _loc3_:ZPP_Body = zpp_inner;
         if(_loc3_.zip_axis)
         {
            _loc3_.zip_axis = false;
            _loc3_.axisx = Math.sin(_loc3_.rot);
            _loc3_.axisy = Math.cos(_loc3_.rot);
            null;
         }
         var _loc4_:Number = 0;
         var _loc5_:Number = 0;
         §§push(zpp_inner.axisy);
         if((_loc6_ = param1.zpp_inner)._validate != null)
         {
            _loc6_._validate();
         }
         §§push(§§pop() * param1.zpp_inner.x);
         §§push(zpp_inner.axisx);
         if((_loc6_ = param1.zpp_inner)._validate != null)
         {
            _loc6_._validate();
         }
         _loc4_ = §§pop() - §§pop() * param1.zpp_inner.y;
         _loc6_ = param1.zpp_inner;
         if(_loc6_._validate != null)
         {
            _loc6_._validate();
         }
         §§push(param1.zpp_inner.x * zpp_inner.axisx);
         if((_loc6_ = param1.zpp_inner)._validate != null)
         {
            _loc6_._validate();
         }
         _loc5_ = §§pop() + param1.zpp_inner.y * zpp_inner.axisy;
         if(param1.zpp_inner.weak)
         {
            _loc6_ = param1.zpp_inner;
            param1.zpp_inner.outer = null;
            param1.zpp_inner = null;
            _loc7_ = param1;
            _loc7_.zpp_pool = ZPP_PubPool.poolVec2;
            ZPP_PubPool.poolVec2 = _loc7_;
            _loc8_ = _loc6_;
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
         var _loc9_:Number = _loc4_ + zpp_inner.posx;
         var _loc10_:Number = _loc5_ + zpp_inner.posy;
         if(ZPP_PubPool.poolVec2 == null)
         {
            _loc7_ = new Vec2();
         }
         else
         {
            _loc7_ = ZPP_PubPool.poolVec2;
            ZPP_PubPool.poolVec2 = _loc7_.zpp_pool;
            _loc7_.zpp_pool = null;
         }
         if(_loc7_.zpp_inner == null)
         {
            _loc11_ = false;
            if(ZPP_Vec2.zpp_pool == null)
            {
               _loc6_ = new ZPP_Vec2();
            }
            else
            {
               _loc6_ = ZPP_Vec2.zpp_pool;
               ZPP_Vec2.zpp_pool = _loc6_.next;
               _loc6_.next = null;
            }
            _loc6_.weak = false;
            _loc6_._immutable = _loc11_;
            _loc6_.x = _loc9_;
            _loc6_.y = _loc10_;
            _loc7_.zpp_inner = _loc6_;
            _loc7_.zpp_inner.outer = _loc7_;
         }
         else
         {
            §§push(false);
            if((_loc6_ = _loc7_.zpp_inner)._validate != null)
            {
               _loc6_._validate();
            }
            if(_loc7_.zpp_inner.x == _loc9_)
            {
               §§pop();
               _loc6_ = _loc7_.zpp_inner;
               if(_loc6_._validate != null)
               {
                  _loc6_._validate();
               }
               §§push(_loc7_.zpp_inner.y == _loc10_);
            }
            if(!§§pop())
            {
               _loc7_.zpp_inner.x = _loc9_;
               _loc7_.zpp_inner.y = _loc10_;
               _loc6_ = _loc7_.zpp_inner;
               if(_loc6_._invalidate != null)
               {
                  _loc6_._invalidate(_loc6_);
               }
            }
            _loc7_;
         }
         _loc7_.zpp_inner.weak = param2;
         return _loc7_;
      }
      
      public function isStatic() : Boolean
      {
         return zpp_inner.type == ZPP_Flags.id_BodyType_STATIC;
      }
      
      public function isKinematic() : Boolean
      {
         return zpp_inner.type == ZPP_Flags.id_BodyType_KINEMATIC;
      }
      
      public function isDynamic() : Boolean
      {
         return zpp_inner.type == ZPP_Flags.id_BodyType_DYNAMIC;
      }
      
      public function interactingBodies(param1:InteractionType = undefined, param2:int = -1, param3:BodyList = undefined) : BodyList
      {
         var _loc4_:int = 0;
         if(param1 == null)
         {
            _loc4_ = ZPP_Arbiter.COL | ZPP_Arbiter.SENSOR | ZPP_Arbiter.FLUID;
         }
         else
         {
            §§push(param1);
            if(ZPP_Flags.InteractionType_COLLISION == null)
            {
               ZPP_Flags.§internal§ = true;
               ZPP_Flags.InteractionType_COLLISION = new InteractionType();
               ZPP_Flags.§internal§ = false;
            }
            if(§§pop() == ZPP_Flags.InteractionType_COLLISION)
            {
               _loc4_ = ZPP_Arbiter.COL;
            }
            else
            {
               §§push(param1);
               if(ZPP_Flags.InteractionType_SENSOR == null)
               {
                  ZPP_Flags.§internal§ = true;
                  ZPP_Flags.InteractionType_SENSOR = new InteractionType();
                  ZPP_Flags.§internal§ = false;
               }
               if(§§pop() == ZPP_Flags.InteractionType_SENSOR)
               {
                  _loc4_ = ZPP_Arbiter.SENSOR;
               }
               else
               {
                  _loc4_ = ZPP_Arbiter.FLUID;
               }
            }
         }
         return zpp_inner.interactingBodies(_loc4_,param2,param3);
      }
      
      public function integrate(param1:Number) : Body
      {
         var _loc4_:Number = NaN;
         var _loc5_:Number = NaN;
         var _loc6_:Number = NaN;
         var _loc7_:Number = NaN;
         var _loc8_:Number = NaN;
         var _loc10_:* = null as ZPP_Shape;
         zpp_inner.immutable_midstep("Body::space");
         if(param1 == 0)
         {
            return this;
         }
         var _loc2_:ZPP_Body = zpp_inner;
         _loc2_.sweepTime = 0;
         _loc2_.sweep_angvel = _loc2_.angvel;
         var _loc3_:Number = param1 - _loc2_.sweepTime;
         if(_loc3_ != 0)
         {
            _loc2_.sweepTime = param1;
            _loc4_ = _loc3_;
            _loc2_.posx += _loc2_.velx * _loc4_;
            _loc2_.posy += _loc2_.vely * _loc4_;
            if(_loc2_.angvel != 0)
            {
               _loc4_ = _loc2_.sweep_angvel * _loc3_;
               _loc2_.rot += _loc4_;
               if(_loc4_ * _loc4_ > 0.0001)
               {
                  _loc2_.axisx = Math.sin(_loc2_.rot);
                  _loc2_.axisy = Math.cos(_loc2_.rot);
                  null;
               }
               else
               {
                  _loc5_ = _loc4_ * _loc4_;
                  _loc6_ = 1 - 0.5 * _loc5_;
                  _loc7_ = 1 - _loc5_ * _loc5_ / 8;
                  _loc8_ = (_loc6_ * _loc2_.axisx + _loc4_ * _loc2_.axisy) * _loc7_;
                  _loc2_.axisy = (_loc6_ * _loc2_.axisy - _loc4_ * _loc2_.axisx) * _loc7_;
                  _loc2_.axisx = _loc8_;
               }
            }
         }
         var _loc9_:ZNPNode_ZPP_Shape = _loc2_.shapes.head;
         while(_loc9_ != null)
         {
            _loc10_ = _loc9_.elt;
            if(_loc10_.type == ZPP_Flags.id_ShapeType_POLYGON)
            {
               _loc10_.polygon.invalidate_gverts();
               _loc10_.polygon.invalidate_gaxi();
            }
            _loc10_.invalidate_worldCOM();
            _loc9_ = _loc9_.next;
         }
         _loc2_.zip_worldCOM = true;
         _loc2_.zip_axis = true;
         _loc9_ = _loc2_.shapes.head;
         while(_loc9_ != null)
         {
            _loc10_ = _loc9_.elt;
            if(_loc10_.type == ZPP_Flags.id_ShapeType_POLYGON)
            {
               _loc10_.polygon.invalidate_gverts();
               _loc10_.polygon.invalidate_gaxi();
            }
            _loc10_.invalidate_worldCOM();
            _loc9_ = _loc9_.next;
         }
         _loc2_.zip_worldCOM = true;
         _loc2_.sweepTime = 0;
         return this;
      }
      
      public function get worldCOM() : Vec2
      {
         var _loc1_:Number = NaN;
         var _loc2_:Number = NaN;
         var _loc3_:Boolean = false;
         var _loc4_:* = null as Vec2;
         var _loc5_:Boolean = false;
         var _loc6_:* = null as ZPP_Vec2;
         if(zpp_inner.wrap_worldCOM == null)
         {
            _loc1_ = zpp_inner.worldCOMx;
            _loc2_ = zpp_inner.worldCOMy;
            _loc3_ = false;
            if(ZPP_PubPool.poolVec2 == null)
            {
               _loc4_ = new Vec2();
            }
            else
            {
               _loc4_ = ZPP_PubPool.poolVec2;
               ZPP_PubPool.poolVec2 = _loc4_.zpp_pool;
               _loc4_.zpp_pool = null;
            }
            if(_loc4_.zpp_inner == null)
            {
               _loc5_ = false;
               if(ZPP_Vec2.zpp_pool == null)
               {
                  _loc6_ = new ZPP_Vec2();
               }
               else
               {
                  _loc6_ = ZPP_Vec2.zpp_pool;
                  ZPP_Vec2.zpp_pool = _loc6_.next;
                  _loc6_.next = null;
               }
               _loc6_.weak = false;
               _loc6_._immutable = _loc5_;
               _loc6_.x = _loc1_;
               _loc6_.y = _loc2_;
               _loc4_.zpp_inner = _loc6_;
               _loc4_.zpp_inner.outer = _loc4_;
            }
            else
            {
               §§push(false);
               if((_loc6_ = _loc4_.zpp_inner)._validate != null)
               {
                  _loc6_._validate();
               }
               if(_loc4_.zpp_inner.x == _loc1_)
               {
                  §§pop();
                  _loc6_ = _loc4_.zpp_inner;
                  if(_loc6_._validate != null)
                  {
                     _loc6_._validate();
                  }
                  §§push(_loc4_.zpp_inner.y == _loc2_);
               }
               if(!§§pop())
               {
                  _loc4_.zpp_inner.x = _loc1_;
                  _loc4_.zpp_inner.y = _loc2_;
                  _loc6_ = _loc4_.zpp_inner;
                  if(_loc6_._invalidate != null)
                  {
                     _loc6_._invalidate(_loc6_);
                  }
               }
               _loc4_;
            }
            _loc4_.zpp_inner.weak = _loc3_;
            zpp_inner.wrap_worldCOM = _loc4_;
            zpp_inner.wrap_worldCOM.zpp_inner._inuse = true;
            zpp_inner.wrap_worldCOM.zpp_inner._immutable = true;
            zpp_inner.wrap_worldCOM.zpp_inner._validate = zpp_inner.getworldCOM;
         }
         return zpp_inner.wrap_worldCOM;
      }
      
      public function get velocity() : Vec2
      {
         if(zpp_inner.wrap_vel == null)
         {
            zpp_inner.setupVelocity();
         }
         return zpp_inner.wrap_vel;
      }
      
      public function get type() : BodyType
      {
         return ZPP_Body.types[zpp_inner.type];
      }
      
      public function get torque() : Number
      {
         return zpp_inner.torque;
      }
      
      public function get surfaceVel() : Vec2
      {
         if(zpp_inner.wrap_svel == null)
         {
            zpp_inner.setupsvel();
         }
         return zpp_inner.wrap_svel;
      }
      
      public function get space() : Space
      {
         if(zpp_inner.space == null)
         {
            return null;
         }
         return zpp_inner.space.outer;
      }
      
      public function get shapes() : ShapeList
      {
         return zpp_inner.wrap_shapes;
      }
      
      public function get rotation() : Number
      {
         return zpp_inner.rot;
      }
      
      public function get position() : Vec2
      {
         if(zpp_inner.wrap_pos == null)
         {
            zpp_inner.setupPosition();
         }
         return zpp_inner.wrap_pos;
      }
      
      public function get massMode() : MassMode
      {
         if(ZPP_Flags.MassMode_DEFAULT == null)
         {
            ZPP_Flags.§internal§ = true;
            ZPP_Flags.MassMode_DEFAULT = new MassMode();
            ZPP_Flags.§internal§ = false;
         }
         ZPP_Flags.MassMode_DEFAULT; //unpopped
         if(ZPP_Flags.MassMode_FIXED == null)
         {
            ZPP_Flags.§internal§ = true;
            ZPP_Flags.MassMode_FIXED = new MassMode();
            ZPP_Flags.§internal§ = false;
         }
         return null[zpp_inner.massMode];
      }
      
      public function get mass() : Number
      {
         zpp_inner.validate_mass();
         return zpp_inner.cmass;
      }
      
      public function get localCOM() : Vec2
      {
         var _loc1_:Number = NaN;
         var _loc2_:Number = NaN;
         var _loc3_:Boolean = false;
         var _loc4_:* = null as Vec2;
         var _loc5_:Boolean = false;
         var _loc6_:* = null as ZPP_Vec2;
         if(zpp_inner.wrap_localCOM == null)
         {
            _loc1_ = zpp_inner.localCOMx;
            _loc2_ = zpp_inner.localCOMy;
            _loc3_ = false;
            if(ZPP_PubPool.poolVec2 == null)
            {
               _loc4_ = new Vec2();
            }
            else
            {
               _loc4_ = ZPP_PubPool.poolVec2;
               ZPP_PubPool.poolVec2 = _loc4_.zpp_pool;
               _loc4_.zpp_pool = null;
            }
            if(_loc4_.zpp_inner == null)
            {
               _loc5_ = false;
               if(ZPP_Vec2.zpp_pool == null)
               {
                  _loc6_ = new ZPP_Vec2();
               }
               else
               {
                  _loc6_ = ZPP_Vec2.zpp_pool;
                  ZPP_Vec2.zpp_pool = _loc6_.next;
                  _loc6_.next = null;
               }
               _loc6_.weak = false;
               _loc6_._immutable = _loc5_;
               _loc6_.x = _loc1_;
               _loc6_.y = _loc2_;
               _loc4_.zpp_inner = _loc6_;
               _loc4_.zpp_inner.outer = _loc4_;
            }
            else
            {
               §§push(false);
               if((_loc6_ = _loc4_.zpp_inner)._validate != null)
               {
                  _loc6_._validate();
               }
               if(_loc4_.zpp_inner.x == _loc1_)
               {
                  §§pop();
                  _loc6_ = _loc4_.zpp_inner;
                  if(_loc6_._validate != null)
                  {
                     _loc6_._validate();
                  }
                  §§push(_loc4_.zpp_inner.y == _loc2_);
               }
               if(!§§pop())
               {
                  _loc4_.zpp_inner.x = _loc1_;
                  _loc4_.zpp_inner.y = _loc2_;
                  _loc6_ = _loc4_.zpp_inner;
                  if(_loc6_._invalidate != null)
                  {
                     _loc6_._invalidate(_loc6_);
                  }
               }
               _loc4_;
            }
            _loc4_.zpp_inner.weak = _loc3_;
            zpp_inner.wrap_localCOM = _loc4_;
            zpp_inner.wrap_localCOM.zpp_inner._inuse = true;
            zpp_inner.wrap_localCOM.zpp_inner._immutable = true;
            zpp_inner.wrap_localCOM.zpp_inner._validate = zpp_inner.getlocalCOM;
         }
         return zpp_inner.wrap_localCOM;
      }
      
      public function get kinematicVel() : Vec2
      {
         if(zpp_inner.wrap_kinvel == null)
         {
            zpp_inner.setupkinvel();
         }
         return zpp_inner.wrap_kinvel;
      }
      
      public function get kinAngVel() : Number
      {
         return zpp_inner.kinangvel;
      }
      
      public function get isSleeping() : Boolean
      {
         return zpp_inner.component.sleeping;
      }
      
      public function get isBullet() : Boolean
      {
         return zpp_inner.bulletEnabled;
      }
      
      public function get inertiaMode() : InertiaMode
      {
         if(ZPP_Flags.InertiaMode_DEFAULT == null)
         {
            ZPP_Flags.§internal§ = true;
            ZPP_Flags.InertiaMode_DEFAULT = new InertiaMode();
            ZPP_Flags.§internal§ = false;
         }
         ZPP_Flags.InertiaMode_DEFAULT; //unpopped
         if(ZPP_Flags.InertiaMode_FIXED == null)
         {
            ZPP_Flags.§internal§ = true;
            ZPP_Flags.InertiaMode_FIXED = new InertiaMode();
            ZPP_Flags.§internal§ = false;
         }
         return null[zpp_inner.inertiaMode];
      }
      
      public function get inertia() : Number
      {
         zpp_inner.validate_inertia();
         return zpp_inner.cinertia;
      }
      
      public function get gravMassScale() : Number
      {
         zpp_inner.validate_gravMassScale();
         return zpp_inner.gravMassScale;
      }
      
      public function get gravMassMode() : GravMassMode
      {
         if(ZPP_Flags.GravMassMode_DEFAULT == null)
         {
            ZPP_Flags.§internal§ = true;
            ZPP_Flags.GravMassMode_DEFAULT = new GravMassMode();
            ZPP_Flags.§internal§ = false;
         }
         ZPP_Flags.GravMassMode_DEFAULT; //unpopped
         if(ZPP_Flags.GravMassMode_FIXED == null)
         {
            ZPP_Flags.§internal§ = true;
            ZPP_Flags.GravMassMode_FIXED = new GravMassMode();
            ZPP_Flags.§internal§ = false;
         }
         ZPP_Flags.GravMassMode_FIXED; //unpopped
         if(ZPP_Flags.GravMassMode_SCALED == null)
         {
            ZPP_Flags.§internal§ = true;
            ZPP_Flags.GravMassMode_SCALED = new GravMassMode();
            ZPP_Flags.§internal§ = false;
         }
         return null[zpp_inner.massMode];
      }
      
      public function get gravMass() : Number
      {
         zpp_inner.validate_gravMass();
         return zpp_inner.gravMass;
      }
      
      public function get force() : Vec2
      {
         if(zpp_inner.wrap_force == null)
         {
            zpp_inner.setupForce();
         }
         return zpp_inner.wrap_force;
      }
      
      public function get disableCCD() : Boolean
      {
         return zpp_inner.disableCCD;
      }
      
      public function get constraints() : ConstraintList
      {
         if(zpp_inner.wrap_constraints == null)
         {
            zpp_inner.wrap_constraints = ZPP_ConstraintList.get(zpp_inner.constraints,true);
         }
         return zpp_inner.wrap_constraints;
      }
      
      public function get constraintVelocity() : Vec3
      {
         if(zpp_inner.wrapcvel == null)
         {
            zpp_inner.setup_cvel();
         }
         return zpp_inner.wrapcvel;
      }
      
      public function get constraintMass() : Number
      {
         if(!zpp_inner.world)
         {
            zpp_inner.validate_mass();
         }
         return zpp_inner.smass;
      }
      
      public function get constraintInertia() : Number
      {
         if(!zpp_inner.world)
         {
            zpp_inner.validate_inertia();
         }
         return zpp_inner.sinertia;
      }
      
      public function get compound() : Compound
      {
         if(zpp_inner.compound == null)
         {
            return null;
         }
         return zpp_inner.compound.outer;
      }
      
      public function get bounds() : AABB
      {
         return zpp_inner.aabb.wrapper();
      }
      
      public function get arbiters() : ArbiterList
      {
         if(zpp_inner.wrap_arbiters == null)
         {
            zpp_inner.wrap_arbiters = ZPP_ArbiterList.get(zpp_inner.arbiters,true);
         }
         return zpp_inner.wrap_arbiters;
      }
      
      public function get angularVel() : Number
      {
         return zpp_inner.angvel;
      }
      
      public function get allowRotation() : Boolean
      {
         return !zpp_inner.norotate;
      }
      
      public function get allowMovement() : Boolean
      {
         return !zpp_inner.nomove;
      }
      
      public function dragImpulse(param1:Body = undefined) : Vec3
      {
         var _loc7_:* = null as Arbiter;
         var _loc8_:int = 0;
         var _loc9_:* = null as ZPP_Arbiter;
         var _loc10_:* = null as Vec3;
         var _loc11_:* = null as Arbiter;
         var _loc12_:int = 0;
         var _loc13_:* = null as ZPP_Vec3;
         var _loc2_:Number = 0;
         var _loc3_:Number = 0;
         var _loc4_:Number = 0;
         var _loc5_:ZNPList_ZPP_Arbiter = zpp_inner.arbiters;
         if(zpp_inner.wrap_arbiters == null)
         {
            zpp_inner.wrap_arbiters = ZPP_ArbiterList.get(zpp_inner.arbiters,true);
         }
         var _loc6_:ArbiterIterator = zpp_inner.wrap_arbiters.iterator();
         while(true)
         {
            _loc6_.zpp_inner.zpp_inner.valmod();
            _loc8_ = _loc6_.zpp_inner.zpp_gl();
            _loc6_.zpp_critical = true;
            if(!(_loc6_.zpp_i < _loc8_ ? true : (_loc6_.zpp_next = ArbiterIterator.zpp_pool,ArbiterIterator.zpp_pool = _loc6_,_loc6_.zpp_inner = null,false)))
            {
               break;
            }
            _loc6_.zpp_critical = false;
            var _temp_2:* = _loc6_.zpp_inner;
            _loc6_.zpp_i = int((_loc8_ = _loc6_.zpp_i) + 1);
            _loc7_ = _temp_2.at(_loc8_);
            _loc9_ = _loc7_.zpp_inner;
            if(_loc9_.type == ZPP_Arbiter.FLUID)
            {
               if(!(param1 != null && _loc9_.b2 != param1.zpp_inner && _loc9_.b1 != param1.zpp_inner))
               {
                  _loc11_ = _loc9_.wrapper();
                  _loc10_ = (_loc11_.zpp_inner.type == ZPP_Arbiter.FLUID ? _loc11_.zpp_inner.fluidarb.outer_zn : null).dragImpulse(this);
                  _loc12_ = _loc8_ = 1;
                  §§push(_loc2_);
                  if((_loc13_ = _loc10_.zpp_inner)._validate != null)
                  {
                     _loc13_._validate();
                  }
                  _loc2_ = §§pop() + _loc10_.zpp_inner.x * _loc12_;
                  §§push(_loc3_);
                  if((_loc13_ = _loc10_.zpp_inner)._validate != null)
                  {
                     _loc13_._validate();
                  }
                  _loc3_ = §§pop() + _loc10_.zpp_inner.y * _loc12_;
                  §§push(_loc4_);
                  if((_loc13_ = _loc10_.zpp_inner)._validate != null)
                  {
                     _loc13_._validate();
                  }
                  _loc4_ = §§pop() + _loc10_.zpp_inner.z * _loc8_;
                  _loc10_.dispose();
               }
            }
         }
         return Vec3.get(_loc2_,_loc3_,_loc4_);
      }
      
      public function crushFactor() : Number
      {
         var _loc6_:* = null as Vec2;
         var _loc7_:Boolean = false;
         var _loc8_:* = null as ZPP_Vec2;
         var _loc10_:* = null as Arbiter;
         var _loc11_:int = 0;
         var _loc12_:* = null as Vec3;
         var _loc13_:* = null as Vec2;
         var _loc14_:* = null as ZPP_Vec2;
         var _loc16_:* = null as ConstraintList;
         var _loc17_:* = null as Constraint;
         var _loc1_:Number = 0;
         var _loc3_:Number = 0;
         var _loc4_:Number = 0;
         var _loc5_:Boolean = false;
         if(ZPP_PubPool.poolVec2 == null)
         {
            _loc6_ = new Vec2();
         }
         else
         {
            _loc6_ = ZPP_PubPool.poolVec2;
            ZPP_PubPool.poolVec2 = _loc6_.zpp_pool;
            _loc6_.zpp_pool = null;
         }
         if(_loc6_.zpp_inner == null)
         {
            _loc7_ = false;
            if(ZPP_Vec2.zpp_pool == null)
            {
               _loc8_ = new ZPP_Vec2();
            }
            else
            {
               _loc8_ = ZPP_Vec2.zpp_pool;
               ZPP_Vec2.zpp_pool = _loc8_.next;
               _loc8_.next = null;
            }
            _loc8_.weak = false;
            _loc8_._immutable = _loc7_;
            _loc8_.x = _loc3_;
            _loc8_.y = _loc4_;
            _loc6_.zpp_inner = _loc8_;
            _loc6_.zpp_inner.outer = _loc6_;
         }
         else
         {
            §§push(false);
            if((_loc8_ = _loc6_.zpp_inner)._validate != null)
            {
               _loc8_._validate();
            }
            if(_loc6_.zpp_inner.x == _loc3_)
            {
               §§pop();
               _loc8_ = _loc6_.zpp_inner;
               if(_loc8_._validate != null)
               {
                  _loc8_._validate();
               }
               §§push(_loc6_.zpp_inner.y == _loc4_);
            }
            if(!§§pop())
            {
               _loc6_.zpp_inner.x = _loc3_;
               _loc6_.zpp_inner.y = _loc4_;
               _loc8_ = _loc6_.zpp_inner;
               if(_loc8_._invalidate != null)
               {
                  _loc8_._invalidate(_loc8_);
               }
            }
            _loc6_;
         }
         _loc6_.zpp_inner.weak = _loc5_;
         var _loc2_:Vec2 = _loc6_;
         if(zpp_inner.wrap_arbiters == null)
         {
            zpp_inner.wrap_arbiters = ZPP_ArbiterList.get(zpp_inner.arbiters,true);
         }
         var _loc9_:ArbiterIterator = zpp_inner.wrap_arbiters.iterator();
         while(true)
         {
            _loc9_.zpp_inner.zpp_inner.valmod();
            _loc11_ = _loc9_.zpp_inner.zpp_gl();
            _loc9_.zpp_critical = true;
            if(!(_loc9_.zpp_i < _loc11_ ? true : (_loc9_.zpp_next = ArbiterIterator.zpp_pool,ArbiterIterator.zpp_pool = _loc9_,_loc9_.zpp_inner = null,false)))
            {
               break;
            }
            _loc9_.zpp_critical = false;
            var _temp_5:* = _loc9_.zpp_inner;
            _loc9_.zpp_i = int((_loc11_ = _loc9_.zpp_i) + 1);
            _loc10_ = _temp_5.at(_loc11_);
            _loc12_ = _loc10_.totalImpulse(this);
            _loc6_ = _loc12_.xy();
            _loc2_.addeq(_loc6_);
            §§push(_loc1_);
            §§push(Math);
            if((_loc8_ = _loc6_.zpp_inner)._validate != null)
            {
               _loc8_._validate();
            }
            §§push(_loc6_.zpp_inner.x);
            if((_loc8_ = _loc6_.zpp_inner)._validate != null)
            {
               _loc8_._validate();
            }
            §§push(§§pop() * _loc6_.zpp_inner.x);
            if((_loc8_ = _loc6_.zpp_inner)._validate != null)
            {
               _loc8_._validate();
            }
            §§push(_loc6_.zpp_inner.y);
            if((_loc8_ = _loc6_.zpp_inner)._validate != null)
            {
               _loc8_._validate();
            }
            _loc1_ = §§pop() + Number(§§pop().sqrt(§§pop() + §§pop() * _loc6_.zpp_inner.y));
            _loc8_ = _loc6_.zpp_inner;
            _loc6_.zpp_inner.outer = null;
            _loc6_.zpp_inner = null;
            _loc13_ = _loc6_;
            _loc13_.zpp_pool = ZPP_PubPool.poolVec2;
            ZPP_PubPool.poolVec2 = _loc13_;
            _loc14_ = _loc8_;
            if(_loc14_.outer != null)
            {
               _loc14_.outer.zpp_inner = null;
               _loc14_.outer = null;
            }
            _loc14_._isimmutable = null;
            _loc14_._validate = null;
            _loc14_._invalidate = null;
            _loc14_.next = ZPP_Vec2.zpp_pool;
            ZPP_Vec2.zpp_pool = _loc14_;
            _loc12_.dispose();
         }
         if(zpp_inner.wrap_constraints == null)
         {
            zpp_inner.wrap_constraints = ZPP_ConstraintList.get(zpp_inner.constraints,true);
         }
         _loc16_ = zpp_inner.wrap_constraints;
         _loc16_.zpp_inner.valmod();
         var _loc15_:ConstraintIterator = ConstraintIterator.get(_loc16_);
         while(true)
         {
            _loc15_.zpp_inner.zpp_inner.valmod();
            _loc16_ = _loc15_.zpp_inner;
            _loc16_.zpp_inner.valmod();
            if(_loc16_.zpp_inner.zip_length)
            {
               _loc16_.zpp_inner.zip_length = false;
               _loc16_.zpp_inner.user_length = _loc16_.zpp_inner.inner.length;
            }
            _loc11_ = _loc16_.zpp_inner.user_length;
            _loc15_.zpp_critical = true;
            if(!(_loc15_.zpp_i < _loc11_ ? true : (_loc15_.zpp_next = ConstraintIterator.zpp_pool,ConstraintIterator.zpp_pool = _loc15_,_loc15_.zpp_inner = null,false)))
            {
               break;
            }
            _loc15_.zpp_critical = false;
            var _temp_17:* = _loc15_.zpp_inner;
            _loc15_.zpp_i = int((_loc11_ = _loc15_.zpp_i) + 1);
            _loc17_ = _temp_17.at(_loc11_);
            _loc12_ = _loc17_.bodyImpulse(this);
            _loc6_ = _loc12_.xy();
            _loc2_.addeq(_loc6_);
            §§push(_loc1_);
            §§push(Math);
            if((_loc8_ = _loc6_.zpp_inner)._validate != null)
            {
               _loc8_._validate();
            }
            §§push(_loc6_.zpp_inner.x);
            if((_loc8_ = _loc6_.zpp_inner)._validate != null)
            {
               _loc8_._validate();
            }
            §§push(§§pop() * _loc6_.zpp_inner.x);
            if((_loc8_ = _loc6_.zpp_inner)._validate != null)
            {
               _loc8_._validate();
            }
            §§push(_loc6_.zpp_inner.y);
            if((_loc8_ = _loc6_.zpp_inner)._validate != null)
            {
               _loc8_._validate();
            }
            _loc1_ = §§pop() + Number(§§pop().sqrt(§§pop() + §§pop() * _loc6_.zpp_inner.y));
            _loc8_ = _loc6_.zpp_inner;
            _loc6_.zpp_inner.outer = null;
            _loc6_.zpp_inner = null;
            _loc13_ = _loc6_;
            _loc13_.zpp_pool = ZPP_PubPool.poolVec2;
            ZPP_PubPool.poolVec2 = _loc13_;
            _loc14_ = _loc8_;
            if(_loc14_.outer != null)
            {
               _loc14_.outer.zpp_inner = null;
               _loc14_.outer = null;
            }
            _loc14_._isimmutable = null;
            _loc14_._validate = null;
            _loc14_._invalidate = null;
            _loc14_.next = ZPP_Vec2.zpp_pool;
            ZPP_Vec2.zpp_pool = _loc14_;
            _loc12_.dispose();
         }
         §§push(_loc1_);
         §§push(Math);
         if((_loc8_ = _loc2_.zpp_inner)._validate != null)
         {
            _loc8_._validate();
         }
         §§push(_loc2_.zpp_inner.x);
         if((_loc8_ = _loc2_.zpp_inner)._validate != null)
         {
            _loc8_._validate();
         }
         §§push(§§pop() * _loc2_.zpp_inner.x);
         if((_loc8_ = _loc2_.zpp_inner)._validate != null)
         {
            _loc8_._validate();
         }
         §§push(_loc2_.zpp_inner.y);
         if((_loc8_ = _loc2_.zpp_inner)._validate != null)
         {
            _loc8_._validate();
         }
         var _temp_30:* = §§pop() - Number(§§pop().sqrt(§§pop() + §§pop() * _loc2_.zpp_inner.y));
         zpp_inner.validate_mass();
         _loc3_ = _temp_30 / (zpp_inner.cmass * (zpp_inner.space == null ? null : zpp_inner.space.outer).zpp_inner.pre_dt);
         _loc8_ = _loc2_.zpp_inner;
         _loc2_.zpp_inner.outer = null;
         _loc2_.zpp_inner = null;
         _loc6_ = _loc2_;
         _loc6_.zpp_pool = ZPP_PubPool.poolVec2;
         ZPP_PubPool.poolVec2 = _loc6_;
         _loc14_ = _loc8_;
         if(_loc14_.outer != null)
         {
            _loc14_.outer.zpp_inner = null;
            _loc14_.outer = null;
         }
         _loc14_._isimmutable = null;
         _loc14_._validate = null;
         _loc14_._invalidate = null;
         _loc14_.next = ZPP_Vec2.zpp_pool;
         ZPP_Vec2.zpp_pool = _loc14_;
         return _loc3_;
      }
      
      public function copy() : Body
      {
         return zpp_inner.copy();
      }
      
      public function contains(param1:Vec2) : Boolean
      {
         var _loc5_:* = null as ZPP_Shape;
         var _loc6_:* = null as ZPP_Vec2;
         var _loc7_:* = null as Vec2;
         var _loc8_:* = null as ZPP_Vec2;
         var _loc2_:Boolean = param1.zpp_inner.weak;
         param1.zpp_inner.weak = false;
         var _loc3_:Boolean = false;
         var _loc4_:ZNPNode_ZPP_Shape = zpp_inner.shapes.head;
         while(_loc4_ != null)
         {
            _loc5_ = _loc4_.elt;
            if(_loc5_.outer.contains(param1))
            {
               _loc3_ = true;
               break;
            }
            _loc4_ = _loc4_.next;
         }
         param1.zpp_inner.weak = _loc2_;
         if(param1.zpp_inner.weak)
         {
            _loc6_ = param1.zpp_inner;
            param1.zpp_inner.outer = null;
            param1.zpp_inner = null;
            _loc7_ = param1;
            _loc7_.zpp_pool = ZPP_PubPool.poolVec2;
            ZPP_PubPool.poolVec2 = _loc7_;
            _loc8_ = _loc6_;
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
         return _loc3_;
      }
      
      public function constraintsImpulse() : Vec3
      {
         var _loc5_:* = null as ZPP_Constraint;
         var _loc6_:* = null as Vec3;
         var _loc7_:int = 0;
         var _loc8_:int = 0;
         var _loc9_:* = null as ZPP_Vec3;
         var _loc1_:Number = 0;
         var _loc2_:Number = 0;
         var _loc3_:Number = 0;
         var _loc4_:ZNPNode_ZPP_Constraint = zpp_inner.constraints.head;
         while(_loc4_ != null)
         {
            _loc5_ = _loc4_.elt;
            _loc6_ = _loc5_.outer.bodyImpulse(this);
            _loc8_ = _loc7_ = 1;
            §§push(_loc1_);
            if((_loc9_ = _loc6_.zpp_inner)._validate != null)
            {
               _loc9_._validate();
            }
            _loc1_ = §§pop() + _loc6_.zpp_inner.x * _loc8_;
            §§push(_loc2_);
            if((_loc9_ = _loc6_.zpp_inner)._validate != null)
            {
               _loc9_._validate();
            }
            _loc2_ = §§pop() + _loc6_.zpp_inner.y * _loc8_;
            §§push(_loc3_);
            if((_loc9_ = _loc6_.zpp_inner)._validate != null)
            {
               _loc9_._validate();
            }
            _loc3_ = §§pop() + _loc6_.zpp_inner.z * _loc7_;
            _loc6_.dispose();
            _loc4_ = _loc4_.next;
         }
         return Vec3.get(_loc1_,_loc2_,_loc3_);
      }
      
      public function connectedBodies(param1:int = -1, param2:BodyList = undefined) : BodyList
      {
         return zpp_inner.connectedBodies(param1,param2);
      }
      
      public function buoyancyImpulse(param1:Body = undefined) : Vec3
      {
         var _loc7_:* = null as Arbiter;
         var _loc8_:int = 0;
         var _loc9_:* = null as ZPP_Arbiter;
         var _loc10_:* = null as Vec3;
         var _loc11_:* = null as Arbiter;
         var _loc12_:int = 0;
         var _loc13_:* = null as ZPP_Vec3;
         var _loc2_:Number = 0;
         var _loc3_:Number = 0;
         var _loc4_:Number = 0;
         var _loc5_:ZNPList_ZPP_Arbiter = zpp_inner.arbiters;
         if(zpp_inner.wrap_arbiters == null)
         {
            zpp_inner.wrap_arbiters = ZPP_ArbiterList.get(zpp_inner.arbiters,true);
         }
         var _loc6_:ArbiterIterator = zpp_inner.wrap_arbiters.iterator();
         while(true)
         {
            _loc6_.zpp_inner.zpp_inner.valmod();
            _loc8_ = _loc6_.zpp_inner.zpp_gl();
            _loc6_.zpp_critical = true;
            if(!(_loc6_.zpp_i < _loc8_ ? true : (_loc6_.zpp_next = ArbiterIterator.zpp_pool,ArbiterIterator.zpp_pool = _loc6_,_loc6_.zpp_inner = null,false)))
            {
               break;
            }
            _loc6_.zpp_critical = false;
            var _temp_2:* = _loc6_.zpp_inner;
            _loc6_.zpp_i = int((_loc8_ = _loc6_.zpp_i) + 1);
            _loc7_ = _temp_2.at(_loc8_);
            _loc9_ = _loc7_.zpp_inner;
            if(_loc9_.type == ZPP_Arbiter.FLUID)
            {
               if(!(param1 != null && _loc9_.b2 != param1.zpp_inner && _loc9_.b1 != param1.zpp_inner))
               {
                  _loc11_ = _loc9_.wrapper();
                  _loc10_ = (_loc11_.zpp_inner.type == ZPP_Arbiter.FLUID ? _loc11_.zpp_inner.fluidarb.outer_zn : null).buoyancyImpulse(this);
                  _loc12_ = _loc8_ = 1;
                  §§push(_loc2_);
                  if((_loc13_ = _loc10_.zpp_inner)._validate != null)
                  {
                     _loc13_._validate();
                  }
                  _loc2_ = §§pop() + _loc10_.zpp_inner.x * _loc12_;
                  §§push(_loc3_);
                  if((_loc13_ = _loc10_.zpp_inner)._validate != null)
                  {
                     _loc13_._validate();
                  }
                  _loc3_ = §§pop() + _loc10_.zpp_inner.y * _loc12_;
                  §§push(_loc4_);
                  if((_loc13_ = _loc10_.zpp_inner)._validate != null)
                  {
                     _loc13_._validate();
                  }
                  _loc4_ = §§pop() + _loc10_.zpp_inner.z * _loc8_;
                  _loc10_.dispose();
               }
            }
         }
         return Vec3.get(_loc2_,_loc3_,_loc4_);
      }
      
      public function applyImpulse(param1:Vec2, param2:Vec2 = undefined, param3:Boolean = false) : Body
      {
         var _loc4_:* = null as ZPP_Vec2;
         var _loc5_:* = null as Vec2;
         var _loc6_:* = null as ZPP_Vec2;
         var _loc7_:Number = NaN;
         var _loc8_:Number = NaN;
         if(param3 && zpp_inner.component.sleeping)
         {
            if(param1.zpp_inner.weak)
            {
               _loc4_ = param1.zpp_inner;
               param1.zpp_inner.outer = null;
               param1.zpp_inner = null;
               _loc5_ = param1;
               _loc5_.zpp_pool = ZPP_PubPool.poolVec2;
               ZPP_PubPool.poolVec2 = _loc5_;
               _loc6_ = _loc4_;
               if(_loc6_.outer != null)
               {
                  _loc6_.outer.zpp_inner = null;
                  _loc6_.outer = null;
               }
               _loc6_._isimmutable = null;
               _loc6_._validate = null;
               _loc6_._invalidate = null;
               _loc6_.next = ZPP_Vec2.zpp_pool;
               ZPP_Vec2.zpp_pool = _loc6_;
               true;
            }
            else
            {
               false;
            }
            if(param2 != null)
            {
               if(param2.zpp_inner.weak)
               {
                  _loc4_ = param2.zpp_inner;
                  param2.zpp_inner.outer = null;
                  param2.zpp_inner = null;
                  _loc5_ = param2;
                  _loc5_.zpp_pool = ZPP_PubPool.poolVec2;
                  ZPP_PubPool.poolVec2 = _loc5_;
                  _loc6_ = _loc4_;
                  if(_loc6_.outer != null)
                  {
                     _loc6_.outer.zpp_inner = null;
                     _loc6_.outer = null;
                  }
                  _loc6_._isimmutable = null;
                  _loc6_._validate = null;
                  _loc6_._invalidate = null;
                  _loc6_.next = ZPP_Vec2.zpp_pool;
                  ZPP_Vec2.zpp_pool = _loc6_;
                  true;
               }
               else
               {
                  false;
               }
            }
            return this;
         }
         zpp_inner.validate_mass();
         _loc7_ = zpp_inner.imass;
         var _temp_5:* = zpp_inner;
         §§push(_temp_5);
         §§push(_temp_5.velx);
         if((_loc4_ = param1.zpp_inner)._validate != null)
         {
            _loc4_._validate();
         }
         §§pop().velx = §§pop() + param1.zpp_inner.x * _loc7_;
         var _temp_7:* = zpp_inner;
         §§push(_temp_7);
         §§push(_temp_7.vely);
         if((_loc4_ = param1.zpp_inner)._validate != null)
         {
            _loc4_._validate();
         }
         §§pop().vely = §§pop() + param1.zpp_inner.y * _loc7_;
         if(param2 != null)
         {
            _loc7_ = 0;
            _loc8_ = 0;
            _loc4_ = param2.zpp_inner;
            if(_loc4_._validate != null)
            {
               _loc4_._validate();
            }
            _loc7_ = param2.zpp_inner.x - zpp_inner.posx;
            _loc4_ = param2.zpp_inner;
            if(_loc4_._validate != null)
            {
               _loc4_._validate();
            }
            _loc8_ = param2.zpp_inner.y - zpp_inner.posy;
            zpp_inner.validate_inertia();
            var _temp_11:* = zpp_inner;
            §§push(_temp_11);
            §§push(_temp_11.angvel);
            if((_loc4_ = param1.zpp_inner)._validate != null)
            {
               _loc4_._validate();
            }
            §§push(param1.zpp_inner.y * _loc7_);
            if((_loc4_ = param1.zpp_inner)._validate != null)
            {
               _loc4_._validate();
            }
            §§pop().angvel = §§pop() + (§§pop() - param1.zpp_inner.x * _loc8_) * zpp_inner.iinertia;
            if(param2.zpp_inner.weak)
            {
               _loc4_ = param2.zpp_inner;
               param2.zpp_inner.outer = null;
               param2.zpp_inner = null;
               _loc5_ = param2;
               _loc5_.zpp_pool = ZPP_PubPool.poolVec2;
               ZPP_PubPool.poolVec2 = _loc5_;
               _loc6_ = _loc4_;
               if(_loc6_.outer != null)
               {
                  _loc6_.outer.zpp_inner = null;
                  _loc6_.outer = null;
               }
               _loc6_._isimmutable = null;
               _loc6_._validate = null;
               _loc6_._invalidate = null;
               _loc6_.next = ZPP_Vec2.zpp_pool;
               ZPP_Vec2.zpp_pool = _loc6_;
               true;
            }
            else
            {
               false;
            }
         }
         if(!param3)
         {
            if(zpp_inner.type == ZPP_Flags.id_BodyType_DYNAMIC)
            {
               zpp_inner.wake();
            }
         }
         if(param1.zpp_inner.weak)
         {
            _loc4_ = param1.zpp_inner;
            param1.zpp_inner.outer = null;
            param1.zpp_inner = null;
            _loc5_ = param1;
            _loc5_.zpp_pool = ZPP_PubPool.poolVec2;
            ZPP_PubPool.poolVec2 = _loc5_;
            _loc6_ = _loc4_;
            if(_loc6_.outer != null)
            {
               _loc6_.outer.zpp_inner = null;
               _loc6_.outer = null;
            }
            _loc6_._isimmutable = null;
            _loc6_._validate = null;
            _loc6_._invalidate = null;
            _loc6_.next = ZPP_Vec2.zpp_pool;
            ZPP_Vec2.zpp_pool = _loc6_;
            true;
         }
         else
         {
            false;
         }
         return this;
      }
      
      public function applyAngularImpulse(param1:Number, param2:Boolean = false) : Body
      {
         if(param2 && zpp_inner.component.sleeping)
         {
            return this;
         }
         zpp_inner.validate_inertia();
         zpp_inner.angvel += param1 * zpp_inner.iinertia;
         if(!param2)
         {
            if(zpp_inner.type == ZPP_Flags.id_BodyType_DYNAMIC)
            {
               zpp_inner.wake();
            }
         }
         return this;
      }
      
      public function align() : Body
      {
         var _loc2_:Number = NaN;
         var _loc5_:* = null as Vec2;
         var _loc6_:Boolean = false;
         var _loc7_:* = null as ZPP_Vec2;
         zpp_inner.immutable_midstep("Body::align()");
         zpp_inner.validate_localCOM();
         _loc2_ = -zpp_inner.localCOMx;
         var _loc3_:Number = -zpp_inner.localCOMy;
         var _loc4_:Boolean = false;
         if(ZPP_PubPool.poolVec2 == null)
         {
            _loc5_ = new Vec2();
         }
         else
         {
            _loc5_ = ZPP_PubPool.poolVec2;
            ZPP_PubPool.poolVec2 = _loc5_.zpp_pool;
            _loc5_.zpp_pool = null;
         }
         if(_loc5_.zpp_inner == null)
         {
            _loc6_ = false;
            if(ZPP_Vec2.zpp_pool == null)
            {
               _loc7_ = new ZPP_Vec2();
            }
            else
            {
               _loc7_ = ZPP_Vec2.zpp_pool;
               ZPP_Vec2.zpp_pool = _loc7_.next;
               _loc7_.next = null;
            }
            _loc7_.weak = false;
            _loc7_._immutable = _loc6_;
            _loc7_.x = _loc2_;
            _loc7_.y = _loc3_;
            _loc5_.zpp_inner = _loc7_;
            _loc5_.zpp_inner.outer = _loc5_;
         }
         else
         {
            §§push(false);
            if((_loc7_ = _loc5_.zpp_inner)._validate != null)
            {
               _loc7_._validate();
            }
            if(_loc5_.zpp_inner.x == _loc2_)
            {
               §§pop();
               _loc7_ = _loc5_.zpp_inner;
               if(_loc7_._validate != null)
               {
                  _loc7_._validate();
               }
               §§push(_loc5_.zpp_inner.y == _loc3_);
            }
            if(!§§pop())
            {
               _loc5_.zpp_inner.x = _loc2_;
               _loc5_.zpp_inner.y = _loc3_;
               _loc7_ = _loc5_.zpp_inner;
               if(_loc7_._invalidate != null)
               {
                  _loc7_._invalidate(_loc7_);
               }
            }
            _loc5_;
         }
         _loc5_.zpp_inner.weak = _loc4_;
         var _loc1_:Vec2 = _loc5_;
         translateShapes(_loc1_);
         _loc5_ = localVectorToWorld(_loc1_);
         if(zpp_inner.wrap_pos == null)
         {
            zpp_inner.setupPosition();
         }
         zpp_inner.wrap_pos.subeq(_loc5_);
         if(zpp_inner.pre_posx < 1.79e+308)
         {
            _loc2_ = 1;
            var _temp_4:* = zpp_inner;
            §§push(_temp_4);
            §§push(_temp_4.pre_posx);
            if((_loc7_ = _loc5_.zpp_inner)._validate != null)
            {
               _loc7_._validate();
            }
            §§pop().pre_posx = §§pop() - _loc5_.zpp_inner.x * _loc2_;
            var _temp_6:* = zpp_inner;
            §§push(_temp_6);
            §§push(_temp_6.pre_posy);
            if((_loc7_ = _loc5_.zpp_inner)._validate != null)
            {
               _loc7_._validate();
            }
            §§pop().pre_posy = §§pop() - _loc5_.zpp_inner.y * _loc2_;
         }
         _loc7_ = _loc1_.zpp_inner;
         _loc1_.zpp_inner.outer = null;
         _loc1_.zpp_inner = null;
         var _loc8_:Vec2 = _loc1_;
         _loc8_.zpp_pool = ZPP_PubPool.poolVec2;
         ZPP_PubPool.poolVec2 = _loc8_;
         var _loc9_:ZPP_Vec2 = _loc7_;
         if(_loc9_.outer != null)
         {
            _loc9_.outer.zpp_inner = null;
            _loc9_.outer = null;
         }
         _loc9_._isimmutable = null;
         _loc9_._validate = null;
         _loc9_._invalidate = null;
         _loc9_.next = ZPP_Vec2.zpp_pool;
         ZPP_Vec2.zpp_pool = _loc9_;
         _loc7_ = _loc5_.zpp_inner;
         _loc5_.zpp_inner.outer = null;
         _loc5_.zpp_inner = null;
         _loc8_ = _loc5_;
         _loc8_.zpp_pool = ZPP_PubPool.poolVec2;
         ZPP_PubPool.poolVec2 = _loc8_;
         _loc9_ = _loc7_;
         if(_loc9_.outer != null)
         {
            _loc9_.outer.zpp_inner = null;
            _loc9_.outer = null;
         }
         _loc9_._isimmutable = null;
         _loc9_._validate = null;
         _loc9_._invalidate = null;
         _loc9_.next = ZPP_Vec2.zpp_pool;
         ZPP_Vec2.zpp_pool = _loc9_;
         return this;
      }
   }
}

