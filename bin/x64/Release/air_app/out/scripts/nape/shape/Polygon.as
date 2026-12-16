package nape.shape
{
   import nape.dynamics.InteractionFilter;
   import nape.geom.GeomPoly;
   import nape.geom.Vec2;
   import nape.geom.Vec2Iterator;
   import nape.geom.Vec2List;
   import nape.phys.Material;
   import zpp_nape.ZPP_Const;
   import zpp_nape.callbacks.ZPP_CbType;
   import zpp_nape.dynamics.ZPP_InteractionFilter;
   import zpp_nape.geom.ZPP_GeomVert;
   import zpp_nape.geom.ZPP_Vec2;
   import zpp_nape.phys.ZPP_Material;
   import zpp_nape.shape.ZPP_Polygon;
   import zpp_nape.util.ZNPList_ZPP_Vec2;
   import zpp_nape.util.ZNPNode_ZPP_Vec2;
   import zpp_nape.util.ZPP_PubPool;
   
   public final class Polygon extends Shape
   {
      
      public var zpp_inner_zn:ZPP_Polygon = null;
      
      public function Polygon(param1:*, param2:Material = undefined, param3:InteractionFilter = undefined)
      {
         var _loc4_:* = null as Array;
         var _loc5_:int = 0;
         var _loc6_:* = null;
         var _loc7_:* = null as Vec2;
         var _loc8_:Boolean = false;
         var _loc9_:Number = NaN;
         var _loc10_:* = null as ZPP_Vec2;
         var _loc11_:Number = NaN;
         var _loc12_:* = null as Vec2;
         var _loc13_:Boolean = false;
         var _loc14_:* = null as Vector.<Vec2>;
         var _loc15_:* = null as Vec2;
         var _loc16_:* = null as Vec2List;
         var _loc17_:* = null as Vec2Iterator;
         var _loc18_:* = null as GeomPoly;
         var _loc19_:* = null as ZPP_GeomVert;
         var _loc20_:* = null as ZPP_GeomVert;
         var _loc21_:* = null as ZPP_Vec2;
         var _loc22_:* = null as ZNPList_ZPP_Vec2;
         var _loc23_:* = null as ZNPNode_ZPP_Vec2;
         var _loc24_:* = null as ZNPNode_ZPP_Vec2;
         var _loc25_:* = null as ZPP_Vec2;
         super();
         zpp_inner_zn = new ZPP_Polygon();
         zpp_inner_zn.outer = this;
         zpp_inner_zn.outer_zn = this;
         zpp_inner = zpp_inner_zn;
         zpp_inner_i = zpp_inner;
         zpp_inner_i.outer_i = this;
         if(param1 is Array)
         {
            _loc4_ = param1;
            _loc5_ = 0;
            while(_loc5_ < int(_loc4_.length))
            {
               _loc6_ = _loc4_[_loc5_];
               _loc5_++;
               _loc7_ = _loc6_;
               if(zpp_inner_zn.wrap_lverts == null)
               {
                  zpp_inner_zn.getlverts();
               }
               §§push(zpp_inner_zn.wrap_lverts);
               _loc8_ = false;
               _loc10_ = _loc7_.zpp_inner;
               if(_loc10_._validate != null)
               {
                  _loc10_._validate();
               }
               _loc9_ = _loc7_.zpp_inner.x;
               _loc10_ = _loc7_.zpp_inner;
               if(_loc10_._validate != null)
               {
                  _loc10_._validate();
               }
               _loc11_ = _loc7_.zpp_inner.y;
               if(ZPP_PubPool.poolVec2 == null)
               {
                  _loc12_ = new Vec2();
               }
               else
               {
                  _loc12_ = ZPP_PubPool.poolVec2;
                  ZPP_PubPool.poolVec2 = _loc12_.zpp_pool;
                  _loc12_.zpp_pool = null;
               }
               if(_loc12_.zpp_inner == null)
               {
                  _loc13_ = false;
                  if(ZPP_Vec2.zpp_pool == null)
                  {
                     _loc10_ = new ZPP_Vec2();
                  }
                  else
                  {
                     _loc10_ = ZPP_Vec2.zpp_pool;
                     ZPP_Vec2.zpp_pool = _loc10_.next;
                     _loc10_.next = null;
                  }
                  _loc10_.weak = false;
                  _loc10_._immutable = _loc13_;
                  _loc10_.x = _loc9_;
                  _loc10_.y = _loc11_;
                  _loc12_.zpp_inner = _loc10_;
                  _loc12_.zpp_inner.outer = _loc12_;
               }
               else
               {
                  §§push(false);
                  if((_loc10_ = _loc12_.zpp_inner)._validate != null)
                  {
                     _loc10_._validate();
                  }
                  if(_loc12_.zpp_inner.x == _loc9_)
                  {
                     §§pop();
                     _loc10_ = _loc12_.zpp_inner;
                     if(_loc10_._validate != null)
                     {
                        _loc10_._validate();
                     }
                     §§push(_loc12_.zpp_inner.y == _loc11_);
                  }
                  if(!§§pop())
                  {
                     _loc12_.zpp_inner.x = _loc9_;
                     _loc12_.zpp_inner.y = _loc11_;
                     _loc10_ = _loc12_.zpp_inner;
                     if(_loc10_._invalidate != null)
                     {
                        _loc10_._invalidate(_loc10_);
                     }
                  }
                  _loc12_;
               }
               _loc12_.zpp_inner.weak = _loc8_;
               §§pop().push(_loc12_);
            }
         }
         else if(param1 is ZPP_Const.vec2vector)
         {
            _loc14_ = param1;
            _loc5_ = 0;
            while(_loc5_ < int(_loc14_.length))
            {
               _loc7_ = _loc14_[_loc5_];
               _loc5_++;
               _loc12_ = _loc7_;
               if(zpp_inner_zn.wrap_lverts == null)
               {
                  zpp_inner_zn.getlverts();
               }
               §§push(zpp_inner_zn.wrap_lverts);
               _loc8_ = false;
               _loc10_ = _loc12_.zpp_inner;
               if(_loc10_._validate != null)
               {
                  _loc10_._validate();
               }
               _loc9_ = _loc12_.zpp_inner.x;
               _loc10_ = _loc12_.zpp_inner;
               if(_loc10_._validate != null)
               {
                  _loc10_._validate();
               }
               _loc11_ = _loc12_.zpp_inner.y;
               if(ZPP_PubPool.poolVec2 == null)
               {
                  _loc15_ = new Vec2();
               }
               else
               {
                  _loc15_ = ZPP_PubPool.poolVec2;
                  ZPP_PubPool.poolVec2 = _loc15_.zpp_pool;
                  _loc15_.zpp_pool = null;
               }
               if(_loc15_.zpp_inner == null)
               {
                  _loc13_ = false;
                  if(ZPP_Vec2.zpp_pool == null)
                  {
                     _loc10_ = new ZPP_Vec2();
                  }
                  else
                  {
                     _loc10_ = ZPP_Vec2.zpp_pool;
                     ZPP_Vec2.zpp_pool = _loc10_.next;
                     _loc10_.next = null;
                  }
                  _loc10_.weak = false;
                  _loc10_._immutable = _loc13_;
                  _loc10_.x = _loc9_;
                  _loc10_.y = _loc11_;
                  _loc15_.zpp_inner = _loc10_;
                  _loc15_.zpp_inner.outer = _loc15_;
               }
               else
               {
                  §§push(false);
                  if((_loc10_ = _loc15_.zpp_inner)._validate != null)
                  {
                     _loc10_._validate();
                  }
                  if(_loc15_.zpp_inner.x == _loc9_)
                  {
                     §§pop();
                     _loc10_ = _loc15_.zpp_inner;
                     if(_loc10_._validate != null)
                     {
                        _loc10_._validate();
                     }
                     §§push(_loc15_.zpp_inner.y == _loc11_);
                  }
                  if(!§§pop())
                  {
                     _loc15_.zpp_inner.x = _loc9_;
                     _loc15_.zpp_inner.y = _loc11_;
                     _loc10_ = _loc15_.zpp_inner;
                     if(_loc10_._invalidate != null)
                     {
                        _loc10_._invalidate(_loc10_);
                     }
                  }
                  _loc15_;
               }
               _loc15_.zpp_inner.weak = _loc8_;
               §§pop().push(_loc15_);
            }
         }
         else if(param1 is Vec2List)
         {
            _loc16_ = param1;
            _loc17_ = _loc16_.iterator();
            while(true)
            {
               _loc17_.zpp_inner.zpp_inner.valmod();
               _loc5_ = _loc17_.zpp_inner.zpp_gl();
               _loc17_.zpp_critical = true;
               if(!(_loc17_.zpp_i < _loc5_ ? true : (_loc17_.zpp_next = Vec2Iterator.zpp_pool,Vec2Iterator.zpp_pool = _loc17_,_loc17_.zpp_inner = null,false)))
               {
                  break;
               }
               _loc17_.zpp_critical = false;
               var _temp_13:* = _loc17_.zpp_inner;
               _loc17_.zpp_i = int((_loc5_ = _loc17_.zpp_i) + 1);
               _loc7_ = _temp_13.at(_loc5_);
               if(zpp_inner_zn.wrap_lverts == null)
               {
                  zpp_inner_zn.getlverts();
               }
               §§push(zpp_inner_zn.wrap_lverts);
               _loc8_ = false;
               _loc10_ = _loc7_.zpp_inner;
               if(_loc10_._validate != null)
               {
                  _loc10_._validate();
               }
               _loc9_ = _loc7_.zpp_inner.x;
               _loc10_ = _loc7_.zpp_inner;
               if(_loc10_._validate != null)
               {
                  _loc10_._validate();
               }
               _loc11_ = _loc7_.zpp_inner.y;
               if(ZPP_PubPool.poolVec2 == null)
               {
                  _loc12_ = new Vec2();
               }
               else
               {
                  _loc12_ = ZPP_PubPool.poolVec2;
                  ZPP_PubPool.poolVec2 = _loc12_.zpp_pool;
                  _loc12_.zpp_pool = null;
               }
               if(_loc12_.zpp_inner == null)
               {
                  _loc13_ = false;
                  if(ZPP_Vec2.zpp_pool == null)
                  {
                     _loc10_ = new ZPP_Vec2();
                  }
                  else
                  {
                     _loc10_ = ZPP_Vec2.zpp_pool;
                     ZPP_Vec2.zpp_pool = _loc10_.next;
                     _loc10_.next = null;
                  }
                  _loc10_.weak = false;
                  _loc10_._immutable = _loc13_;
                  _loc10_.x = _loc9_;
                  _loc10_.y = _loc11_;
                  _loc12_.zpp_inner = _loc10_;
                  _loc12_.zpp_inner.outer = _loc12_;
               }
               else
               {
                  §§push(false);
                  if((_loc10_ = _loc12_.zpp_inner)._validate != null)
                  {
                     _loc10_._validate();
                  }
                  if(_loc12_.zpp_inner.x == _loc9_)
                  {
                     §§pop();
                     _loc10_ = _loc12_.zpp_inner;
                     if(_loc10_._validate != null)
                     {
                        _loc10_._validate();
                     }
                     §§push(_loc12_.zpp_inner.y == _loc11_);
                  }
                  if(!§§pop())
                  {
                     _loc12_.zpp_inner.x = _loc9_;
                     _loc12_.zpp_inner.y = _loc11_;
                     _loc10_ = _loc12_.zpp_inner;
                     if(_loc10_._invalidate != null)
                     {
                        _loc10_._invalidate(_loc10_);
                     }
                  }
                  _loc12_;
               }
               _loc12_.zpp_inner.weak = _loc8_;
               §§pop().push(_loc12_);
            }
         }
         else if(param1 is GeomPoly)
         {
            _loc18_ = param1;
            _loc19_ = _loc18_.zpp_inner.vertices;
            if(_loc19_ != null)
            {
               _loc20_ = _loc19_;
               do
               {
                  _loc9_ = _loc20_.x;
                  _loc11_ = _loc20_.y;
                  _loc8_ = false;
                  if(ZPP_PubPool.poolVec2 == null)
                  {
                     _loc12_ = new Vec2();
                  }
                  else
                  {
                     _loc12_ = ZPP_PubPool.poolVec2;
                     ZPP_PubPool.poolVec2 = _loc12_.zpp_pool;
                     _loc12_.zpp_pool = null;
                  }
                  if(_loc12_.zpp_inner == null)
                  {
                     _loc13_ = false;
                     if(ZPP_Vec2.zpp_pool == null)
                     {
                        _loc10_ = new ZPP_Vec2();
                     }
                     else
                     {
                        _loc10_ = ZPP_Vec2.zpp_pool;
                        ZPP_Vec2.zpp_pool = _loc10_.next;
                        _loc10_.next = null;
                     }
                     _loc10_.weak = false;
                     _loc10_._immutable = _loc13_;
                     _loc10_.x = _loc9_;
                     _loc10_.y = _loc11_;
                     _loc12_.zpp_inner = _loc10_;
                     _loc12_.zpp_inner.outer = _loc12_;
                  }
                  else
                  {
                     §§push(false);
                     if((_loc10_ = _loc12_.zpp_inner)._validate != null)
                     {
                        _loc10_._validate();
                     }
                     if(_loc12_.zpp_inner.x == _loc9_)
                     {
                        §§pop();
                        _loc10_ = _loc12_.zpp_inner;
                        if(_loc10_._validate != null)
                        {
                           _loc10_._validate();
                        }
                        §§push(_loc12_.zpp_inner.y == _loc11_);
                     }
                     if(!§§pop())
                     {
                        _loc12_.zpp_inner.x = _loc9_;
                        _loc12_.zpp_inner.y = _loc11_;
                        _loc10_ = _loc12_.zpp_inner;
                        if(_loc10_._invalidate != null)
                        {
                           _loc10_._invalidate(_loc10_);
                        }
                     }
                     _loc12_;
                  }
                  _loc12_.zpp_inner.weak = _loc8_;
                  _loc7_ = _loc12_;
                  _loc20_ = _loc20_.next;
                  if(zpp_inner_zn.wrap_lverts == null)
                  {
                     zpp_inner_zn.getlverts();
                  }
                  §§push(zpp_inner_zn.wrap_lverts);
                  _loc8_ = false;
                  _loc10_ = _loc7_.zpp_inner;
                  if(_loc10_._validate != null)
                  {
                     _loc10_._validate();
                  }
                  _loc9_ = _loc7_.zpp_inner.x;
                  _loc10_ = _loc7_.zpp_inner;
                  if(_loc10_._validate != null)
                  {
                     _loc10_._validate();
                  }
                  _loc11_ = _loc7_.zpp_inner.y;
                  if(ZPP_PubPool.poolVec2 == null)
                  {
                     _loc12_ = new Vec2();
                  }
                  else
                  {
                     _loc12_ = ZPP_PubPool.poolVec2;
                     ZPP_PubPool.poolVec2 = _loc12_.zpp_pool;
                     _loc12_.zpp_pool = null;
                  }
                  if(_loc12_.zpp_inner == null)
                  {
                     _loc13_ = false;
                     if(ZPP_Vec2.zpp_pool == null)
                     {
                        _loc10_ = new ZPP_Vec2();
                     }
                     else
                     {
                        _loc10_ = ZPP_Vec2.zpp_pool;
                        ZPP_Vec2.zpp_pool = _loc10_.next;
                        _loc10_.next = null;
                     }
                     _loc10_.weak = false;
                     _loc10_._immutable = _loc13_;
                     _loc10_.x = _loc9_;
                     _loc10_.y = _loc11_;
                     _loc12_.zpp_inner = _loc10_;
                     _loc12_.zpp_inner.outer = _loc12_;
                  }
                  else
                  {
                     §§push(false);
                     if((_loc10_ = _loc12_.zpp_inner)._validate != null)
                     {
                        _loc10_._validate();
                     }
                     if(_loc12_.zpp_inner.x == _loc9_)
                     {
                        §§pop();
                        _loc10_ = _loc12_.zpp_inner;
                        if(_loc10_._validate != null)
                        {
                           _loc10_._validate();
                        }
                        §§push(_loc12_.zpp_inner.y == _loc11_);
                     }
                     if(!§§pop())
                     {
                        _loc12_.zpp_inner.x = _loc9_;
                        _loc12_.zpp_inner.y = _loc11_;
                        _loc10_ = _loc12_.zpp_inner;
                        if(_loc10_._invalidate != null)
                        {
                           _loc10_._invalidate(_loc10_);
                        }
                     }
                     _loc12_;
                  }
                  _loc12_.zpp_inner.weak = _loc8_;
                  §§pop().push(_loc12_);
                  _loc10_ = _loc7_.zpp_inner;
                  _loc7_.zpp_inner.outer = null;
                  _loc7_.zpp_inner = null;
                  _loc12_ = _loc7_;
                  _loc12_.zpp_pool = ZPP_PubPool.poolVec2;
                  ZPP_PubPool.poolVec2 = _loc12_;
                  _loc21_ = _loc10_;
                  if(_loc21_.outer != null)
                  {
                     _loc21_.outer.zpp_inner = null;
                     _loc21_.outer = null;
                  }
                  _loc21_._isimmutable = null;
                  _loc21_._validate = null;
                  _loc21_._invalidate = null;
                  _loc21_.next = ZPP_Vec2.zpp_pool;
                  ZPP_Vec2.zpp_pool = _loc21_;
               }
               while(_loc20_ != _loc19_);
            }
         }
         if(param1 is Array)
         {
            _loc4_ = param1;
            _loc5_ = 0;
            while(_loc5_ < int(_loc4_.length))
            {
               _loc7_ = _loc4_[_loc5_];
               if(_loc7_.zpp_inner.weak)
               {
                  _loc10_ = _loc7_.zpp_inner;
                  _loc7_.zpp_inner.outer = null;
                  _loc7_.zpp_inner = null;
                  _loc12_ = _loc7_;
                  _loc12_.zpp_pool = ZPP_PubPool.poolVec2;
                  ZPP_PubPool.poolVec2 = _loc12_;
                  _loc21_ = _loc10_;
                  if(_loc21_.outer != null)
                  {
                     _loc21_.outer.zpp_inner = null;
                     _loc21_.outer = null;
                  }
                  _loc21_._isimmutable = null;
                  _loc21_._validate = null;
                  _loc21_._invalidate = null;
                  _loc21_.next = ZPP_Vec2.zpp_pool;
                  ZPP_Vec2.zpp_pool = _loc21_;
                  §§push(true);
               }
               else
               {
                  §§push(false);
               }
               if(§§pop())
               {
                  _loc4_.splice(_loc5_,1);
               }
               else
               {
                  _loc5_++;
               }
            }
         }
         else if(param1 is ZPP_Const.vec2vector)
         {
            _loc14_ = param1;
            if(!_loc14_.fixed)
            {
               _loc5_ = 0;
               while(_loc5_ < int(_loc14_.length))
               {
                  _loc7_ = _loc14_[_loc5_];
                  if(_loc7_.zpp_inner.weak)
                  {
                     _loc10_ = _loc7_.zpp_inner;
                     _loc7_.zpp_inner.outer = null;
                     _loc7_.zpp_inner = null;
                     _loc12_ = _loc7_;
                     _loc12_.zpp_pool = ZPP_PubPool.poolVec2;
                     ZPP_PubPool.poolVec2 = _loc12_;
                     _loc21_ = _loc10_;
                     if(_loc21_.outer != null)
                     {
                        _loc21_.outer.zpp_inner = null;
                        _loc21_.outer = null;
                     }
                     _loc21_._isimmutable = null;
                     _loc21_._validate = null;
                     _loc21_._invalidate = null;
                     _loc21_.next = ZPP_Vec2.zpp_pool;
                     ZPP_Vec2.zpp_pool = _loc21_;
                     §§push(true);
                  }
                  else
                  {
                     §§push(false);
                  }
                  if(§§pop())
                  {
                     _loc14_.splice(_loc5_,1);
                  }
                  else
                  {
                     _loc5_++;
                  }
               }
            }
         }
         else if(param1 is Vec2List)
         {
            _loc16_ = param1;
            if(_loc16_.zpp_inner._validate != null)
            {
               _loc16_.zpp_inner._validate();
            }
            _loc22_ = _loc16_.zpp_inner.inner;
            _loc23_ = null;
            _loc24_ = _loc22_.head;
            while(_loc24_ != null)
            {
               _loc10_ = _loc24_.elt;
               if(_loc10_.outer.zpp_inner.weak)
               {
                  _loc24_ = _loc22_.erase(_loc23_);
                  if(_loc10_.outer.zpp_inner.weak)
                  {
                     _loc7_ = _loc10_.outer;
                     _loc21_ = _loc7_.zpp_inner;
                     _loc7_.zpp_inner.outer = null;
                     _loc7_.zpp_inner = null;
                     _loc12_ = _loc7_;
                     _loc12_.zpp_pool = ZPP_PubPool.poolVec2;
                     ZPP_PubPool.poolVec2 = _loc12_;
                     _loc25_ = _loc21_;
                     if(_loc25_.outer != null)
                     {
                        _loc25_.outer.zpp_inner = null;
                        _loc25_.outer = null;
                     }
                     _loc25_._isimmutable = null;
                     _loc25_._validate = null;
                     _loc25_._invalidate = null;
                     _loc25_.next = ZPP_Vec2.zpp_pool;
                     ZPP_Vec2.zpp_pool = _loc25_;
                     true;
                  }
                  else
                  {
                     false;
                  }
               }
               else
               {
                  _loc23_ = _loc24_;
                  _loc24_ = _loc24_.next;
               }
            }
         }
         if(param2 == null)
         {
            if(ZPP_Material.zpp_pool == null)
            {
               zpp_inner.material = new ZPP_Material();
            }
            else
            {
               zpp_inner.material = ZPP_Material.zpp_pool;
               ZPP_Material.zpp_pool = zpp_inner.material.next;
               zpp_inner.material.next = null;
            }
            null;
         }
         else
         {
            zpp_inner.immutable_midstep("Shape::material");
            zpp_inner.setMaterial(param2.zpp_inner);
            zpp_inner.material.wrapper();
         }
         if(param3 == null)
         {
            if(ZPP_InteractionFilter.zpp_pool == null)
            {
               zpp_inner.filter = new ZPP_InteractionFilter();
            }
            else
            {
               zpp_inner.filter = ZPP_InteractionFilter.zpp_pool;
               ZPP_InteractionFilter.zpp_pool = zpp_inner.filter.next;
               zpp_inner.filter.next = null;
            }
            null;
         }
         else
         {
            zpp_inner.immutable_midstep("Shape::filter");
            zpp_inner.setFilter(param3.zpp_inner);
            zpp_inner.filter.wrapper();
         }
         zpp_inner_i.insert_cbtype(ZPP_CbType.ANY_SHAPE.zpp_inner);
      }
      
      public static function rect(param1:Number, param2:Number, param3:Number, param4:Number, param5:Boolean = false) : Array
      {
         var _loc6_:* = null as Vec2;
         var _loc7_:Boolean = false;
         var _loc8_:* = null as ZPP_Vec2;
         if(ZPP_PubPool.poolVec2 == null)
         {
            _loc6_ = new Vec2();
         }
         else
         {
            _loc6_ = ZPP_PubPool.poolVec2;
            ZPP_PubPool.poolVec2 = _loc6_.zpp_pool;
            _loc6_.zpp_pool = null;
         }
         if(_loc6_.zpp_inner == null)
         {
            _loc7_ = false;
            if(ZPP_Vec2.zpp_pool == null)
            {
               _loc8_ = new ZPP_Vec2();
            }
            else
            {
               _loc8_ = ZPP_Vec2.zpp_pool;
               ZPP_Vec2.zpp_pool = _loc8_.next;
               _loc8_.next = null;
            }
            _loc8_.weak = false;
            _loc8_._immutable = _loc7_;
            _loc8_.x = param1;
            _loc8_.y = param2;
            _loc6_.zpp_inner = _loc8_;
            _loc6_.zpp_inner.outer = _loc6_;
         }
         else
         {
            §§push(false);
            if((_loc8_ = _loc6_.zpp_inner)._validate != null)
            {
               _loc8_._validate();
            }
            if(_loc6_.zpp_inner.x == param1)
            {
               §§pop();
               _loc8_ = _loc6_.zpp_inner;
               if(_loc8_._validate != null)
               {
                  _loc8_._validate();
               }
               §§push(_loc6_.zpp_inner.y == param2);
            }
            if(!§§pop())
            {
               _loc6_.zpp_inner.x = param1;
               _loc6_.zpp_inner.y = param2;
               _loc8_ = _loc6_.zpp_inner;
               if(_loc8_._invalidate != null)
               {
                  _loc8_._invalidate(_loc8_);
               }
            }
            _loc6_;
         }
         _loc6_.zpp_inner.weak = param5;
         §§push(_loc6_);
         var _loc9_:Number = param1 + param3;
         if(ZPP_PubPool.poolVec2 == null)
         {
            _loc6_ = new Vec2();
         }
         else
         {
            _loc6_ = ZPP_PubPool.poolVec2;
            ZPP_PubPool.poolVec2 = _loc6_.zpp_pool;
            _loc6_.zpp_pool = null;
         }
         if(_loc6_.zpp_inner == null)
         {
            _loc7_ = false;
            if(ZPP_Vec2.zpp_pool == null)
            {
               _loc8_ = new ZPP_Vec2();
            }
            else
            {
               _loc8_ = ZPP_Vec2.zpp_pool;
               ZPP_Vec2.zpp_pool = _loc8_.next;
               _loc8_.next = null;
            }
            _loc8_.weak = false;
            _loc8_._immutable = _loc7_;
            _loc8_.x = _loc9_;
            _loc8_.y = param2;
            _loc6_.zpp_inner = _loc8_;
            _loc6_.zpp_inner.outer = _loc6_;
         }
         else
         {
            §§push(false);
            if((_loc8_ = _loc6_.zpp_inner)._validate != null)
            {
               _loc8_._validate();
            }
            if(_loc6_.zpp_inner.x == _loc9_)
            {
               §§pop();
               _loc8_ = _loc6_.zpp_inner;
               if(_loc8_._validate != null)
               {
                  _loc8_._validate();
               }
               §§push(_loc6_.zpp_inner.y == param2);
            }
            if(!§§pop())
            {
               _loc6_.zpp_inner.x = _loc9_;
               _loc6_.zpp_inner.y = param2;
               _loc8_ = _loc6_.zpp_inner;
               if(_loc8_._invalidate != null)
               {
                  _loc8_._invalidate(_loc8_);
               }
            }
            _loc6_;
         }
         _loc6_.zpp_inner.weak = param5;
         §§push(_loc6_);
         _loc9_ = param1 + param3;
         var _loc10_:Number = param2 + param4;
         if(ZPP_PubPool.poolVec2 == null)
         {
            _loc6_ = new Vec2();
         }
         else
         {
            _loc6_ = ZPP_PubPool.poolVec2;
            ZPP_PubPool.poolVec2 = _loc6_.zpp_pool;
            _loc6_.zpp_pool = null;
         }
         if(_loc6_.zpp_inner == null)
         {
            _loc7_ = false;
            if(ZPP_Vec2.zpp_pool == null)
            {
               _loc8_ = new ZPP_Vec2();
            }
            else
            {
               _loc8_ = ZPP_Vec2.zpp_pool;
               ZPP_Vec2.zpp_pool = _loc8_.next;
               _loc8_.next = null;
            }
            _loc8_.weak = false;
            _loc8_._immutable = _loc7_;
            _loc8_.x = _loc9_;
            _loc8_.y = _loc10_;
            _loc6_.zpp_inner = _loc8_;
            _loc6_.zpp_inner.outer = _loc6_;
         }
         else
         {
            §§push(false);
            if((_loc8_ = _loc6_.zpp_inner)._validate != null)
            {
               _loc8_._validate();
            }
            if(_loc6_.zpp_inner.x == _loc9_)
            {
               §§pop();
               _loc8_ = _loc6_.zpp_inner;
               if(_loc8_._validate != null)
               {
                  _loc8_._validate();
               }
               §§push(_loc6_.zpp_inner.y == _loc10_);
            }
            if(!§§pop())
            {
               _loc6_.zpp_inner.x = _loc9_;
               _loc6_.zpp_inner.y = _loc10_;
               _loc8_ = _loc6_.zpp_inner;
               if(_loc8_._invalidate != null)
               {
                  _loc8_._invalidate(_loc8_);
               }
            }
            _loc6_;
         }
         _loc6_.zpp_inner.weak = param5;
         §§push(_loc6_);
         _loc9_ = param2 + param4;
         if(ZPP_PubPool.poolVec2 == null)
         {
            _loc6_ = new Vec2();
         }
         else
         {
            _loc6_ = ZPP_PubPool.poolVec2;
            ZPP_PubPool.poolVec2 = _loc6_.zpp_pool;
            _loc6_.zpp_pool = null;
         }
         if(_loc6_.zpp_inner == null)
         {
            _loc7_ = false;
            if(ZPP_Vec2.zpp_pool == null)
            {
               _loc8_ = new ZPP_Vec2();
            }
            else
            {
               _loc8_ = ZPP_Vec2.zpp_pool;
               ZPP_Vec2.zpp_pool = _loc8_.next;
               _loc8_.next = null;
            }
            _loc8_.weak = false;
            _loc8_._immutable = _loc7_;
            _loc8_.x = param1;
            _loc8_.y = _loc9_;
            _loc6_.zpp_inner = _loc8_;
            _loc6_.zpp_inner.outer = _loc6_;
         }
         else
         {
            §§push(false);
            if((_loc8_ = _loc6_.zpp_inner)._validate != null)
            {
               _loc8_._validate();
            }
            if(_loc6_.zpp_inner.x == param1)
            {
               §§pop();
               _loc8_ = _loc6_.zpp_inner;
               if(_loc8_._validate != null)
               {
                  _loc8_._validate();
               }
               §§push(_loc6_.zpp_inner.y == _loc9_);
            }
            if(!§§pop())
            {
               _loc6_.zpp_inner.x = param1;
               _loc6_.zpp_inner.y = _loc9_;
               _loc8_ = _loc6_.zpp_inner;
               if(_loc8_._invalidate != null)
               {
                  _loc8_._invalidate(_loc8_);
               }
            }
            _loc6_;
         }
         _loc6_.zpp_inner.weak = param5;
         return null;
      }
      
      public static function box(param1:Number, param2:Number, param3:Boolean = false) : Array
      {
         return Polygon.rect(-param1 / 2,-param2 / 2,param1,param2,param3);
      }
      
      public static function regular(param1:Number, param2:Number, param3:int, param4:Number = 0, param5:Boolean = false) : Array
      {
         var _loc9_:int = 0;
         var _loc10_:Number = NaN;
         var _loc11_:* = null as Vec2;
         var _loc12_:Number = NaN;
         var _loc13_:Number = NaN;
         var _loc14_:* = null as Vec2;
         var _loc15_:Boolean = false;
         var _loc16_:* = null as ZPP_Vec2;
         var _loc6_:Array = [];
         var _loc7_:Number = Math.PI * 2 / param3;
         var _loc8_:int = 0;
         while(_loc8_ < param3)
         {
            _loc9_ = _loc8_++;
            _loc10_ = _loc9_ * _loc7_ + param4;
            _loc12_ = Math.cos(_loc10_) * param1;
            _loc13_ = Math.sin(_loc10_) * param2;
            if(ZPP_PubPool.poolVec2 == null)
            {
               _loc14_ = new Vec2();
            }
            else
            {
               _loc14_ = ZPP_PubPool.poolVec2;
               ZPP_PubPool.poolVec2 = _loc14_.zpp_pool;
               _loc14_.zpp_pool = null;
            }
            if(_loc14_.zpp_inner == null)
            {
               _loc15_ = false;
               if(ZPP_Vec2.zpp_pool == null)
               {
                  _loc16_ = new ZPP_Vec2();
               }
               else
               {
                  _loc16_ = ZPP_Vec2.zpp_pool;
                  ZPP_Vec2.zpp_pool = _loc16_.next;
                  _loc16_.next = null;
               }
               _loc16_.weak = false;
               _loc16_._immutable = _loc15_;
               _loc16_.x = _loc12_;
               _loc16_.y = _loc13_;
               _loc14_.zpp_inner = _loc16_;
               _loc14_.zpp_inner.outer = _loc14_;
            }
            else
            {
               §§push(false);
               if((_loc16_ = _loc14_.zpp_inner)._validate != null)
               {
                  _loc16_._validate();
               }
               if(_loc14_.zpp_inner.x == _loc12_)
               {
                  §§pop();
                  _loc16_ = _loc14_.zpp_inner;
                  if(_loc16_._validate != null)
                  {
                     _loc16_._validate();
                  }
                  §§push(_loc14_.zpp_inner.y == _loc13_);
               }
               if(!§§pop())
               {
                  _loc14_.zpp_inner.x = _loc12_;
                  _loc14_.zpp_inner.y = _loc13_;
                  _loc16_ = _loc14_.zpp_inner;
                  if(_loc16_._invalidate != null)
                  {
                     _loc16_._invalidate(_loc16_);
                  }
               }
               _loc14_;
            }
            _loc14_.zpp_inner.weak = param5;
            _loc11_ = _loc14_;
            _loc6_.push(_loc11_);
         }
         return _loc6_;
      }
      
      public function validity() : ValidationResult
      {
         return zpp_inner_zn.valid();
      }
      
      public function get worldVerts() : Vec2List
      {
         if(zpp_inner_zn.wrap_gverts == null)
         {
            zpp_inner_zn.getgverts();
         }
         return zpp_inner_zn.wrap_gverts;
      }
      
      public function get localVerts() : Vec2List
      {
         if(zpp_inner_zn.wrap_lverts == null)
         {
            zpp_inner_zn.getlverts();
         }
         return zpp_inner_zn.wrap_lverts;
      }
      
      public function get edges() : EdgeList
      {
         if(zpp_inner_zn.wrap_edges == null)
         {
            zpp_inner_zn.getedges();
         }
         return zpp_inner_zn.wrap_edges;
      }
   }
}

