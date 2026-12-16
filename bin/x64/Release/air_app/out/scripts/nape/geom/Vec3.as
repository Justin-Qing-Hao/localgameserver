package nape.geom
{
   import zpp_nape.geom.ZPP_Vec2;
   import zpp_nape.geom.ZPP_Vec3;
   import zpp_nape.util.ZPP_PubPool;
   
   public final class Vec3
   {
      
      public var zpp_pool:Vec3 = null;
      
      public var zpp_inner:ZPP_Vec3 = null;
      
      public function Vec3(param1:Number = 0, param2:Number = 0, param3:Number = 0)
      {
         zpp_inner = new ZPP_Vec3();
         zpp_inner.outer = this;
         zpp_inner.x = param1;
         var _loc4_:ZPP_Vec3 = zpp_inner;
         if(_loc4_._validate != null)
         {
            _loc4_._validate();
         }
         zpp_inner.x;
         zpp_inner.y = param2;
         _loc4_ = zpp_inner;
         if(_loc4_._validate != null)
         {
            _loc4_._validate();
         }
         zpp_inner.y;
         zpp_inner.z = param3;
         _loc4_ = zpp_inner;
         if(_loc4_._validate != null)
         {
            _loc4_._validate();
         }
         zpp_inner.z;
      }
      
      public static function get(param1:Number = 0, param2:Number = 0, param3:Number = 0) : Vec3
      {
         var _loc4_:* = null as Vec3;
         if(ZPP_PubPool.poolVec3 == null)
         {
            _loc4_ = new Vec3();
         }
         else
         {
            _loc4_ = ZPP_PubPool.poolVec3;
            ZPP_PubPool.poolVec3 = _loc4_.zpp_pool;
            _loc4_.zpp_pool = null;
         }
         _loc4_.setxyz(param1,param2,param3);
         _loc4_.zpp_inner.immutable = false;
         _loc4_.zpp_inner._validate = null;
         return _loc4_;
      }
      
      public function xy(param1:Boolean = false) : Vec2
      {
         var _loc5_:* = null as Vec2;
         var _loc6_:Boolean = false;
         var _loc7_:* = null as ZPP_Vec2;
         var _loc3_:ZPP_Vec3 = zpp_inner;
         if(_loc3_._validate != null)
         {
            _loc3_._validate();
         }
         var _loc2_:Number = zpp_inner.x;
         _loc3_ = zpp_inner;
         if(_loc3_._validate != null)
         {
            _loc3_._validate();
         }
         var _loc4_:Number = zpp_inner.y;
         if(ZPP_PubPool.poolVec2 == null)
         {
            _loc5_ = new Vec2();
         }
         else
         {
            _loc5_ = ZPP_PubPool.poolVec2;
            ZPP_PubPool.poolVec2 = _loc5_.zpp_pool;
            _loc5_.zpp_pool = null;
         }
         if(_loc5_.zpp_inner == null)
         {
            _loc6_ = false;
            if(ZPP_Vec2.zpp_pool == null)
            {
               _loc7_ = new ZPP_Vec2();
            }
            else
            {
               _loc7_ = ZPP_Vec2.zpp_pool;
               ZPP_Vec2.zpp_pool = _loc7_.next;
               _loc7_.next = null;
            }
            _loc7_.weak = false;
            _loc7_._immutable = _loc6_;
            _loc7_.x = _loc2_;
            _loc7_.y = _loc4_;
            _loc5_.zpp_inner = _loc7_;
            _loc5_.zpp_inner.outer = _loc5_;
         }
         else
         {
            §§push(false);
            if((_loc7_ = _loc5_.zpp_inner)._validate != null)
            {
               _loc7_._validate();
            }
            if(_loc5_.zpp_inner.x == _loc2_)
            {
               §§pop();
               _loc7_ = _loc5_.zpp_inner;
               if(_loc7_._validate != null)
               {
                  _loc7_._validate();
               }
               §§push(_loc5_.zpp_inner.y == _loc4_);
            }
            if(!§§pop())
            {
               _loc5_.zpp_inner.x = _loc2_;
               _loc5_.zpp_inner.y = _loc4_;
               _loc7_ = _loc5_.zpp_inner;
               if(_loc7_._invalidate != null)
               {
                  _loc7_._invalidate(_loc7_);
               }
            }
            _loc5_;
         }
         _loc5_.zpp_inner.weak = param1;
         return _loc5_;
      }
      
      public function toString() : String
      {
         §§push("{ x: ");
         var _loc1_:ZPP_Vec3 = zpp_inner;
         if(_loc1_._validate != null)
         {
            _loc1_._validate();
         }
         §§push(§§pop() + zpp_inner.x + " y: ");
         _loc1_ = zpp_inner;
         if(_loc1_._validate != null)
         {
            _loc1_._validate();
         }
         §§push(§§pop() + zpp_inner.y + " z: ");
         _loc1_ = zpp_inner;
         if(_loc1_._validate != null)
         {
            _loc1_._validate();
         }
         return §§pop() + zpp_inner.z + " }";
      }
      
      public function setxyz(param1:Number, param2:Number, param3:Number) : Vec3
      {
         zpp_inner.x = param1;
         var _loc4_:ZPP_Vec3 = zpp_inner;
         if(_loc4_._validate != null)
         {
            _loc4_._validate();
         }
         zpp_inner.x;
         zpp_inner.y = param2;
         _loc4_ = zpp_inner;
         if(_loc4_._validate != null)
         {
            _loc4_._validate();
         }
         zpp_inner.y;
         zpp_inner.z = param3;
         _loc4_ = zpp_inner;
         if(_loc4_._validate != null)
         {
            _loc4_._validate();
         }
         zpp_inner.z;
         return this;
      }
      
      public function set z(param1:Number) : Number
      {
         zpp_inner.z = param1;
         var _loc2_:ZPP_Vec3 = zpp_inner;
         if(_loc2_._validate != null)
         {
            _loc2_._validate();
         }
         return zpp_inner.z;
      }
      
      public function set y(param1:Number) : Number
      {
         zpp_inner.y = param1;
         var _loc2_:ZPP_Vec3 = zpp_inner;
         if(_loc2_._validate != null)
         {
            _loc2_._validate();
         }
         return zpp_inner.y;
      }
      
      public function set x(param1:Number) : Number
      {
         zpp_inner.x = param1;
         var _loc2_:ZPP_Vec3 = zpp_inner;
         if(_loc2_._validate != null)
         {
            _loc2_._validate();
         }
         return zpp_inner.x;
      }
      
      public function set length(param1:Number) : Number
      {
         §§push(param1);
         §§push(Math);
         var _loc3_:ZPP_Vec3 = zpp_inner;
         if(_loc3_._validate != null)
         {
            _loc3_._validate();
         }
         §§push(zpp_inner.x);
         _loc3_ = zpp_inner;
         if(_loc3_._validate != null)
         {
            _loc3_._validate();
         }
         §§push(§§pop() * zpp_inner.x);
         _loc3_ = zpp_inner;
         if(_loc3_._validate != null)
         {
            _loc3_._validate();
         }
         §§push(zpp_inner.y);
         _loc3_ = zpp_inner;
         if(_loc3_._validate != null)
         {
            _loc3_._validate();
         }
         §§push(§§pop() + §§pop() * zpp_inner.y);
         _loc3_ = zpp_inner;
         if(_loc3_._validate != null)
         {
            _loc3_._validate();
         }
         §§push(zpp_inner.z);
         _loc3_ = zpp_inner;
         if(_loc3_._validate != null)
         {
            _loc3_._validate();
         }
         var _loc2_:Number = §§pop() / Number(§§pop().sqrt(§§pop() + §§pop() * zpp_inner.z));
         var _loc4_:Number = _loc2_;
         var _loc5_:Vec3 = this;
         _loc3_ = _loc5_.zpp_inner;
         if(_loc3_._validate != null)
         {
            _loc3_._validate();
         }
         var _loc6_:Number = _loc5_.zpp_inner.x * _loc4_;
         _loc5_.zpp_inner.x = _loc6_;
         _loc3_ = _loc5_.zpp_inner;
         if(_loc3_._validate != null)
         {
            _loc3_._validate();
         }
         _loc5_.zpp_inner.x;
         _loc5_ = this;
         _loc3_ = _loc5_.zpp_inner;
         if(_loc3_._validate != null)
         {
            _loc3_._validate();
         }
         _loc6_ = _loc5_.zpp_inner.y * _loc4_;
         _loc5_.zpp_inner.y = _loc6_;
         _loc3_ = _loc5_.zpp_inner;
         if(_loc3_._validate != null)
         {
            _loc3_._validate();
         }
         _loc5_.zpp_inner.y;
         _loc5_ = this;
         _loc3_ = _loc5_.zpp_inner;
         if(_loc3_._validate != null)
         {
            _loc3_._validate();
         }
         _loc4_ = _loc5_.zpp_inner.z * _loc2_;
         _loc5_.zpp_inner.z = _loc4_;
         _loc3_ = _loc5_.zpp_inner;
         if(_loc3_._validate != null)
         {
            _loc3_._validate();
         }
         _loc5_.zpp_inner.z;
         §§push(Math);
         _loc3_ = zpp_inner;
         if(_loc3_._validate != null)
         {
            _loc3_._validate();
         }
         §§push(zpp_inner.x);
         _loc3_ = zpp_inner;
         if(_loc3_._validate != null)
         {
            _loc3_._validate();
         }
         §§push(§§pop() * zpp_inner.x);
         _loc3_ = zpp_inner;
         if(_loc3_._validate != null)
         {
            _loc3_._validate();
         }
         §§push(zpp_inner.y);
         _loc3_ = zpp_inner;
         if(_loc3_._validate != null)
         {
            _loc3_._validate();
         }
         §§push(§§pop() + §§pop() * zpp_inner.y);
         _loc3_ = zpp_inner;
         if(_loc3_._validate != null)
         {
            _loc3_._validate();
         }
         §§push(zpp_inner.z);
         _loc3_ = zpp_inner;
         if(_loc3_._validate != null)
         {
            _loc3_._validate();
         }
         return Number(§§pop().sqrt(§§pop() + §§pop() * zpp_inner.z));
      }
      
      public function set(param1:Vec3) : Vec3
      {
         §§push(§§findproperty(setxyz));
         var _loc2_:ZPP_Vec3 = param1.zpp_inner;
         if(_loc2_._validate != null)
         {
            _loc2_._validate();
         }
         §§push(param1.zpp_inner.x);
         _loc2_ = param1.zpp_inner;
         if(_loc2_._validate != null)
         {
            _loc2_._validate();
         }
         §§push(param1.zpp_inner.y);
         _loc2_ = param1.zpp_inner;
         if(_loc2_._validate != null)
         {
            _loc2_._validate();
         }
         return §§pop().setxyz(§§pop(),§§pop(),param1.zpp_inner.z);
      }
      
      public function lsq() : Number
      {
         var _loc1_:ZPP_Vec3 = zpp_inner;
         if(_loc1_._validate != null)
         {
            _loc1_._validate();
         }
         §§push(zpp_inner.x);
         _loc1_ = zpp_inner;
         if(_loc1_._validate != null)
         {
            _loc1_._validate();
         }
         §§push(§§pop() * zpp_inner.x);
         _loc1_ = zpp_inner;
         if(_loc1_._validate != null)
         {
            _loc1_._validate();
         }
         §§push(zpp_inner.y);
         _loc1_ = zpp_inner;
         if(_loc1_._validate != null)
         {
            _loc1_._validate();
         }
         §§push(§§pop() + §§pop() * zpp_inner.y);
         _loc1_ = zpp_inner;
         if(_loc1_._validate != null)
         {
            _loc1_._validate();
         }
         §§push(zpp_inner.z);
         _loc1_ = zpp_inner;
         if(_loc1_._validate != null)
         {
            _loc1_._validate();
         }
         return §§pop() + §§pop() * zpp_inner.z;
      }
      
      public function get z() : Number
      {
         var _loc1_:ZPP_Vec3 = zpp_inner;
         if(_loc1_._validate != null)
         {
            _loc1_._validate();
         }
         return zpp_inner.z;
      }
      
      public function get y() : Number
      {
         var _loc1_:ZPP_Vec3 = zpp_inner;
         if(_loc1_._validate != null)
         {
            _loc1_._validate();
         }
         return zpp_inner.y;
      }
      
      public function get x() : Number
      {
         var _loc1_:ZPP_Vec3 = zpp_inner;
         if(_loc1_._validate != null)
         {
            _loc1_._validate();
         }
         return zpp_inner.x;
      }
      
      public function get length() : Number
      {
         §§push(Math);
         var _loc1_:ZPP_Vec3 = zpp_inner;
         if(_loc1_._validate != null)
         {
            _loc1_._validate();
         }
         §§push(zpp_inner.x);
         _loc1_ = zpp_inner;
         if(_loc1_._validate != null)
         {
            _loc1_._validate();
         }
         §§push(§§pop() * zpp_inner.x);
         _loc1_ = zpp_inner;
         if(_loc1_._validate != null)
         {
            _loc1_._validate();
         }
         §§push(zpp_inner.y);
         _loc1_ = zpp_inner;
         if(_loc1_._validate != null)
         {
            _loc1_._validate();
         }
         §§push(§§pop() + §§pop() * zpp_inner.y);
         _loc1_ = zpp_inner;
         if(_loc1_._validate != null)
         {
            _loc1_._validate();
         }
         §§push(zpp_inner.z);
         _loc1_ = zpp_inner;
         if(_loc1_._validate != null)
         {
            _loc1_._validate();
         }
         return Number(§§pop().sqrt(§§pop() + §§pop() * zpp_inner.z));
      }
      
      public function dispose() : void
      {
         var _loc1_:Vec3 = this;
         _loc1_.zpp_pool = ZPP_PubPool.poolVec3;
         ZPP_PubPool.poolVec3 = _loc1_;
      }
   }
}

