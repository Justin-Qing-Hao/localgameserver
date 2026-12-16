package localfix
{
   import flash.external.ExternalInterface;
   import flash.net.SharedObject;
   import flash.utils.clearTimeout;
   import flash.utils.getDefinitionByName;
   import flash.utils.setTimeout;
   
   public final class RecordEntryWatch
   {
      
      private static var sequence:uint = 0;
      
      private static var timer:uint = 0;
      
      private static var pending:Boolean = false;
      
      private static var phase:String = "";
      
      private static var slot:int;
      
      private static var facade:Object;
      
      public function RecordEntryWatch()
      {
         super();
      }
      
      public static function start(param1:int, param2:Object) : void
      {
         clearTimeout(timer);
         sequence = sequence + 1;
         slot = param1 + 1;
         facade = param2;
         pending = true;
         phase = "准备读取角色";
         timer = setTimeout(timedOut,30000,sequence);
      }
      
      public static function stage(param1:String) : void
      {
         if(pending)
         {
            phase = param1;
         }
      }
      
      public static function bind(param1:Object, param2:Function) : void
      {
         var request:Object = param1;
         var original:Function = param2;
         var attempt:uint = sequence;
         stage("等待本地服务返回存档");
         request.callBackFunc = null;
         request.isErrorBack = false;
         request.alwaycallBackFunc = function(param1:Object):void
         {
            if(!pending || attempt != sequence)
            {
               return;
            }
            clearTimeout(timer);
            timer = 0;
            try
            {
               if(param1 == null || int(param1.code) != 200)
               {
                  throw new Error(param1 != null && param1.error ? String(param1.error) : "本地服务未返回有效数据");
               }
               stage("检查角色和背包数据");
               if(param1.info == null || param1.info.bag == null)
               {
                  throw new Error("回包缺少角色或背包");
               }
               original(param1);
            }
            catch(error:Error)
            {
               fail(error.toString());
               return;
            }
            pending = false;
            facade = null;
         };
      }
      
      private static function timedOut(param1:uint) : void
      {
         if(pending && param1 == sequence)
         {
            fail("等待 30 秒仍未收到读档结果");
         }
      }
      
      private static function fail(param1:String) : void
      {
         var _loc5_:SharedObject = null;
         var _loc3_:Array = null;
         var _loc4_:Object = null;
         clearTimeout(timer);
         timer = 0;
         pending = false;
         var _loc6_:String = "存档 " + slot + " · " + phase + " · " + param1.substr(0,240);
         var _loc2_:Object = facade;
         facade = null;
         try
         {
            _loc5_ = SharedObject.getLocal("zm5_record_entry_errors");
            _loc3_ = _loc5_.data.recent as Array;
            if(_loc3_ == null)
            {
               _loc3_ = [];
            }
            _loc3_.push({
               "time":new Date().time,
               "slot":slot,
               "stage":phase,
               "error":param1.substr(0,240)
            });
            while(_loc3_.length > 12)
            {
               _loc3_.shift();
            }
            _loc5_.data.recent = _loc3_;
            _loc5_.flush();
         }
         catch(storageError:Error)
         {
         }
         try
         {
            _loc2_.sendNotification("NF_HIDE_LOADING_WAIT");
         }
         catch(displayError:Error)
         {
         }
         try
         {
            if(ExternalInterface.available && ExternalInterface.call("zm5ShowRecordError",_loc6_) == true)
            {
               return;
            }
         }
         catch(bridgeError:Error)
         {
         }
         try
         {
            _loc4_ = getDefinitionByName("modules.utils::CreateComponent");
            _loc4_.createAutoWarnBar(_loc6_ + "。请重新打开游戏。");
         }
         catch(noticeError:Error)
         {
            trace(_loc6_);
         }
      }
   }
}

