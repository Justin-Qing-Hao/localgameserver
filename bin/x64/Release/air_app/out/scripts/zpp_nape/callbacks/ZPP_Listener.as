package zpp_nape.callbacks
{
   import nape.callbacks.CbEvent;
   import nape.callbacks.Listener;
   import nape.callbacks.ListenerType;
   import zpp_nape.ZPP_ID;
   import zpp_nape.space.ZPP_Space;
   import zpp_nape.util.ZPP_Flags;
   
   public class ZPP_Listener
   {
      
      public static var types:Array;
      
      public static var events:Array;
      
      public var type:int = 0;
      
      public var space:ZPP_Space = null;
      
      public var precedence:int = 0;
      
      public var outer:nape.callbacks.Listener = null;
      
      public var interaction:ZPP_InteractionListener = null;
      
      public var id:int = 0;
      
      public var event:int = 0;
      
      public var constraint:ZPP_ConstraintListener = null;
      
      public var body:ZPP_BodyListener = null;
      
      public function ZPP_Listener()
      {
         id = ZPP_ID.Listener();
      }
      
      public static function setlt(param1:ZPP_Listener, param2:ZPP_Listener) : Boolean
      {
         return param1.precedence > param2.precedence || param1.precedence == param2.precedence && param1.id > param2.id;
      }
      
      public function swapEvent(param1:int) : void
      {
      }
      
      public function removedFromSpace() : void
      {
      }
      
      public function invalidate_precedence() : void
      {
      }
      
      public function addedToSpace() : void
      {
      }
   }
}

import nape.callbacks.CbEvent;
import nape.callbacks.ListenerType;
import zpp_nape.util.ZPP_Flags;

§§push(ZPP_Listener);
if(ZPP_Flags.ListenerType_BODY == null)
{
   ZPP_Flags.§internal§ = true;
   ZPP_Flags.ListenerType_BODY = new ListenerType();
   ZPP_Flags.§internal§ = false;
}
§§push(ZPP_Flags.ListenerType_BODY);
if(ZPP_Flags.ListenerType_CONSTRAINT == null)
{
   ZPP_Flags.§internal§ = true;
   ZPP_Flags.ListenerType_CONSTRAINT = new ListenerType();
   ZPP_Flags.§internal§ = false;
}
§§push(ZPP_Flags.ListenerType_CONSTRAINT);
if(ZPP_Flags.ListenerType_INTERACTION == null)
{
   ZPP_Flags.§internal§ = true;
   ZPP_Flags.ListenerType_INTERACTION = new ListenerType();
   ZPP_Flags.§internal§ = false;
}
§§push(ZPP_Flags.ListenerType_INTERACTION);
if(ZPP_Flags.ListenerType_PRE == null)
{
   ZPP_Flags.§internal§ = true;
   ZPP_Flags.ListenerType_PRE = new ListenerType();
   ZPP_Flags.§internal§ = false;
}
§§push(ZPP_Listener);
if(ZPP_Flags.CbEvent_BEGIN == null)
{
   ZPP_Flags.§internal§ = true;
   ZPP_Flags.CbEvent_BEGIN = new CbEvent();
   ZPP_Flags.§internal§ = false;
}
§§push(ZPP_Flags.CbEvent_BEGIN);
if(ZPP_Flags.CbEvent_END == null)
{
   ZPP_Flags.§internal§ = true;
   ZPP_Flags.CbEvent_END = new CbEvent();
   ZPP_Flags.§internal§ = false;
}
§§push(ZPP_Flags.CbEvent_END);
if(ZPP_Flags.CbEvent_WAKE == null)
{
   ZPP_Flags.§internal§ = true;
   ZPP_Flags.CbEvent_WAKE = new CbEvent();
   ZPP_Flags.§internal§ = false;
}
§§push(ZPP_Flags.CbEvent_WAKE);
if(ZPP_Flags.CbEvent_SLEEP == null)
{
   ZPP_Flags.§internal§ = true;
   ZPP_Flags.CbEvent_SLEEP = new CbEvent();
   ZPP_Flags.§internal§ = false;
}
§§push(ZPP_Flags.CbEvent_SLEEP);
if(ZPP_Flags.CbEvent_BREAK == null)
{
   ZPP_Flags.§internal§ = true;
   ZPP_Flags.CbEvent_BREAK = new CbEvent();
   ZPP_Flags.§internal§ = false;
}
§§push(ZPP_Flags.CbEvent_BREAK);
if(ZPP_Flags.CbEvent_PRE == null)
{
   ZPP_Flags.§internal§ = true;
   ZPP_Flags.CbEvent_PRE = new CbEvent();
   ZPP_Flags.§internal§ = false;
}
§§push(ZPP_Flags.CbEvent_PRE);
if(ZPP_Flags.CbEvent_ONGOING == null)
{
   ZPP_Flags.§internal§ = true;
   ZPP_Flags.CbEvent_ONGOING = new CbEvent();
   ZPP_Flags.§internal§ = false;
}

