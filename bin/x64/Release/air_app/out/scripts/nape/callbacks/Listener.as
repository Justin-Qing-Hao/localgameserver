package nape.callbacks
{
   import nape.space.Space;
   import zpp_nape.callbacks.ZPP_BodyListener;
   import zpp_nape.callbacks.ZPP_ConstraintListener;
   import zpp_nape.callbacks.ZPP_InteractionListener;
   import zpp_nape.callbacks.ZPP_Listener;
   import zpp_nape.space.ZPP_Space;
   import zpp_nape.util.ZPP_Flags;
   
   public class Listener
   {
      
      public var zpp_inner:ZPP_Listener = null;
      
      public function Listener()
      {
      }
      
      public function toString() : String
      {
         var _loc2_:* = null as ZPP_BodyListener;
         var _loc3_:* = null as ZPP_ConstraintListener;
         var _loc4_:* = null as ZPP_InteractionListener;
         var _loc5_:* = null as String;
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         var _loc1_:String = ["BEGIN","END","WAKE","SLEEP","BREAK","PRE","ONGOING"][zpp_inner.event];
         if(zpp_inner.type == ZPP_Flags.id_ListenerType_BODY)
         {
            _loc2_ = zpp_inner.body;
            return "BodyListener{" + _loc1_ + "::" + Std.string(_loc2_.outer_zn.zpp_inner_zn.options.outer) + "}";
         }
         if(zpp_inner.type == ZPP_Flags.id_ListenerType_CONSTRAINT)
         {
            _loc3_ = zpp_inner.constraint;
            return "ConstraintListener{" + _loc1_ + "::" + Std.string(_loc3_.outer_zn.zpp_inner_zn.options.outer) + "}";
         }
         _loc4_ = zpp_inner.interaction;
         _loc7_ = _loc6_ = _loc4_.itype;
         if(_loc7_ == ZPP_Flags.id_InteractionType_COLLISION)
         {
            _loc5_ = "COLLISION";
         }
         else if(_loc7_ == ZPP_Flags.id_InteractionType_SENSOR)
         {
            _loc5_ = "SENSOR";
         }
         else if(_loc7_ == ZPP_Flags.id_InteractionType_FLUID)
         {
            _loc5_ = "FLUID";
         }
         else
         {
            _loc5_ = "ALL";
         }
         return (zpp_inner.type == ZPP_Flags.id_ListenerType_INTERACTION ? "InteractionListener{" + _loc1_ + "#" + _loc5_ + "::" + Std.string(_loc4_.outer_zni.zpp_inner_zn.options1.outer) + ":" + Std.string(_loc4_.outer_zni.zpp_inner_zn.options2.outer) + "}" : "PreListener{" + _loc5_ + "::" + Std.string(_loc4_.outer_znp.zpp_inner_zn.options1.outer) + ":" + Std.string(_loc4_.outer_znp.zpp_inner_zn.options2.outer) + "}") + " precedence=" + zpp_inner.precedence;
      }
      
      public function set space(param1:Space) : Space
      {
         var _loc2_:* = null as ListenerList;
         if((zpp_inner.space == null ? null : zpp_inner.space.outer) != param1)
         {
            if(zpp_inner.space != null)
            {
               zpp_inner.space.outer.zpp_inner.wrap_listeners.remove(this);
            }
            if(param1 != null)
            {
               _loc2_ = param1.zpp_inner.wrap_listeners;
               if(_loc2_.zpp_inner.reverse_flag)
               {
                  _loc2_.push(this);
               }
               else
               {
                  _loc2_.unshift(this);
               }
            }
            else
            {
               zpp_inner.space = null;
            }
         }
         if(zpp_inner.space == null)
         {
            return null;
         }
         return zpp_inner.space.outer;
      }
      
      public function set precedence(param1:int) : int
      {
         if(zpp_inner.precedence != param1)
         {
            zpp_inner.precedence = param1;
            zpp_inner.invalidate_precedence();
         }
         return zpp_inner.precedence;
      }
      
      public function set event(param1:CbEvent) : CbEvent
      {
         var _loc2_:int = 0;
         if(ZPP_Listener.events[zpp_inner.event] != param1)
         {
            §§push(param1);
            if(ZPP_Flags.CbEvent_BEGIN == null)
            {
               ZPP_Flags.§internal§ = true;
               ZPP_Flags.CbEvent_BEGIN = new CbEvent();
               ZPP_Flags.§internal§ = false;
            }
            if(§§pop() == ZPP_Flags.CbEvent_BEGIN)
            {
               _loc2_ = ZPP_Flags.id_CbEvent_BEGIN;
            }
            else
            {
               §§push(param1);
               if(ZPP_Flags.CbEvent_ONGOING == null)
               {
                  ZPP_Flags.§internal§ = true;
                  ZPP_Flags.CbEvent_ONGOING = new CbEvent();
                  ZPP_Flags.§internal§ = false;
               }
               if(§§pop() == ZPP_Flags.CbEvent_ONGOING)
               {
                  _loc2_ = ZPP_Flags.id_CbEvent_ONGOING;
               }
               else
               {
                  §§push(param1);
                  if(ZPP_Flags.CbEvent_END == null)
                  {
                     ZPP_Flags.§internal§ = true;
                     ZPP_Flags.CbEvent_END = new CbEvent();
                     ZPP_Flags.§internal§ = false;
                  }
                  if(§§pop() == ZPP_Flags.CbEvent_END)
                  {
                     _loc2_ = ZPP_Flags.id_CbEvent_END;
                  }
                  else
                  {
                     §§push(param1);
                     if(ZPP_Flags.CbEvent_SLEEP == null)
                     {
                        ZPP_Flags.§internal§ = true;
                        ZPP_Flags.CbEvent_SLEEP = new CbEvent();
                        ZPP_Flags.§internal§ = false;
                     }
                     if(§§pop() == ZPP_Flags.CbEvent_SLEEP)
                     {
                        _loc2_ = ZPP_Flags.id_CbEvent_SLEEP;
                     }
                     else
                     {
                        §§push(param1);
                        if(ZPP_Flags.CbEvent_WAKE == null)
                        {
                           ZPP_Flags.§internal§ = true;
                           ZPP_Flags.CbEvent_WAKE = new CbEvent();
                           ZPP_Flags.§internal§ = false;
                        }
                        if(§§pop() == ZPP_Flags.CbEvent_WAKE)
                        {
                           _loc2_ = ZPP_Flags.id_CbEvent_WAKE;
                        }
                        else
                        {
                           §§push(param1);
                           if(ZPP_Flags.CbEvent_PRE == null)
                           {
                              ZPP_Flags.§internal§ = true;
                              ZPP_Flags.CbEvent_PRE = new CbEvent();
                              ZPP_Flags.§internal§ = false;
                           }
                           if(§§pop() == ZPP_Flags.CbEvent_PRE)
                           {
                              _loc2_ = ZPP_Flags.id_CbEvent_PRE;
                           }
                           else
                           {
                              _loc2_ = ZPP_Flags.id_CbEvent_BREAK;
                           }
                        }
                     }
                  }
               }
            }
            zpp_inner.swapEvent(_loc2_);
         }
         return ZPP_Listener.events[zpp_inner.event];
      }
      
      public function get type() : ListenerType
      {
         return ZPP_Listener.types[zpp_inner.type];
      }
      
      public function get space() : Space
      {
         if(zpp_inner.space == null)
         {
            return null;
         }
         return zpp_inner.space.outer;
      }
      
      public function get precedence() : int
      {
         return zpp_inner.precedence;
      }
      
      public function get event() : CbEvent
      {
         return ZPP_Listener.events[zpp_inner.event];
      }
   }
}

