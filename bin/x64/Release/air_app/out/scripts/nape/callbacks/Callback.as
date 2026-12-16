package nape.callbacks
{
   import zpp_nape.callbacks.ZPP_Callback;
   import zpp_nape.callbacks.ZPP_Listener;
   
   public class Callback
   {
      
      public var zpp_inner:ZPP_Callback = null;
      
      public function Callback()
      {
      }
      
      public function toString() : String
      {
         return "";
      }
      
      public function get listener() : Listener
      {
         return zpp_inner.listener.outer;
      }
      
      public function get event() : CbEvent
      {
         return ZPP_Listener.events[zpp_inner.event];
      }
   }
}

