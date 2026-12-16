package zpp_nape.dynamics
{
   import nape.dynamics.Arbiter;
   import nape.dynamics.ArbiterType;
   import nape.dynamics.CollisionArbiter;
   import nape.dynamics.FluidArbiter;
   import zpp_nape.phys.ZPP_Body;
   import zpp_nape.shape.ZPP_Shape;
   import zpp_nape.space.ZPP_AABBPair;
   import zpp_nape.util.ZPP_Flags;
   
   public class ZPP_Arbiter
   {
      
      public static var types:Array;
      
      public static var §internal§:Boolean = false;
      
      public static var COL:int = 1;
      
      public static var FLUID:int = 4;
      
      public static var SENSOR:int = 2;
      
      public var ws2:ZPP_Shape = null;
      
      public var ws1:ZPP_Shape = null;
      
      public var up_stamp:int = 0;
      
      public var type:int = 0;
      
      public var stamp:int = 0;
      
      public var sleeping:Boolean = false;
      
      public var sleep_stamp:int = 0;
      
      public var sensorarb:ZPP_SensorArbiter = null;
      
      public var presentable:Boolean = false;
      
      public var present:int = 0;
      
      public var pair:ZPP_AABBPair = null;
      
      public var outer:Arbiter = null;
      
      public var invalidated:Boolean = false;
      
      public var intchange:Boolean = false;
      
      public var immState:int = 0;
      
      public var id:int = 0;
      
      public var hnext:ZPP_Arbiter = null;
      
      public var fresh:Boolean = false;
      
      public var fluidarb:ZPP_FluidArbiter = null;
      
      public var endGenerated:int = 0;
      
      public var di:int = 0;
      
      public var continuous:Boolean = false;
      
      public var colarb:ZPP_ColArbiter = null;
      
      public var cleared:Boolean = false;
      
      public var b2:ZPP_Body = null;
      
      public var b1:ZPP_Body = null;
      
      public var active:Boolean = false;
      
      public function ZPP_Arbiter()
      {
      }
      
      public function wrapper() : Arbiter
      {
         if(outer == null)
         {
            ZPP_Arbiter.§internal§ = true;
            if(type == ZPP_Arbiter.COL)
            {
               colarb.outer_zn = new CollisionArbiter();
               outer = colarb.outer_zn;
            }
            else if(type == ZPP_Arbiter.FLUID)
            {
               fluidarb.outer_zn = new FluidArbiter();
               outer = fluidarb.outer_zn;
            }
            else
            {
               outer = new Arbiter();
            }
            outer.zpp_inner = this;
            ZPP_Arbiter.§internal§ = false;
         }
         return outer;
      }
   }
}

import nape.dynamics.ArbiterType;
import zpp_nape.util.ZPP_Flags;

§§push(ZPP_Arbiter);
§§push(null);
if(ZPP_Flags.ArbiterType_COLLISION == null)
{
   ZPP_Flags.§internal§ = true;
   ZPP_Flags.ArbiterType_COLLISION = new ArbiterType();
   ZPP_Flags.§internal§ = false;
}
§§push(ZPP_Flags.ArbiterType_COLLISION);
if(ZPP_Flags.ArbiterType_SENSOR == null)
{
   ZPP_Flags.§internal§ = true;
   ZPP_Flags.ArbiterType_SENSOR = new ArbiterType();
   ZPP_Flags.§internal§ = false;
}
§§push(ZPP_Flags.ArbiterType_SENSOR);
§§push(null);
if(ZPP_Flags.ArbiterType_FLUID == null)
{
   ZPP_Flags.§internal§ = true;
   ZPP_Flags.ArbiterType_FLUID = new ArbiterType();
   ZPP_Flags.§internal§ = false;
}

