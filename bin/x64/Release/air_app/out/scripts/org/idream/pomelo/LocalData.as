package org.idream.pomelo
{
   import flash.events.NetStatusEvent;
   import flash.net.SharedObject;
   import flash.system.Security;
   
   public class LocalData
   {
      
      private var so:SharedObject;
      
      public function LocalData(param1:String)
      {
         super();
         so = SharedObject.getLocal(param1);
      }
      
      public function writeSo(param1:Object) : void
      {
         so.data.obj = param1;
         flushHandler();
      }
      
      private function flushHandler() : void
      {
         var _loc1_:String = null;
         try
         {
            _loc1_ = so.flush(1048576);
            if(_loc1_ == "pending")
            {
               so.addEventListener("netStatus",onStatus);
            }
            else if(_loc1_ == "flushed")
            {
            }
         }
         catch(error:Error)
         {
            Security.showSettings("localStorage");
         }
      }
      
      private function onStatus(param1:NetStatusEvent) : void
      {
         if(param1.info.code != "SharedObject.Flush.Success")
         {
            if(param1.info.code == "SharedObject.Flush.Failed")
            {
            }
         }
         so.removeEventListener("netStatus",onStatus);
      }
      
      public function readSo() : Object
      {
         return so.data.obj;
      }
      
      public function delSo() : void
      {
         so.data.obj = null;
      }
   }
}

