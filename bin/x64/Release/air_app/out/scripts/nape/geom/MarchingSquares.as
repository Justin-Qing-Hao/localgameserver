package nape.geom
{
   import zpp_nape.geom.ZPP_AABB;
   import zpp_nape.geom.ZPP_MarchingSquares;
   import zpp_nape.geom.ZPP_Vec2;
   import zpp_nape.util.ZPP_PubPool;
   
   public final class MarchingSquares
   {
      
      public function MarchingSquares()
      {
      }
      
      public static function run(param1:IsoFunction, param2:AABB, param3:Vec2, param4:int = 2, param5:Vec2 = undefined, param6:Boolean = true, param7:GeomPolyList = undefined) : GeomPolyList
      {
         var _loc8_:* = null as GeomPolyList;
         var _loc9_:* = null as ZPP_AABB;
         var _loc10_:* = null as Vec2;
         var _loc11_:* = null as ZPP_Vec2;
         var _loc12_:Number = NaN;
         var _loc13_:Number = NaN;
         var _loc14_:int = 0;
         var _loc15_:int = 0;
         var _loc16_:int = 0;
         var _loc17_:int = 0;
         var _loc18_:Number = NaN;
         var _loc19_:Number = NaN;
         var _loc20_:int = 0;
         var _loc21_:int = 0;
         var _loc22_:Number = NaN;
         var _loc23_:Number = NaN;
         var _loc24_:* = null as ZPP_Vec2;
         if(param7 != null)
         {
            _loc8_ = param7;
         }
         else
         {
            _loc8_ = new GeomPolyList();
         }
         if(param5 == null)
         {
            §§push(ZPP_MarchingSquares);
            §§push(param1);
            if((_loc9_ = param2.zpp_inner)._validate != null)
            {
               _loc9_._validate();
            }
            §§push(param2.zpp_inner.minx);
            if((_loc9_ = param2.zpp_inner)._validate != null)
            {
               _loc9_._validate();
            }
            §§push(param2.zpp_inner.miny);
            if((_loc11_ = (_loc10_ = param2.zpp_inner.getmax()).zpp_inner)._validate != null)
            {
               _loc11_._validate();
            }
            §§push(_loc10_.zpp_inner.x);
            if((_loc11_ = (_loc10_ = param2.zpp_inner.getmax()).zpp_inner)._validate != null)
            {
               _loc11_._validate();
            }
            §§pop().run(§§pop(),§§pop(),§§pop(),§§pop(),_loc10_.zpp_inner.y,param3,param4,param6,_loc8_);
         }
         else
         {
            _loc9_ = param2.zpp_inner;
            if(_loc9_._validate != null)
            {
               _loc9_._validate();
            }
            _loc9_ = param2.zpp_inner;
            §§push(_loc9_.maxx - _loc9_.minx);
            if((_loc11_ = param5.zpp_inner)._validate != null)
            {
               _loc11_._validate();
            }
            _loc12_ = §§pop() / param5.zpp_inner.x;
            _loc9_ = param2.zpp_inner;
            if(_loc9_._validate != null)
            {
               _loc9_._validate();
            }
            _loc9_ = param2.zpp_inner;
            §§push(_loc9_.maxy - _loc9_.miny);
            if((_loc11_ = param5.zpp_inner)._validate != null)
            {
               _loc11_._validate();
            }
            _loc13_ = §§pop() / param5.zpp_inner.y;
            _loc14_ = _loc12_;
            _loc15_ = _loc13_;
            if(_loc14_ != _loc12_)
            {
               _loc14_++;
            }
            if(_loc15_ != _loc13_)
            {
               _loc15_++;
            }
            _loc16_ = 0;
            while(_loc16_ < _loc14_)
            {
               _loc17_ = _loc16_++;
               _loc9_ = param2.zpp_inner;
               if(_loc9_._validate != null)
               {
                  _loc9_._validate();
               }
               §§push(param2.zpp_inner.minx);
               if((_loc11_ = param5.zpp_inner)._validate != null)
               {
                  _loc11_._validate();
               }
               _loc18_ = §§pop() + param5.zpp_inner.x * _loc17_;
               if(_loc17_ == _loc14_ - 1)
               {
                  _loc10_ = param2.zpp_inner.getmax();
                  _loc11_ = _loc10_.zpp_inner;
                  if(_loc11_._validate != null)
                  {
                     _loc11_._validate();
                  }
                  _loc19_ = _loc10_.zpp_inner.x;
               }
               else
               {
                  §§push(_loc18_);
                  if((_loc11_ = param5.zpp_inner)._validate != null)
                  {
                     _loc11_._validate();
                  }
                  _loc19_ = §§pop() + param5.zpp_inner.x;
               }
               _loc20_ = 0;
               while(_loc20_ < _loc15_)
               {
                  _loc21_ = _loc20_++;
                  _loc9_ = param2.zpp_inner;
                  if(_loc9_._validate != null)
                  {
                     _loc9_._validate();
                  }
                  §§push(param2.zpp_inner.miny);
                  if((_loc11_ = param5.zpp_inner)._validate != null)
                  {
                     _loc11_._validate();
                  }
                  _loc22_ = §§pop() + param5.zpp_inner.y * _loc21_;
                  if(_loc21_ == _loc15_ - 1)
                  {
                     _loc10_ = param2.zpp_inner.getmax();
                     _loc11_ = _loc10_.zpp_inner;
                     if(_loc11_._validate != null)
                     {
                        _loc11_._validate();
                     }
                     _loc23_ = _loc10_.zpp_inner.y;
                  }
                  else
                  {
                     §§push(_loc22_);
                     if((_loc11_ = param5.zpp_inner)._validate != null)
                     {
                        _loc11_._validate();
                     }
                     _loc23_ = §§pop() + param5.zpp_inner.y;
                  }
                  ZPP_MarchingSquares.run(param1,_loc18_,_loc22_,_loc19_,_loc23_,param3,param4,param6,_loc8_);
               }
            }
         }
         if(param3.zpp_inner.weak)
         {
            _loc11_ = param3.zpp_inner;
            param3.zpp_inner.outer = null;
            param3.zpp_inner = null;
            _loc10_ = param3;
            _loc10_.zpp_pool = ZPP_PubPool.poolVec2;
            ZPP_PubPool.poolVec2 = _loc10_;
            _loc24_ = _loc11_;
            if(_loc24_.outer != null)
            {
               _loc24_.outer.zpp_inner = null;
               _loc24_.outer = null;
            }
            _loc24_._isimmutable = null;
            _loc24_._validate = null;
            _loc24_._invalidate = null;
            _loc24_.next = ZPP_Vec2.zpp_pool;
            ZPP_Vec2.zpp_pool = _loc24_;
            true;
         }
         else
         {
            false;
         }
         if(param5 != null)
         {
            if(param5.zpp_inner.weak)
            {
               _loc11_ = param5.zpp_inner;
               param5.zpp_inner.outer = null;
               param5.zpp_inner = null;
               _loc10_ = param5;
               _loc10_.zpp_pool = ZPP_PubPool.poolVec2;
               ZPP_PubPool.poolVec2 = _loc10_;
               _loc24_ = _loc11_;
               if(_loc24_.outer != null)
               {
                  _loc24_.outer.zpp_inner = null;
                  _loc24_.outer = null;
               }
               _loc24_._isimmutable = null;
               _loc24_._validate = null;
               _loc24_._invalidate = null;
               _loc24_.next = ZPP_Vec2.zpp_pool;
               ZPP_Vec2.zpp_pool = _loc24_;
               true;
            }
            else
            {
               false;
            }
         }
         return _loc8_;
      }
   }
}

