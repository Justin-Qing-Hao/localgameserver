package modules.utils
{
   import com.adobe.crypto.MD5;
   import com.wdcgame.utils.Singleton;
   import flash.events.Event;
   import flash.net.URLLoader;
   import flash.net.URLRequest;
   import flash.net.URLVariables;
   import flash.text.TextField;
   import models.GameData;
   import open4399Tools.Open4399ToolsApi;
   import open4399Tools.events.Open4399ToolsEvent;
   
   public class Open4399Filter extends Singleton
   {
      
      private var open4399ToolsApi:Open4399ToolsApi = Open4399ToolsApi.getInstance();
      
      private var txt:TextField;
      
      private var value:String;
      
      private var checkCallBack:Function;
      
      public function Open4399Filter()
      {
         super();
      }
      
      public static function getIns() : Open4399Filter
      {
         return Singleton.getIns(Open4399Filter);
      }
      
      public function init() : void
      {
         open4399ToolsApi.addEventListener("check_bad_words",onCheckBadWords);
      }
      
      public function setString(param1:TextField, param2:String) : void
      {
         if(GameData.isRelease)
         {
            this.txt = param1;
            this.value = param2;
            request();
         }
      }
      
      public function checkString(param1:Object, param2:Function) : void
      {
         param2(true);
      }
      
      private function onCheckBadWords(param1:Open4399ToolsEvent) : void
      {
         var _loc2_:Object = JSON.parse(param1.data);
         Unify.log("jsonObj");
         Unify.log(_loc2_);
         Unify.log("jsonObj.code:");
         Unify.log(_loc2_.code);
         Unify.log("jsonObj.data:");
         Unify.log(_loc2_.data);
         if(this.txt)
         {
            if(_loc2_.code == 10000)
            {
               txt.text = this.value;
            }
         }
         if(Boolean(this.checkCallBack))
         {
            if(_loc2_.code == 10000)
            {
               this.checkCallBack(true);
            }
            else
            {
               this.checkCallBack(false);
            }
         }
      }
      
      private function request() : void
      {
         var _loc6_:URLRequest = new URLRequest("https://h.api.4399.com/intermodal/sns/detection/words");
         _loc6_.method = "POST";
         var _loc7_:Date = new Date();
         var _loc4_:String = this.value;
         var _loc3_:Number = _loc7_.time;
         var _loc8_:String = "h5.sns.api";
         var _loc1_:String = MD5.hash("time=" + _loc3_ + "words=" + _loc4_ + _loc8_);
         var _loc5_:URLVariables = new URLVariables();
         _loc5_.words = _loc4_;
         _loc5_.time = _loc3_;
         _loc5_.sign = _loc1_;
         _loc6_.data = _loc5_;
         var _loc2_:URLLoader = new URLLoader();
         _loc2_.load(_loc6_);
         _loc2_.addEventListener("complete",completeHandler);
         _loc2_.addEventListener("ioError",onError);
      }
      
      private function onError(param1:Event) : void
      {
         Unify.log("敏感词检测接口出错");
      }
      
      protected function completeHandler(param1:Event) : void
      {
         var _loc2_:String = String((param1.currentTarget as URLLoader).data);
         Unify.log("敏感词检测:" + _loc2_);
      }
   }
}

