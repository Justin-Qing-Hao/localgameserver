package com.wdcgame.engine.nape.utils
{
   import flash.display.BitmapData;
   import nape.geom.AABB;
   import nape.geom.GeomPoly;
   import nape.geom.GeomPolyList;
   import nape.geom.IsoFunction;
   import nape.geom.MarchingSquares;
   import nape.geom.Vec2;
   import nape.phys.Body;
   import nape.phys.BodyType;
   import nape.shape.Polygon;
   import nape.space.Space;
   
   public class TerrainBody implements IsoFunction
   {
      
      private var _cellSize:Vec2;
      
      private var _body:Body;
      
      private var bd:BitmapData;
      
      public function TerrainBody(param1:BitmapData, param2:Number, param3:Space, param4:int, param5:int, param6:BodyType, param7:int = 1)
      {
         super();
         this.bd = param1;
         _cellSize = new Vec2(param2,param2);
         _body = new Body(param6,new Vec2(param4,param5));
         var _loc8_:AABB = new AABB(0,0,param1.width,param1.height);
         var _loc9_:GeomPolyList = MarchingSquares.run(this,_loc8_,_cellSize,param7,null,true,null);
         _loc9_.foreach(af);
         _body.align();
         _body.space = param3;
      }
      
      public function get body() : Body
      {
         return _body;
      }
      
      private function af(param1:GeomPoly) : void
      {
         var qolys:GeomPolyList;
         var g:GeomPoly = param1;
         if(g)
         {
            qolys = g.simplify(1).convexDecomposition(true);
            qolys.foreach(function(param1:GeomPoly):void
            {
               var _loc2_:Polygon = new Polygon(param1);
               _loc2_.filter.collisionGroup = 512;
               _body.shapes.push(_loc2_);
            });
         }
      }
      
      public function iso(param1:Number, param2:Number) : Number
      {
         if(bd.getPixel32(param1,param2) > 0)
         {
            return -1;
         }
         return 1;
      }
   }
}

