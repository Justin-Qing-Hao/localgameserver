package nape.dynamics
{
   import nape.callbacks.PreFlag;
   import nape.geom.Vec3;
   import nape.phys.Body;
   import nape.shape.Shape;
   import zpp_nape.dynamics.ZPP_Arbiter;
   import zpp_nape.util.ZPP_Flags;
   
   public class Arbiter
   {
      
      public var zpp_inner:ZPP_Arbiter = null;
      
      public function Arbiter()
      {
         if(ZPP_Arbiter.§internal§)
         {
         }
      }
      
      public function totalImpulse(param1:Body = undefined, param2:Boolean = false) : Vec3
      {
         return Vec3.get(0,0,0);
      }
      
      public function toString() : String
      {
         var _loc1_:* = null as String;
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         if(zpp_inner.type == ZPP_Arbiter.COL)
         {
            _loc1_ = "CollisionArbiter";
         }
         else if(zpp_inner.type == ZPP_Arbiter.FLUID)
         {
            _loc1_ = "FluidArbiter";
         }
         else
         {
            _loc1_ = "SensorArbiter";
         }
         if(zpp_inner.cleared)
         {
            return _loc1_ + "(object-pooled)";
         }
         §§push(_loc1_ + "(" + (zpp_inner.ws1.id > zpp_inner.ws2.id ? zpp_inner.ws2.outer : zpp_inner.ws1.outer).toString() + "|" + (zpp_inner.ws1.id > zpp_inner.ws2.id ? zpp_inner.ws1.outer : zpp_inner.ws2.outer).toString() + ")" + (zpp_inner.type == ZPP_Arbiter.COL ? "[" + ["SD","DD"][zpp_inner.colarb.stat ? 0 : 1] + "]" : "") + "<-");
         _loc2_ = zpp_inner.immState;
         _loc3_ = _loc2_;
         if(_loc3_ == (ZPP_Flags.id_ImmState_ACCEPT | ZPP_Flags.id_ImmState_ALWAYS))
         {
            if(ZPP_Flags.PreFlag_ACCEPT == null)
            {
               ZPP_Flags.§internal§ = true;
               ZPP_Flags.PreFlag_ACCEPT = new PreFlag();
               ZPP_Flags.§internal§ = false;
            }
            §§push(ZPP_Flags.PreFlag_ACCEPT);
         }
         else
         {
            _loc4_ = _loc2_;
            _loc5_ = _loc2_;
            if(_loc5_ == ZPP_Flags.id_ImmState_ACCEPT)
            {
               if(ZPP_Flags.PreFlag_ACCEPT_ONCE == null)
               {
                  ZPP_Flags.§internal§ = true;
                  ZPP_Flags.PreFlag_ACCEPT_ONCE = new PreFlag();
                  ZPP_Flags.§internal§ = false;
               }
               §§push(ZPP_Flags.PreFlag_ACCEPT_ONCE);
            }
            else if(_loc4_ == (ZPP_Flags.id_ImmState_IGNORE | ZPP_Flags.id_ImmState_ALWAYS))
            {
               if(ZPP_Flags.PreFlag_IGNORE == null)
               {
                  ZPP_Flags.§internal§ = true;
                  ZPP_Flags.PreFlag_IGNORE = new PreFlag();
                  ZPP_Flags.§internal§ = false;
               }
               §§push(ZPP_Flags.PreFlag_IGNORE);
            }
            else
            {
               if(ZPP_Flags.PreFlag_IGNORE_ONCE == null)
               {
                  ZPP_Flags.§internal§ = true;
                  ZPP_Flags.PreFlag_IGNORE_ONCE = new PreFlag();
                  ZPP_Flags.§internal§ = false;
               }
               §§push(ZPP_Flags.PreFlag_IGNORE_ONCE);
            }
         }
         return §§pop() + §§pop().toString();
      }
      
      public function isSensorArbiter() : Boolean
      {
         return zpp_inner.type == ZPP_Arbiter.SENSOR;
      }
      
      public function isFluidArbiter() : Boolean
      {
         return zpp_inner.type == ZPP_Arbiter.FLUID;
      }
      
      public function isCollisionArbiter() : Boolean
      {
         return zpp_inner.type == ZPP_Arbiter.COL;
      }
      
      public function get type() : ArbiterType
      {
         return ZPP_Arbiter.types[zpp_inner.type];
      }
      
      public function get state() : PreFlag
      {
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc1_:int = zpp_inner.immState;
         var _loc2_:int = _loc1_;
         if(_loc2_ == (ZPP_Flags.id_ImmState_ACCEPT | ZPP_Flags.id_ImmState_ALWAYS))
         {
            if(ZPP_Flags.PreFlag_ACCEPT == null)
            {
               ZPP_Flags.§internal§ = true;
               ZPP_Flags.PreFlag_ACCEPT = new PreFlag();
               ZPP_Flags.§internal§ = false;
            }
            return ZPP_Flags.PreFlag_ACCEPT;
         }
         _loc3_ = _loc1_;
         _loc4_ = _loc1_;
         if(_loc4_ == ZPP_Flags.id_ImmState_ACCEPT)
         {
            if(ZPP_Flags.PreFlag_ACCEPT_ONCE == null)
            {
               ZPP_Flags.§internal§ = true;
               ZPP_Flags.PreFlag_ACCEPT_ONCE = new PreFlag();
               ZPP_Flags.§internal§ = false;
            }
            return ZPP_Flags.PreFlag_ACCEPT_ONCE;
         }
         if(_loc3_ == (ZPP_Flags.id_ImmState_IGNORE | ZPP_Flags.id_ImmState_ALWAYS))
         {
            if(ZPP_Flags.PreFlag_IGNORE == null)
            {
               ZPP_Flags.§internal§ = true;
               ZPP_Flags.PreFlag_IGNORE = new PreFlag();
               ZPP_Flags.§internal§ = false;
            }
            return ZPP_Flags.PreFlag_IGNORE;
         }
         if(ZPP_Flags.PreFlag_IGNORE_ONCE == null)
         {
            ZPP_Flags.§internal§ = true;
            ZPP_Flags.PreFlag_IGNORE_ONCE = new PreFlag();
            ZPP_Flags.§internal§ = false;
         }
         return ZPP_Flags.PreFlag_IGNORE_ONCE;
      }
      
      public function get shape2() : Shape
      {
         if(zpp_inner.ws1.id > zpp_inner.ws2.id)
         {
            return zpp_inner.ws1.outer;
         }
         return zpp_inner.ws2.outer;
      }
      
      public function get shape1() : Shape
      {
         if(zpp_inner.ws1.id > zpp_inner.ws2.id)
         {
            return zpp_inner.ws2.outer;
         }
         return zpp_inner.ws1.outer;
      }
      
      public function get isSleeping() : Boolean
      {
         return zpp_inner.sleeping;
      }
      
      public function get fluidArbiter() : FluidArbiter
      {
         if(zpp_inner.type == ZPP_Arbiter.FLUID)
         {
            return zpp_inner.fluidarb.outer_zn;
         }
         return null;
      }
      
      public function get collisionArbiter() : CollisionArbiter
      {
         if(zpp_inner.type == ZPP_Arbiter.COL)
         {
            return zpp_inner.colarb.outer_zn;
         }
         return null;
      }
      
      public function get body2() : Body
      {
         if(zpp_inner.ws1.id > zpp_inner.ws2.id)
         {
            return zpp_inner.b1.outer;
         }
         return zpp_inner.b2.outer;
      }
      
      public function get body1() : Body
      {
         if(zpp_inner.ws1.id > zpp_inner.ws2.id)
         {
            return zpp_inner.b2.outer;
         }
         return zpp_inner.b1.outer;
      }
   }
}

