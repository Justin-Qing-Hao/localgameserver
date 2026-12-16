package zpp_nape.geom
{
   import nape.geom.Vec2;
   import zpp_nape.util.ZPP_PubPool;
   
   public class ZPP_GeomVert
   {
      
      public static var zpp_pool:ZPP_GeomVert = null;
      
      public var y:Number = 0;
      
      public var x:Number = 0;
      
      public var wrap:Vec2 = null;
      
      public var prev:ZPP_GeomVert = null;
      
      public var next:ZPP_GeomVert = null;
      
      public var forced:Boolean = false;
      
      public function ZPP_GeomVert()
      {
      }
      
      public static function get(param1:Number, param2:Number) : ZPP_GeomVert
      {
         var _loc3_:* = null as ZPP_GeomVert;
         if(ZPP_GeomVert.zpp_pool == null)
         {
            _loc3_ = new ZPP_GeomVert();
         }
         else
         {
            _loc3_ = ZPP_GeomVert.zpp_pool;
            ZPP_GeomVert.zpp_pool = _loc3_.next;
            _loc3_.next = null;
         }
         _loc3_.forced = false;
         _loc3_.x = param1;
         _loc3_.y = param2;
         return _loc3_;
      }
      
      public function wrapper() : Vec2
      {
         var _loc1_:Number = NaN;
         var _loc2_:Number = NaN;
         var _loc3_:Boolean = false;
         var _loc4_:* = null as Vec2;
         var _loc5_:Boolean = false;
         var _loc6_:* = null as ZPP_Vec2;
         if(wrap == null)
         {
            _loc1_ = x;
            _loc2_ = y;
            _loc3_ = false;
            if(ZPP_PubPool.poolVec2 == null)
            {
               _loc4_ = new Vec2();
            }
            else
            {
               _loc4_ = ZPP_PubPool.poolVec2;
               ZPP_PubPool.poolVec2 = _loc4_.zpp_pool;
               _loc4_.zpp_pool = null;
            }
            if(_loc4_.zpp_inner == null)
            {
               _loc5_ = false;
               if(ZPP_Vec2.zpp_pool == null)
               {
                  _loc6_ = new ZPP_Vec2();
               }
               else
               {
                  _loc6_ = ZPP_Vec2.zpp_pool;
                  ZPP_Vec2.zpp_pool = _loc6_.next;
                  _loc6_.next = null;
               }
               _loc6_.weak = false;
               _loc6_._immutable = _loc5_;
               _loc6_.x = _loc1_;
               _loc6_.y = _loc2_;
               _loc4_.zpp_inner = _loc6_;
               _loc4_.zpp_inner.outer = _loc4_;
            }
            else
            {
               §§push(false);
               if((_loc6_ = _loc4_.zpp_inner)._validate != null)
               {
                  _loc6_._validate();
               }
               if(_loc4_.zpp_inner.x == _loc1_)
               {
                  §§pop();
                  _loc6_ = _loc4_.zpp_inner;
                  if(_loc6_._validate != null)
                  {
                     _loc6_._validate();
                  }
                  §§push(_loc4_.zpp_inner.y == _loc2_);
               }
               if(!§§pop())
               {
                  _loc4_.zpp_inner.x = _loc1_;
                  _loc4_.zpp_inner.y = _loc2_;
                  _loc6_ = _loc4_.zpp_inner;
                  if(_loc6_._invalidate != null)
                  {
                     _loc6_._invalidate(_loc6_);
                  }
               }
               _loc4_;
            }
            _loc4_.zpp_inner.weak = _loc3_;
            wrap = _loc4_;
            wrap.zpp_inner._inuse = true;
            wrap.zpp_inner._invalidate = modwrap;
            wrap.zpp_inner._validate = getwrap;
         }
         return wrap;
      }
      
      public function modwrap(param1:ZPP_Vec2) : void
      {
         x = param1.x;
         y = param1.y;
      }
      
      public function getwrap() : void
      {
         wrap.zpp_inner.x = x;
         wrap.zpp_inner.y = y;
      }
      
      public function free() : void
      {
         var _loc1_:* = null as Vec2;
         var _loc2_:* = null as ZPP_Vec2;
         var _loc3_:* = null as Vec2;
         var _loc4_:* = null as ZPP_Vec2;
         if(wrap != null)
         {
            wrap.zpp_inner._inuse = false;
            _loc1_ = wrap;
            _loc2_ = _loc1_.zpp_inner;
            _loc1_.zpp_inner.outer = null;
            _loc1_.zpp_inner = null;
            _loc3_ = _loc1_;
            _loc3_.zpp_pool = ZPP_PubPool.poolVec2;
            ZPP_PubPool.poolVec2 = _loc3_;
            _loc4_ = _loc2_;
            if(_loc4_.outer != null)
            {
               _loc4_.outer.zpp_inner = null;
               _loc4_.outer = null;
            }
            _loc4_._isimmutable = null;
            _loc4_._validate = null;
            _loc4_._invalidate = null;
            _loc4_.next = ZPP_Vec2.zpp_pool;
            ZPP_Vec2.zpp_pool = _loc4_;
            wrap = null;
         }
         prev = next = null;
      }
      
      public function alloc() : void
      {
         forced = false;
      }
   }
}

