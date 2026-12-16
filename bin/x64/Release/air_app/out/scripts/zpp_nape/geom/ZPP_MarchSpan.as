package zpp_nape.geom
{
   public class ZPP_MarchSpan
   {
      
      public static var zpp_pool:ZPP_MarchSpan = null;
      
      public var rank:int = 0;
      
      public var parent:ZPP_MarchSpan = null;
      
      public var out:Boolean = false;
      
      public var next:ZPP_MarchSpan = null;
      
      public function ZPP_MarchSpan()
      {
         parent = this;
      }
   }
}

