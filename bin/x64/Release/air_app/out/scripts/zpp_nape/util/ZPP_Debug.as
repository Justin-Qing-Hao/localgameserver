package zpp_nape.util
{
   import avm2.intrinsics.memory.lf32;
   import avm2.intrinsics.memory.li32;
   import avm2.intrinsics.memory.sf32;
   import avm2.intrinsics.memory.si32;
   import nape.geom.Mat23;
   import nape.geom.Vec2;
   import nape.util.Debug;
   import zpp_nape.geom.ZPP_AABB;
   import zpp_nape.geom.ZPP_Mat23;
   import zpp_nape.geom.ZPP_Vec2;
   
   public class ZPP_Debug
   {
      
      public static var §internal§:Boolean = false;
      
      public var xnull:Boolean = false;
      
      public var xform:ZPP_Mat23 = null;
      
      public var xdet:Number = 0;
      
      public var width:int = 0;
      
      public var viewport:ZPP_AABB = null;
      
      public var tmpab:ZPP_AABB = null;
      
      public var outer:Debug = null;
      
      public var isbmp:Boolean = false;
      
      public var iport:ZPP_AABB = null;
      
      public var height:int = 0;
      
      public var d_shape:ZPP_ShapeDebug = null;
      
      public var d_bmp:ZPP_BitmapDebug = null;
      
      public var bg_r:Number = 0;
      
      public var bg_g:Number = 0;
      
      public var bg_col:int = 0;
      
      public var bg_b:Number = 0;
      
      public function ZPP_Debug(param1:int, param2:int)
      {
         var _loc3_:* = null as ZPP_AABB;
         xnull = true;
         xdet = 1;
         width = param1;
         height = param2;
         if(ZPP_AABB.zpp_pool == null)
         {
            _loc3_ = new ZPP_AABB();
         }
         else
         {
            _loc3_ = ZPP_AABB.zpp_pool;
            ZPP_AABB.zpp_pool = _loc3_.next;
            _loc3_.next = null;
         }
         null;
         _loc3_.minx = 0;
         _loc3_.miny = 0;
         _loc3_.maxx = param1;
         _loc3_.maxy = param2;
         viewport = _loc3_;
         if(ZPP_AABB.zpp_pool == null)
         {
            _loc3_ = new ZPP_AABB();
         }
         else
         {
            _loc3_ = ZPP_AABB.zpp_pool;
            ZPP_AABB.zpp_pool = _loc3_.next;
            _loc3_.next = null;
         }
         null;
         _loc3_.minx = 0;
         _loc3_.miny = 0;
         _loc3_.maxx = param1;
         _loc3_.maxy = param2;
         iport = _loc3_;
         tmpab = new ZPP_AABB();
      }
      
      public function xform_invalidate() : void
      {
         var _loc1_:Number = NaN;
         var _loc2_:Number = NaN;
         var _loc4_:* = 0;
         var _loc7_:* = null as Vec2;
         var _loc8_:Boolean = false;
         var _loc9_:* = null as ZPP_Vec2;
         var _loc3_:Mat23 = xform.outer;
         _loc2_ = _loc3_.zpp_inner.a * _loc3_.zpp_inner.d - _loc3_.zpp_inner.b * _loc3_.zpp_inner.c;
         if(_loc2_ < 0)
         {
            _loc1_ = -_loc2_;
         }
         else
         {
            _loc1_ = _loc2_;
         }
         if(_loc1_ == 0)
         {
            xdet = 0;
         }
         else
         {
            sf32(_loc1_,0);
            _loc4_ = 1597463007 - (li32(0) >> 1);
            si32(_loc4_,0);
            _loc2_ = lf32(0);
            xdet = 1 / (_loc2_ * (1.5 - 0.5 * _loc1_ * _loc2_ * _loc2_));
         }
         xnull = xform.a == 1 && xform.b == 0 && xform.c == 0 && xform.d == 1 && xform.tx == 0 && xform.ty == 0;
         _loc3_ = xform.outer.inverse();
         _loc1_ = 0;
         _loc2_ = 0;
         var _loc6_:Boolean = false;
         if(ZPP_PubPool.poolVec2 == null)
         {
            _loc7_ = new Vec2();
         }
         else
         {
            _loc7_ = ZPP_PubPool.poolVec2;
            ZPP_PubPool.poolVec2 = _loc7_.zpp_pool;
            _loc7_.zpp_pool = null;
         }
         if(_loc7_.zpp_inner == null)
         {
            _loc8_ = false;
            if(ZPP_Vec2.zpp_pool == null)
            {
               _loc9_ = new ZPP_Vec2();
            }
            else
            {
               _loc9_ = ZPP_Vec2.zpp_pool;
               ZPP_Vec2.zpp_pool = _loc9_.next;
               _loc9_.next = null;
            }
            _loc9_.weak = false;
            _loc9_._immutable = _loc8_;
            _loc9_.x = _loc1_;
            _loc9_.y = _loc2_;
            _loc7_.zpp_inner = _loc9_;
            _loc7_.zpp_inner.outer = _loc7_;
         }
         else
         {
            §§push(false);
            if((_loc9_ = _loc7_.zpp_inner)._validate != null)
            {
               _loc9_._validate();
            }
            if(_loc7_.zpp_inner.x == _loc1_)
            {
               §§pop();
               _loc9_ = _loc7_.zpp_inner;
               if(_loc9_._validate != null)
               {
                  _loc9_._validate();
               }
               §§push(_loc7_.zpp_inner.y == _loc2_);
            }
            if(!§§pop())
            {
               _loc7_.zpp_inner.x = _loc1_;
               _loc7_.zpp_inner.y = _loc2_;
               _loc9_ = _loc7_.zpp_inner;
               if(_loc9_._invalidate != null)
               {
                  _loc9_._invalidate(_loc9_);
               }
            }
            _loc7_;
         }
         _loc7_.zpp_inner.weak = _loc6_;
         var _loc5_:Vec2 = _loc7_;
         _loc7_ = _loc3_.transform(_loc5_);
         _loc9_ = _loc7_.zpp_inner;
         if(_loc9_._validate != null)
         {
            _loc9_._validate();
         }
         iport.minx = _loc7_.zpp_inner.x;
         _loc9_ = _loc7_.zpp_inner;
         if(_loc9_._validate != null)
         {
            _loc9_._validate();
         }
         iport.miny = _loc7_.zpp_inner.y;
         iport.maxx = iport.minx;
         iport.maxy = iport.miny;
         _loc9_ = _loc7_.zpp_inner;
         _loc7_.zpp_inner.outer = null;
         _loc7_.zpp_inner = null;
         var _loc10_:Vec2 = _loc7_;
         _loc10_.zpp_pool = ZPP_PubPool.poolVec2;
         ZPP_PubPool.poolVec2 = _loc10_;
         var _loc11_:ZPP_Vec2 = _loc9_;
         if(_loc11_.outer != null)
         {
            _loc11_.outer.zpp_inner = null;
            _loc11_.outer = null;
         }
         _loc11_._isimmutable = null;
         _loc11_._validate = null;
         _loc11_._invalidate = null;
         _loc11_.next = ZPP_Vec2.zpp_pool;
         ZPP_Vec2.zpp_pool = _loc11_;
         _loc1_ = width;
         _loc9_ = _loc5_.zpp_inner;
         if(_loc9_._validate != null)
         {
            _loc9_._validate();
         }
         if(_loc5_.zpp_inner.x != _loc1_)
         {
            _loc5_.zpp_inner.x = _loc1_;
            _loc9_ = _loc5_.zpp_inner;
            if(_loc9_._invalidate != null)
            {
               _loc9_._invalidate(_loc9_);
            }
         }
         _loc9_ = _loc5_.zpp_inner;
         if(_loc9_._validate != null)
         {
            _loc9_._validate();
         }
         _loc5_.zpp_inner.x;
         _loc7_ = _loc3_.transform(_loc5_);
         var _loc12_:ZPP_AABB = iport;
         _loc9_ = _loc7_.zpp_inner;
         if(_loc9_._validate != null)
         {
            _loc9_._validate();
         }
         _loc1_ = _loc7_.zpp_inner.x;
         _loc9_ = _loc7_.zpp_inner;
         if(_loc9_._validate != null)
         {
            _loc9_._validate();
         }
         _loc2_ = _loc7_.zpp_inner.y;
         if(_loc1_ < _loc12_.minx)
         {
            _loc12_.minx = _loc1_;
         }
         if(_loc1_ > _loc12_.maxx)
         {
            _loc12_.maxx = _loc1_;
         }
         if(_loc2_ < _loc12_.miny)
         {
            _loc12_.miny = _loc2_;
         }
         if(_loc2_ > _loc12_.maxy)
         {
            _loc12_.maxy = _loc2_;
         }
         _loc9_ = _loc7_.zpp_inner;
         _loc7_.zpp_inner.outer = null;
         _loc7_.zpp_inner = null;
         _loc10_ = _loc7_;
         _loc10_.zpp_pool = ZPP_PubPool.poolVec2;
         ZPP_PubPool.poolVec2 = _loc10_;
         _loc11_ = _loc9_;
         if(_loc11_.outer != null)
         {
            _loc11_.outer.zpp_inner = null;
            _loc11_.outer = null;
         }
         _loc11_._isimmutable = null;
         _loc11_._validate = null;
         _loc11_._invalidate = null;
         _loc11_.next = ZPP_Vec2.zpp_pool;
         ZPP_Vec2.zpp_pool = _loc11_;
         _loc1_ = height;
         _loc9_ = _loc5_.zpp_inner;
         if(_loc9_._validate != null)
         {
            _loc9_._validate();
         }
         if(_loc5_.zpp_inner.y != _loc1_)
         {
            _loc5_.zpp_inner.y = _loc1_;
            _loc9_ = _loc5_.zpp_inner;
            if(_loc9_._invalidate != null)
            {
               _loc9_._invalidate(_loc9_);
            }
         }
         _loc9_ = _loc5_.zpp_inner;
         if(_loc9_._validate != null)
         {
            _loc9_._validate();
         }
         _loc5_.zpp_inner.y;
         _loc7_ = _loc3_.transform(_loc5_);
         _loc12_ = iport;
         _loc9_ = _loc7_.zpp_inner;
         if(_loc9_._validate != null)
         {
            _loc9_._validate();
         }
         _loc1_ = _loc7_.zpp_inner.x;
         _loc9_ = _loc7_.zpp_inner;
         if(_loc9_._validate != null)
         {
            _loc9_._validate();
         }
         _loc2_ = _loc7_.zpp_inner.y;
         if(_loc1_ < _loc12_.minx)
         {
            _loc12_.minx = _loc1_;
         }
         if(_loc1_ > _loc12_.maxx)
         {
            _loc12_.maxx = _loc1_;
         }
         if(_loc2_ < _loc12_.miny)
         {
            _loc12_.miny = _loc2_;
         }
         if(_loc2_ > _loc12_.maxy)
         {
            _loc12_.maxy = _loc2_;
         }
         _loc9_ = _loc7_.zpp_inner;
         _loc7_.zpp_inner.outer = null;
         _loc7_.zpp_inner = null;
         _loc10_ = _loc7_;
         _loc10_.zpp_pool = ZPP_PubPool.poolVec2;
         ZPP_PubPool.poolVec2 = _loc10_;
         _loc11_ = _loc9_;
         if(_loc11_.outer != null)
         {
            _loc11_.outer.zpp_inner = null;
            _loc11_.outer = null;
         }
         _loc11_._isimmutable = null;
         _loc11_._validate = null;
         _loc11_._invalidate = null;
         _loc11_.next = ZPP_Vec2.zpp_pool;
         ZPP_Vec2.zpp_pool = _loc11_;
         _loc9_ = _loc5_.zpp_inner;
         if(_loc9_._validate != null)
         {
            _loc9_._validate();
         }
         if(_loc5_.zpp_inner.x != 0)
         {
            _loc5_.zpp_inner.x = 0;
            _loc9_ = _loc5_.zpp_inner;
            if(_loc9_._invalidate != null)
            {
               _loc9_._invalidate(_loc9_);
            }
         }
         _loc9_ = _loc5_.zpp_inner;
         if(_loc9_._validate != null)
         {
            _loc9_._validate();
         }
         _loc5_.zpp_inner.x;
         _loc7_ = _loc3_.transform(_loc5_);
         _loc12_ = iport;
         _loc9_ = _loc7_.zpp_inner;
         if(_loc9_._validate != null)
         {
            _loc9_._validate();
         }
         _loc1_ = _loc7_.zpp_inner.x;
         _loc9_ = _loc7_.zpp_inner;
         if(_loc9_._validate != null)
         {
            _loc9_._validate();
         }
         _loc2_ = _loc7_.zpp_inner.y;
         if(_loc1_ < _loc12_.minx)
         {
            _loc12_.minx = _loc1_;
         }
         if(_loc1_ > _loc12_.maxx)
         {
            _loc12_.maxx = _loc1_;
         }
         if(_loc2_ < _loc12_.miny)
         {
            _loc12_.miny = _loc2_;
         }
         if(_loc2_ > _loc12_.maxy)
         {
            _loc12_.maxy = _loc2_;
         }
         _loc9_ = _loc7_.zpp_inner;
         _loc7_.zpp_inner.outer = null;
         _loc7_.zpp_inner = null;
         _loc10_ = _loc7_;
         _loc10_.zpp_pool = ZPP_PubPool.poolVec2;
         ZPP_PubPool.poolVec2 = _loc10_;
         _loc11_ = _loc9_;
         if(_loc11_.outer != null)
         {
            _loc11_.outer.zpp_inner = null;
            _loc11_.outer = null;
         }
         _loc11_._isimmutable = null;
         _loc11_._validate = null;
         _loc11_._invalidate = null;
         _loc11_.next = ZPP_Vec2.zpp_pool;
         ZPP_Vec2.zpp_pool = _loc11_;
         _loc9_ = _loc5_.zpp_inner;
         _loc5_.zpp_inner.outer = null;
         _loc5_.zpp_inner = null;
         _loc10_ = _loc5_;
         _loc10_.zpp_pool = ZPP_PubPool.poolVec2;
         ZPP_PubPool.poolVec2 = _loc10_;
         _loc11_ = _loc9_;
         if(_loc11_.outer != null)
         {
            _loc11_.outer.zpp_inner = null;
            _loc11_.outer = null;
         }
         _loc11_._isimmutable = null;
         _loc11_._validate = null;
         _loc11_._invalidate = null;
         _loc11_.next = ZPP_Vec2.zpp_pool;
         ZPP_Vec2.zpp_pool = _loc11_;
      }
      
      public function sup_setbg(param1:int) : void
      {
         bg_r = param1 >> 16 & 0xFF;
         bg_g = param1 >> 8 & 0xFF;
         bg_b = param1 & 0xFF;
         bg_col = param1;
      }
      
      public function setform() : void
      {
         xform = new Mat23().zpp_inner;
         xform._invalidate = xform_invalidate;
      }
      
      public function cull(param1:ZPP_AABB) : Boolean
      {
         var _loc2_:* = null as ZPP_AABB;
         var _loc3_:Number = NaN;
         var _loc4_:Number = NaN;
         var _loc5_:Number = NaN;
         var _loc6_:Number = NaN;
         var _loc7_:* = null as ZPP_AABB;
         if(xnull)
         {
            _loc2_ = viewport;
            return _loc2_.miny <= param1.maxy && param1.miny <= _loc2_.maxy && _loc2_.minx <= param1.maxx && param1.minx <= _loc2_.maxx;
         }
         _loc3_ = 0;
         _loc4_ = 0;
         _loc5_ = 0;
         _loc6_ = 0;
         _loc5_ = param1.minx;
         _loc6_ = param1.miny;
         tmpab.minx = xform.a * _loc5_ + xform.b * _loc6_ + xform.tx;
         tmpab.miny = xform.c * _loc5_ + xform.d * _loc6_ + xform.ty;
         tmpab.maxx = tmpab.minx;
         tmpab.maxy = tmpab.miny;
         _loc5_ = param1.maxx;
         _loc3_ = xform.a * _loc5_ + xform.b * _loc6_ + xform.tx;
         _loc4_ = xform.c * _loc5_ + xform.d * _loc6_ + xform.ty;
         _loc2_ = tmpab;
         if(_loc3_ < _loc2_.minx)
         {
            _loc2_.minx = _loc3_;
         }
         if(_loc3_ > _loc2_.maxx)
         {
            _loc2_.maxx = _loc3_;
         }
         if(_loc4_ < _loc2_.miny)
         {
            _loc2_.miny = _loc4_;
         }
         if(_loc4_ > _loc2_.maxy)
         {
            _loc2_.maxy = _loc4_;
         }
         _loc6_ = param1.maxy;
         _loc3_ = xform.a * _loc5_ + xform.b * _loc6_ + xform.tx;
         _loc4_ = xform.c * _loc5_ + xform.d * _loc6_ + xform.ty;
         _loc2_ = tmpab;
         if(_loc3_ < _loc2_.minx)
         {
            _loc2_.minx = _loc3_;
         }
         if(_loc3_ > _loc2_.maxx)
         {
            _loc2_.maxx = _loc3_;
         }
         if(_loc4_ < _loc2_.miny)
         {
            _loc2_.miny = _loc4_;
         }
         if(_loc4_ > _loc2_.maxy)
         {
            _loc2_.maxy = _loc4_;
         }
         _loc5_ = param1.minx;
         _loc3_ = xform.a * _loc5_ + xform.b * _loc6_ + xform.tx;
         _loc4_ = xform.c * _loc5_ + xform.d * _loc6_ + xform.ty;
         _loc2_ = tmpab;
         if(_loc3_ < _loc2_.minx)
         {
            _loc2_.minx = _loc3_;
         }
         if(_loc3_ > _loc2_.maxx)
         {
            _loc2_.maxx = _loc3_;
         }
         if(_loc4_ < _loc2_.miny)
         {
            _loc2_.miny = _loc4_;
         }
         if(_loc4_ > _loc2_.maxy)
         {
            _loc2_.maxy = _loc4_;
         }
         _loc2_ = tmpab;
         _loc7_ = viewport;
         return _loc7_.miny <= _loc2_.maxy && _loc2_.miny <= _loc7_.maxy && _loc7_.minx <= _loc2_.maxx && _loc2_.minx <= _loc7_.maxx;
      }
   }
}

