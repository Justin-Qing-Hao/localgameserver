package zpp_nape.geom
{
   import nape.geom.MatMN;
   
   public class ZPP_MatMN
   {
      
      public var x:Vector.<Number> = null;
      
      public var outer:MatMN = null;
      
      public var n:int = 0;
      
      public var m:int = 0;
      
      public function ZPP_MatMN(param1:int, param2:int)
      {
         m = param1;
         n = param2;
         x = new Vector.<Number>(param1 * param2,true);
      }
   }
}

