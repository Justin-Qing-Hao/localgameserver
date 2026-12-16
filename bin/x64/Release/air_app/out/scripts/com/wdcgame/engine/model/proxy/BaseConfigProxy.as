package com.wdcgame.engine.model.proxy
{
   import com.wdcgame.csv.CsvVo;
   import com.wdcgame.engine.error.NullError;
   import org.puremvc.as3.patterns.proxy.Proxy;
   
   public class BaseConfigProxy extends Proxy
   {
      
      private var _dataType:String;
      
      protected var _data:*;
      
      protected var isInit:Boolean;
      
      public function BaseConfigProxy(param1:String = null, param2:Object = null, param3:String = "json")
      {
         this._dataType = param3;
         this._data = param2;
         super(param1,param2);
      }
      
      override public function getData() : Object
      {
         return super.getData();
      }
      
      override public function onRegister() : void
      {
         super.onRegister();
         if(this._data)
         {
            this.isInit = true;
            if(typeof _data == "string")
            {
               parseJson(this._data as String);
            }
            else
            {
               data = this._data;
            }
         }
      }
      
      public function parseJson(param1:String) : void
      {
         try
         {
            this.data = JSON.parse(param1);
         }
         catch(error:Error)
         {
            throw new NullError(error.message + "=" + proxyName);
         }
      }
      
      public function parseCsv(param1:CsvVo) : void
      {
         this.data = param1;
      }
   }
}

