package zpp_nape.util
{
   import zpp_nape.geom.ZPP_MarchPair;
   
   public class ZNPArray2_ZPP_MarchPair
   {
      
      public var width:int = 0;
      
      public var total:int = 0;
      
      public var list:Vector.<ZPP_MarchPair> = null;
      
      public function ZNPArray2_ZPP_MarchPair(param1:int, param2:int)
      {
         width = param1;
         total = param1 * param2;
         list = new Vector.<ZPP_MarchPair>(total,true);
      }
      
      public function resize(param1:int, param2:int, param3:ZPP_MarchPair) : void
      {
         var _loc5_:int = 0;
         var _loc6_:* = 0;
         var _loc7_:int = 0;
         var _loc4_:Number = param1 * param2;
         if(_loc4_ > total)
         {
            _loc5_ = 0;
            _loc6_ = total;
            while(_loc5_ < _loc6_)
            {
               _loc7_ = _loc5_++;
               list[_loc7_] = param3;
            }
            list = new Vector.<ZPP_MarchPair>(total = int(_loc4_),true);
         }
         width = param1;
         _loc5_ = 0;
         _loc6_ = param1 * param2;
         while(_loc5_ < _loc6_)
         {
            _loc7_ = _loc5_++;
            list[_loc7_] = param3;
         }
      }
   }
}

