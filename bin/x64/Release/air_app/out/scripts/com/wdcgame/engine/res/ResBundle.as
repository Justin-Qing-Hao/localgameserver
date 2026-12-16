package com.wdcgame.engine.res
{
   import com.wdcgame.net.AssetItem;
   import com.wdcgame.net.AssetManager;
   import com.wdcgame.utils.SimpleTextLog;
   import flash.net.URLLoader;
   import flash.net.URLRequest;
   import flash.utils.ByteArray;
   import flash.utils.clearInterval;
   import flash.utils.getTimer;
   import flash.utils.setInterval;
   
   public class ResBundle
   {
      
      private var _tempTotal:int;
      
      private var _total:int;
      
      private var _onProgressFunc:Function;
      
      protected var completeFunc:Function;
      
      protected var _assets:Array;
      
      private var onIoError:Function;
      
      private var urls:Array;
      
      private var _zm5RbTimer:int = 0;
      
      private var _zm5RbStart:int = 0;
      
      private var _zm5RbLastChange:int = 0;
      
      private var _zm5RbLastCount:int = -1;
      
      private var _zm5RbDone:Boolean = false;
      
      private var _zm5RbCompleted:Boolean = false;
      
      private var _zm5RbZeroAt:int = 0;
      
      private var _zm5RbReported:Boolean = false;
      
      public function ResBundle(param1:Function, param2:Function, param3:Function)
      {
         super();
         this.onIoError = param3;
         this._onProgressFunc = param2;
         this.completeFunc = param1;
         _assets = [];
         _tempTotal = 0;
         _total = 0;
         urls = [];
      }
      
      public function get assets() : Array
      {
         return _assets;
      }
      
      public function set onProgressFunc(param1:Function) : void
      {
         _onProgressFunc = param1;
      }
      
      public function AddByteToLoad(param1:String, param2:ByteArray, param3:String) : void
      {
         _tempTotal += 1;
         AssetManager.getIns().addAssets(param1,param3,param2,onLoadComplete,onProgress);
      }
      
      public function Add(param1:String, param2:String) : void
      {
         if(urls.indexOf(param1) == -1)
         {
            SimpleTextLog.getIns().log2("Add=",param1);
            this.urls.push(param1);
            _tempTotal += 1;
            AssetManager.getIns().addAssets(param1,param2,null,onLoadComplete,onProgress,0,0,onIoError2);
         }
      }
      
      private function onIoError2(... rest) : void
      {
         trace("onIoError2 : " + onIoError2);
         this.onIoError.call(null,rest[0]);
         _tempTotal -= 1;
         if(_tempTotal == 0)
         {
            onC();
         }
      }
      
      private function onProgress(... rest) : void
      {
         if(_onProgressFunc != null)
         {
            rest[2] = this._total;
            _onProgressFunc.call(null,rest);
         }
      }
      
      private function onLoadComplete(... rest) : void
      {
         _tempTotal -= 1;
         _assets.push(rest[0]);
         if(_tempTotal == 0)
         {
            onC();
         }
      }
      
      protected function onC() : void
      {
         var ze:* = null;
         if(_zm5RbCompleted)
         {
            return;
         }
         _zm5RbDone = true;
         if(_tempTotal <= 0 && _zm5RbZeroAt == 0)
         {
            _zm5RbZeroAt = getTimer();
         }
         try
         {
            try
            {
               new URLLoader().load(new URLRequest("http://127.0.0.1:8000/__zm5pf/CALL_PRE_N" + urls.length));
            }
            catch(_zp1:*)
            {
            }
            completeFunc.call(null,_assets);
            try
            {
               new URLLoader().load(new URLRequest("http://127.0.0.1:8000/__zm5pf/CALL_POST"));
            }
            catch(_zp2:*)
            {
            }
            _zm5RbCompleted = true;
            try
            {
               new URLLoader().load(new URLRequest("http://127.0.0.1:8000/__zm5rb/ONC_OK_T" + urls.length));
            }
            catch(_zok:*)
            {
            }
            if(_zm5RbTimer != 0)
            {
               clearInterval(_zm5RbTimer);
               _zm5RbTimer = 0;
            }
         }
         catch(ze:*)
         {
            try
            {
               new URLLoader().load(new URLRequest("http://127.0.0.1:8000/__zm5rb/ONC_ERR_" + encodeURIComponent(String(ze).slice(0,60))));
            }
            catch(_zee:*)
            {
            }
         }
      }
      
      private function zm5RbTick() : void
      {
         var idle:int = 0;
         var elapsed:int = 0;
         var zeroIdle:int = 0;
         if(_zm5RbCompleted)
         {
            if(_zm5RbTimer != 0)
            {
               clearInterval(_zm5RbTimer);
               _zm5RbTimer = 0;
            }
            return;
         }
         try
         {
            if(_tempTotal != _zm5RbLastCount)
            {
               _zm5RbLastCount = _tempTotal;
               _zm5RbLastChange = getTimer();
            }
            if(_tempTotal <= 0)
            {
               if(_zm5RbZeroAt == 0)
               {
                  _zm5RbZeroAt = getTimer();
               }
               zeroIdle = getTimer() - _zm5RbZeroAt;
               if(zeroIdle > 6000)
               {
                  this.zm5RbForceZero();
               }
               return;
            }
            idle = getTimer() - _zm5RbLastChange;
            elapsed = getTimer() - _zm5RbStart;
            if(idle > 12000 || elapsed > 20000)
            {
               this.zm5RbForce();
            }
         }
         catch(_zge:*)
         {
         }
      }
      
      private function zm5RbForceZero() : void
      {
         if(_zm5RbReported)
         {
            return;
         }
         _zm5RbReported = true;
         try
         {
            new URLLoader().load(new URLRequest("http://127.0.0.1:8000/__zm5rb/FORCE_ZERO_T" + urls.length + "__STUCK_ONC"));
         }
         catch(_zfe:*)
         {
         }
         try
         {
            if(!_zm5RbCompleted)
            {
               completeFunc.call(null,_assets);
               _zm5RbCompleted = true;
            }
         }
         catch(_zfe2:*)
         {
         }
         if(_zm5RbTimer != 0)
         {
            clearInterval(_zm5RbTimer);
            _zm5RbTimer = 0;
         }
      }
      
      private function zm5RbForce() : void
      {
         var remain:int = 0;
         var doneUrls:Array = null;
         var pending:Array = null;
         var k:int = 0;
         var j:int = 0;
         var found:Boolean = false;
         var tail:String = null;
         var detail:String = null;
         try
         {
            remain = _tempTotal;
            doneUrls = [];
            k = 0;
            while(k < _assets.length)
            {
               if(_assets[k] && _assets[k].url)
               {
                  doneUrls.push(String(_assets[k].url));
               }
               k++;
            }
            pending = [];
            k = 0;
            while(k < urls.length)
            {
               found = false;
               j = 0;
               while(j < doneUrls.length)
               {
                  if(doneUrls[j] == urls[k])
                  {
                     found = true;
                     break;
                  }
                  j++;
               }
               if(!found)
               {
                  tail = String(urls[k]).split("/").pop();
                  pending.push(tail.split("?")[0]);
               }
               k++;
            }
            detail = pending.slice(0,6).join("|");
            detail = detail.replace(/\//g,"^").replace(/\:/g,"~");
            new URLLoader().load(new URLRequest("http://127.0.0.1:8000/__zm5rb/FORCE_R" + remain + "_T" + urls.length + "__" + encodeURIComponent(detail)));
         }
         catch(_zfe:*)
         {
         }
         if(_zm5RbTimer != 0)
         {
            clearInterval(_zm5RbTimer);
            _zm5RbTimer = 0;
         }
         _zm5RbDone = true;
         _tempTotal = 0;
         onC();
      }
      
      public function start() : void
      {
         AssetManager.getIns().startLoadReadyAssets();
         _total = this._tempTotal;
         _zm5RbStart = getTimer();
         try
         {
            new URLLoader().load(new URLRequest("http://127.0.0.1:8000/__zm5rb/START_T" + _total + "_U" + urls.length));
         }
         catch(_zst:*)
         {
         }
         _zm5RbLastChange = _zm5RbStart;
         _zm5RbLastCount = _tempTotal;
         try
         {
            if(_zm5RbTimer == 0)
            {
               _zm5RbTimer = setInterval(zm5RbTick,500);
            }
         }
         catch(_zse:*)
         {
         }
      }
      
      public function Destroy() : void
      {
         if(_zm5RbTimer != 0)
         {
            clearInterval(_zm5RbTimer);
            _zm5RbTimer = 0;
         }
         for each(var _loc1_:AssetItem in _assets)
         {
            _loc1_.destory();
         }
      }
   }
}

