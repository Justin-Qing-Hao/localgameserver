package localfix
{
   import flash.external.ExternalInterface;
   import modules.utils.CreateComponent;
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
         timer = setTimeout(timedOut,15000,sequence);
      }
      
      public static function stage(param1:String) : void
      {
         if(pending)
         {
            phase = param1;
         }
      }
      
      public static function bind(request:Object, original:Function) : void
      {
         stage("等待本地服务返回存档");
         request.isErrorBack = false;
         request.callBackFunc = null;
         request.alwaycallBackFunc = makeHandler(sequence,original);
      }

      private static function makeHandler(attempt:uint, original:Function) : Function
      {
         return function(response:Object):void
         {
            receive(attempt,original,response);
         };
      }

      private static function receive(attempt:uint, original:Function, response:Object) : void
      {
         if(!pending || attempt != sequence)
         {
            return;
         }
         try
         {
            if(response == null || int(response.code) != 200)
            {
               throw new Error(response && response.error ? String(response.error) : "本地服务未返回有效数据");
            }
            stage("检查角色和背包数据");
            if(response.info == null || response.info.bag == null)
            {
               throw new Error("回包缺少角色或背包");
            }
            CreateComponent.closeAutoWarnBar();
            original(response);
         }
         catch(error:Error)
         {
            fail(error.toString());
            return;
         }
         if(attempt == sequence)
         {
            clearTimeout(timer);
            timer = 0;
            pending = false;
            facade = null;
         }
      }

      private static function timedOut(param1:uint) : void
      {
         if(pending && param1 == sequence)
         {
            fail("等待 15 秒仍未完成读档");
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
            CreateComponent.closeAutoWarnBar();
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

