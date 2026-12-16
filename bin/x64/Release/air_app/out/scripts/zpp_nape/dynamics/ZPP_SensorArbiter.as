package zpp_nape.dynamics
{
   public class ZPP_SensorArbiter extends ZPP_Arbiter
   {
      
      public static var zpp_pool:ZPP_SensorArbiter = null;
      
      public var next:ZPP_SensorArbiter = null;
      
      public function ZPP_SensorArbiter()
      {
         super();
         type = ZPP_Arbiter.SENSOR;
         sensorarb = this;
      }
   }
}

