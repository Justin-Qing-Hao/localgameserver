package zpp_nape.geom
{
   public class ZPP_CutVert
   {
      
      public static var zpp_pool:ZPP_CutVert = null;
      
      public var vert:ZPP_GeomVert = null;
      
      public var value:Number = 0;
      
      public var used:Boolean = false;
      
      public var rank:int = 0;
      
      public var prev:ZPP_CutVert = null;
      
      public var posy:Number = 0;
      
      public var posx:Number = 0;
      
      public var positive:Boolean = false;
      
      public var parent:ZPP_CutVert = null;
      
      public var next:ZPP_CutVert = null;
      
      public function ZPP_CutVert()
      {
      }
      
      public static function path(param1:ZPP_GeomVert) : ZPP_CutVert
      {
         var _loc2_:* = null as ZPP_CutVert;
         if(ZPP_CutVert.zpp_pool == null)
         {
            _loc2_ = new ZPP_CutVert();
         }
         else
         {
            _loc2_ = ZPP_CutVert.zpp_pool;
            ZPP_CutVert.zpp_pool = _loc2_.next;
            _loc2_.next = null;
         }
         null;
         _loc2_.vert = param1;
         _loc2_.parent = _loc2_;
         _loc2_.rank = 0;
         _loc2_.used = false;
         return _loc2_;
      }
   }
}

