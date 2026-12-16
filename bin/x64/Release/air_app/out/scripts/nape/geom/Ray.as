package nape.geom
{
   import zpp_nape.geom.ZPP_AABB;
   import zpp_nape.geom.ZPP_Ray;
   import zpp_nape.geom.ZPP_Vec2;
   import zpp_nape.util.ZPP_PubPool;
   
   public final class Ray
   {
      
      public var zpp_inner:ZPP_Ray = null;
      
      public function Ray(param1:Vec2, param2:Vec2)
      {
         var _loc6_:* = null as ZPP_Vec2;
         var _loc8_:* = null as Vec2;
         var _loc9_:* = null as ZPP_Vec2;
         zpp_inner = new ZPP_Ray();
         var _loc3_:Vec2 = zpp_inner.origin;
         _loc6_ = param1.zpp_inner;
         if(_loc6_._validate != null)
         {
            _loc6_._validate();
         }
         var _loc5_:Number = param1.zpp_inner.x;
         _loc6_ = param1.zpp_inner;
         if(_loc6_._validate != null)
         {
            _loc6_._validate();
         }
         var _loc7_:Number = param1.zpp_inner.y;
         §§push(false);
         if((_loc6_ = _loc3_.zpp_inner)._validate != null)
         {
            _loc6_._validate();
         }
         if(_loc3_.zpp_inner.x == _loc5_)
         {
            §§pop();
            _loc6_ = _loc3_.zpp_inner;
            if(_loc6_._validate != null)
            {
               _loc6_._validate();
            }
            §§push(_loc3_.zpp_inner.y == _loc7_);
         }
         if(!§§pop())
         {
            _loc3_.zpp_inner.x = _loc5_;
            _loc3_.zpp_inner.y = _loc7_;
            _loc6_ = _loc3_.zpp_inner;
            if(_loc6_._invalidate != null)
            {
               _loc6_._invalidate(_loc6_);
            }
         }
         var _loc4_:Vec2 = _loc3_;
         if(param1.zpp_inner.weak)
         {
            _loc6_ = param1.zpp_inner;
            param1.zpp_inner.outer = null;
            param1.zpp_inner = null;
            _loc8_ = param1;
            _loc8_.zpp_pool = ZPP_PubPool.poolVec2;
            ZPP_PubPool.poolVec2 = _loc8_;
            _loc9_ = _loc6_;
            if(_loc9_.outer != null)
            {
               _loc9_.outer.zpp_inner = null;
               _loc9_.outer = null;
            }
            _loc9_._isimmutable = null;
            _loc9_._validate = null;
            _loc9_._invalidate = null;
            _loc9_.next = ZPP_Vec2.zpp_pool;
            ZPP_Vec2.zpp_pool = _loc9_;
            true;
         }
         else
         {
            false;
         }
         _loc4_;
         zpp_inner.origin;
         _loc3_ = zpp_inner.direction;
         _loc6_ = param2.zpp_inner;
         if(_loc6_._validate != null)
         {
            _loc6_._validate();
         }
         _loc5_ = param2.zpp_inner.x;
         _loc6_ = param2.zpp_inner;
         if(_loc6_._validate != null)
         {
            _loc6_._validate();
         }
         _loc7_ = param2.zpp_inner.y;
         §§push(false);
         if((_loc6_ = _loc3_.zpp_inner)._validate != null)
         {
            _loc6_._validate();
         }
         if(_loc3_.zpp_inner.x == _loc5_)
         {
            §§pop();
            _loc6_ = _loc3_.zpp_inner;
            if(_loc6_._validate != null)
            {
               _loc6_._validate();
            }
            §§push(_loc3_.zpp_inner.y == _loc7_);
         }
         if(!§§pop())
         {
            _loc3_.zpp_inner.x = _loc5_;
            _loc3_.zpp_inner.y = _loc7_;
            _loc6_ = _loc3_.zpp_inner;
            if(_loc6_._invalidate != null)
            {
               _loc6_._invalidate(_loc6_);
            }
         }
         _loc4_ = _loc3_;
         if(param2.zpp_inner.weak)
         {
            _loc6_ = param2.zpp_inner;
            param2.zpp_inner.outer = null;
            param2.zpp_inner = null;
            _loc8_ = param2;
            _loc8_.zpp_pool = ZPP_PubPool.poolVec2;
            ZPP_PubPool.poolVec2 = _loc8_;
            _loc9_ = _loc6_;
            if(_loc9_.outer != null)
            {
               _loc9_.outer.zpp_inner = null;
               _loc9_.outer = null;
            }
            _loc9_._isimmutable = null;
            _loc9_._validate = null;
            _loc9_._invalidate = null;
            _loc9_.next = ZPP_Vec2.zpp_pool;
            ZPP_Vec2.zpp_pool = _loc9_;
            true;
         }
         else
         {
            false;
         }
         _loc4_;
         zpp_inner.zip_dir = true;
         zpp_inner.direction;
         zpp_inner.maxdist = 1.79e+308;
      }
      
      public static function fromSegment(param1:Vec2, param2:Vec2) : Ray
      {
         var _loc7_:* = null as ZPP_Vec2;
         var _loc13_:* = null as Vec2;
         var _loc14_:* = null as ZPP_Vec2;
         var _loc3_:Vec2 = param2.sub(param1,true);
         var _loc4_:Ray = new Ray(param1,_loc3_);
         §§push(Math);
         if((_loc7_ = param1.zpp_inner)._validate != null)
         {
            _loc7_._validate();
         }
         var _loc6_:Number = param1.zpp_inner.x;
         _loc7_ = param1.zpp_inner;
         if(_loc7_._validate != null)
         {
            _loc7_._validate();
         }
         var _loc8_:Number = param1.zpp_inner.y;
         _loc7_ = param2.zpp_inner;
         if(_loc7_._validate != null)
         {
            _loc7_._validate();
         }
         var _loc9_:Number = param2.zpp_inner.x;
         _loc7_ = param2.zpp_inner;
         if(_loc7_._validate != null)
         {
            _loc7_._validate();
         }
         var _loc10_:Number = param2.zpp_inner.y;
         var _loc11_:Number = 0;
         var _loc12_:Number = 0;
         _loc11_ = _loc6_ - _loc9_;
         _loc12_ = _loc8_ - _loc10_;
         var _loc5_:Number = Number(§§pop().sqrt(_loc11_ * _loc11_ + _loc12_ * _loc12_));
         _loc4_.zpp_inner.maxdist = _loc5_;
         _loc4_.zpp_inner.maxdist;
         if(param1.zpp_inner.weak)
         {
            _loc7_ = param1.zpp_inner;
            param1.zpp_inner.outer = null;
            param1.zpp_inner = null;
            _loc13_ = param1;
            _loc13_.zpp_pool = ZPP_PubPool.poolVec2;
            ZPP_PubPool.poolVec2 = _loc13_;
            _loc14_ = _loc7_;
            if(_loc14_.outer != null)
            {
               _loc14_.outer.zpp_inner = null;
               _loc14_.outer = null;
            }
            _loc14_._isimmutable = null;
            _loc14_._validate = null;
            _loc14_._invalidate = null;
            _loc14_.next = ZPP_Vec2.zpp_pool;
            ZPP_Vec2.zpp_pool = _loc14_;
            true;
         }
         else
         {
            false;
         }
         if(param2.zpp_inner.weak)
         {
            _loc7_ = param2.zpp_inner;
            param2.zpp_inner.outer = null;
            param2.zpp_inner = null;
            _loc13_ = param2;
            _loc13_.zpp_pool = ZPP_PubPool.poolVec2;
            ZPP_PubPool.poolVec2 = _loc13_;
            _loc14_ = _loc7_;
            if(_loc14_.outer != null)
            {
               _loc14_.outer.zpp_inner = null;
               _loc14_.outer = null;
            }
            _loc14_._isimmutable = null;
            _loc14_._validate = null;
            _loc14_._invalidate = null;
            _loc14_.next = ZPP_Vec2.zpp_pool;
            ZPP_Vec2.zpp_pool = _loc14_;
            true;
         }
         else
         {
            false;
         }
         return _loc4_;
      }
      
      public function set origin(param1:Vec2) : Vec2
      {
         var _loc5_:* = null as ZPP_Vec2;
         var _loc7_:* = null as Vec2;
         var _loc8_:* = null as ZPP_Vec2;
         var _loc2_:Vec2 = zpp_inner.origin;
         _loc5_ = param1.zpp_inner;
         if(_loc5_._validate != null)
         {
            _loc5_._validate();
         }
         var _loc4_:Number = param1.zpp_inner.x;
         _loc5_ = param1.zpp_inner;
         if(_loc5_._validate != null)
         {
            _loc5_._validate();
         }
         var _loc6_:Number = param1.zpp_inner.y;
         §§push(false);
         if((_loc5_ = _loc2_.zpp_inner)._validate != null)
         {
            _loc5_._validate();
         }
         if(_loc2_.zpp_inner.x == _loc4_)
         {
            §§pop();
            _loc5_ = _loc2_.zpp_inner;
            if(_loc5_._validate != null)
            {
               _loc5_._validate();
            }
            §§push(_loc2_.zpp_inner.y == _loc6_);
         }
         if(!§§pop())
         {
            _loc2_.zpp_inner.x = _loc4_;
            _loc2_.zpp_inner.y = _loc6_;
            _loc5_ = _loc2_.zpp_inner;
            if(_loc5_._invalidate != null)
            {
               _loc5_._invalidate(_loc5_);
            }
         }
         var _loc3_:Vec2 = _loc2_;
         if(param1.zpp_inner.weak)
         {
            _loc5_ = param1.zpp_inner;
            param1.zpp_inner.outer = null;
            param1.zpp_inner = null;
            _loc7_ = param1;
            _loc7_.zpp_pool = ZPP_PubPool.poolVec2;
            ZPP_PubPool.poolVec2 = _loc7_;
            _loc8_ = _loc5_;
            if(_loc8_.outer != null)
            {
               _loc8_.outer.zpp_inner = null;
               _loc8_.outer = null;
            }
            _loc8_._isimmutable = null;
            _loc8_._validate = null;
            _loc8_._invalidate = null;
            _loc8_.next = ZPP_Vec2.zpp_pool;
            ZPP_Vec2.zpp_pool = _loc8_;
            true;
         }
         else
         {
            false;
         }
         _loc3_;
         return zpp_inner.origin;
      }
      
      public function set maxDistance(param1:Number) : Number
      {
         zpp_inner.maxdist = param1;
         return zpp_inner.maxdist;
      }
      
      public function set direction(param1:Vec2) : Vec2
      {
         var _loc5_:* = null as ZPP_Vec2;
         var _loc7_:* = null as Vec2;
         var _loc8_:* = null as ZPP_Vec2;
         var _loc2_:Vec2 = zpp_inner.direction;
         _loc5_ = param1.zpp_inner;
         if(_loc5_._validate != null)
         {
            _loc5_._validate();
         }
         var _loc4_:Number = param1.zpp_inner.x;
         _loc5_ = param1.zpp_inner;
         if(_loc5_._validate != null)
         {
            _loc5_._validate();
         }
         var _loc6_:Number = param1.zpp_inner.y;
         §§push(false);
         if((_loc5_ = _loc2_.zpp_inner)._validate != null)
         {
            _loc5_._validate();
         }
         if(_loc2_.zpp_inner.x == _loc4_)
         {
            §§pop();
            _loc5_ = _loc2_.zpp_inner;
            if(_loc5_._validate != null)
            {
               _loc5_._validate();
            }
            §§push(_loc2_.zpp_inner.y == _loc6_);
         }
         if(!§§pop())
         {
            _loc2_.zpp_inner.x = _loc4_;
            _loc2_.zpp_inner.y = _loc6_;
            _loc5_ = _loc2_.zpp_inner;
            if(_loc5_._invalidate != null)
            {
               _loc5_._invalidate(_loc5_);
            }
         }
         var _loc3_:Vec2 = _loc2_;
         if(param1.zpp_inner.weak)
         {
            _loc5_ = param1.zpp_inner;
            param1.zpp_inner.outer = null;
            param1.zpp_inner = null;
            _loc7_ = param1;
            _loc7_.zpp_pool = ZPP_PubPool.poolVec2;
            ZPP_PubPool.poolVec2 = _loc7_;
            _loc8_ = _loc5_;
            if(_loc8_.outer != null)
            {
               _loc8_.outer.zpp_inner = null;
               _loc8_.outer = null;
            }
            _loc8_._isimmutable = null;
            _loc8_._validate = null;
            _loc8_._invalidate = null;
            _loc8_.next = ZPP_Vec2.zpp_pool;
            ZPP_Vec2.zpp_pool = _loc8_;
            true;
         }
         else
         {
            false;
         }
         _loc3_;
         zpp_inner.zip_dir = true;
         return zpp_inner.direction;
      }
      
      public function get userData() : *
      {
         if(zpp_inner.userData == null)
         {
            zpp_inner.userData = {};
         }
         return zpp_inner.userData;
      }
      
      public function get origin() : Vec2
      {
         return zpp_inner.origin;
      }
      
      public function get maxDistance() : Number
      {
         return zpp_inner.maxdist;
      }
      
      public function get direction() : Vec2
      {
         return zpp_inner.direction;
      }
      
      public function copy() : Ray
      {
         var _loc1_:Ray = new Ray(zpp_inner.origin,zpp_inner.direction);
         _loc1_.zpp_inner.maxdist = zpp_inner.maxdist;
         _loc1_.zpp_inner.maxdist;
         return _loc1_;
      }
      
      public function at(param1:Number, param2:Boolean = false) : Vec2
      {
         var _loc4_:* = null as Vec2;
         var _loc5_:* = null as ZPP_Vec2;
         var _loc7_:Boolean = false;
         zpp_inner.validate_dir();
         _loc4_ = zpp_inner.origin;
         _loc5_ = _loc4_.zpp_inner;
         if(_loc5_._validate != null)
         {
            _loc5_._validate();
         }
         var _loc3_:Number = _loc4_.zpp_inner.x + param1 * zpp_inner.dirx;
         _loc4_ = zpp_inner.origin;
         _loc5_ = _loc4_.zpp_inner;
         if(_loc5_._validate != null)
         {
            _loc5_._validate();
         }
         var _loc6_:Number = _loc4_.zpp_inner.y + param1 * zpp_inner.diry;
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
            _loc7_ = false;
            if(ZPP_Vec2.zpp_pool == null)
            {
               _loc5_ = new ZPP_Vec2();
            }
            else
            {
               _loc5_ = ZPP_Vec2.zpp_pool;
               ZPP_Vec2.zpp_pool = _loc5_.next;
               _loc5_.next = null;
            }
            _loc5_.weak = false;
            _loc5_._immutable = _loc7_;
            _loc5_.x = _loc3_;
            _loc5_.y = _loc6_;
            _loc4_.zpp_inner = _loc5_;
            _loc4_.zpp_inner.outer = _loc4_;
         }
         else
         {
            §§push(false);
            if((_loc5_ = _loc4_.zpp_inner)._validate != null)
            {
               _loc5_._validate();
            }
            if(_loc4_.zpp_inner.x == _loc3_)
            {
               §§pop();
               _loc5_ = _loc4_.zpp_inner;
               if(_loc5_._validate != null)
               {
                  _loc5_._validate();
               }
               §§push(_loc4_.zpp_inner.y == _loc6_);
            }
            if(!§§pop())
            {
               _loc4_.zpp_inner.x = _loc3_;
               _loc4_.zpp_inner.y = _loc6_;
               _loc5_ = _loc4_.zpp_inner;
               if(_loc5_._invalidate != null)
               {
                  _loc5_._invalidate(_loc5_);
               }
            }
            _loc4_;
         }
         _loc4_.zpp_inner.weak = param2;
         return _loc4_;
      }
      
      public function aabb() : AABB
      {
         return zpp_inner.rayAABB().wrapper();
      }
   }
}

