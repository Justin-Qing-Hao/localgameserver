package zpp_nape.dynamics
{
   import nape.dynamics.FluidArbiter;
   import nape.geom.Vec2;
   import zpp_nape.geom.ZPP_Vec2;
   import zpp_nape.util.ZPP_PubPool;
   
   public class ZPP_FluidArbiter extends ZPP_Arbiter
   {
      
      public static var zpp_pool:ZPP_FluidArbiter = null;
      
      public var wrap_position:Vec2 = null;
      
      public var wMass:Number = 0;
      
      public var vMassc:Number = 0;
      
      public var vMassb:Number = 0;
      
      public var vMassa:Number = 0;
      
      public var r2y:Number = 0;
      
      public var r2x:Number = 0;
      
      public var r1y:Number = 0;
      
      public var r1x:Number = 0;
      
      public var pre_dt:Number = 0;
      
      public var overlap:Number = 0;
      
      public var outer_zn:FluidArbiter = null;
      
      public var ny:Number = 0;
      
      public var nx:Number = 0;
      
      public var nodrag:Boolean = false;
      
      public var next:ZPP_FluidArbiter = null;
      
      public var mutable:Boolean = false;
      
      public var lgamma:Number = 0;
      
      public var dampy:Number = 0;
      
      public var dampx:Number = 0;
      
      public var centroidy:Number = 0;
      
      public var centroidx:Number = 0;
      
      public var buoyy:Number = 0;
      
      public var buoyx:Number = 0;
      
      public var agamma:Number = 0;
      
      public var adamp:Number = 0;
      
      public function ZPP_FluidArbiter()
      {
         super();
         type = ZPP_Arbiter.FLUID;
         fluidarb = this;
         buoyx = 0;
         buoyy = 0;
         pre_dt = -1;
      }
      
      public function position_validate() : void
      {
         wrap_position.zpp_inner.x = centroidx;
         wrap_position.zpp_inner.y = centroidy;
      }
      
      public function position_invalidate(param1:ZPP_Vec2) : void
      {
         centroidx = param1.x;
         centroidy = param1.y;
      }
      
      public function getposition() : void
      {
         var _loc4_:* = null as Vec2;
         var _loc5_:Boolean = false;
         var _loc6_:* = null as ZPP_Vec2;
         var _loc1_:Number = 0;
         var _loc2_:Number = 0;
         var _loc3_:Boolean = false;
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
         wrap_position = _loc4_;
         wrap_position.zpp_inner._inuse = true;
         wrap_position.zpp_inner._immutable = !mutable;
         wrap_position.zpp_inner._validate = position_validate;
         wrap_position.zpp_inner._invalidate = position_invalidate;
      }
   }
}

