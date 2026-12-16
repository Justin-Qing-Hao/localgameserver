package platforms
{
   import com.wdcgame.utils.SimpleTextLog;
   import com.wdcgame.utils.Singleton;
   import flash.display.Stage;
   import flash.events.Event;
   import flash.external.ExternalInterface;
   import flash.net.URLLoader;
   import flash.net.URLRequest;
   import flash.net.URLVariables;
   import flash.net.navigateToURL;
   import modules.utils.CreateComponent;
   import org.moon.WarnBar;
   
   public class PlatformModelManager extends Singleton
   {
      
      public static const GameID:String = "100051601";
      
      public static var IsInstance:Boolean;
      
      public static var LOGIN_SUCCESS:String = "LOGIN_SUCCESS";
      
      public static var LOGOUT_SUCCESS:String = "LOGOUT_SUCCESS";
      
      public static var air:Boolean;
      
      private var _useobj:Object;
      
      private var _token:String;
      
      private var _stage:Stage;
      
      private var _authed:Boolean;
      
      public function PlatformModelManager()
      {
         PlatformModelManager.IsInstance = true;
         super();
      }
      
      public static function getIns() : PlatformModelManager
      {
         return Singleton.getIns(PlatformModelManager);
      }
      
      public static function openUrl(param1:String) : void
      {
         ExternalInterface.call("openUrl",param1);
      }
      
      public static function openPay(param1:String) : void
      {
         navigateToURL(new URLRequest("http://127.0.0.1:8000/recharge"),"_blank");
      }
      
      public static function goBack() : void
      {
         ExternalInterface.call("goBack");
      }
      
      public function setStage(param1:Stage) : void
      {
         _stage = param1;
      }
      
      public function Login() : void
      {
         ExternalInterface.call("UniLogin.showPopupLogin","","",true);
      }
      
      public function Logout() : void
      {
         ExternalInterface.call("UniLogin.logout");
      }
      
      public function GetUseObj() : Object
      {
         if(!_useobj)
         {
            _useobj = {
               "uid":GetUId(),
               "name":GetUname(),
               "nickName":this.GetNickName()
            };
         }
         return _useobj;
      }
      
      public function OnLogin() : void
      {
         SimpleTextLog.getIns().log("OnLogin()");
         this.GetUseObj();
         if(this._authed)
         {
            trace("11111已登录");
            _stage.dispatchEvent(new Event(PlatformModelManager.LOGIN_SUCCESS));
         }
         else
         {
            this.Auth();
         }
      }
      
      public function OnLogout() : void
      {
         _useobj = null;
         this._authed = false;
         _stage.dispatchEvent(new Event(PlatformModelManager.LOGOUT_SUCCESS));
      }
      
      public function HasLogin() : Boolean
      {
         var _loc1_:Number = GetUId();
         return isNaN(_loc1_) == false;
      }
      
      public function HasAuth() : Boolean
      {
         return this._authed;
      }
      
      public function Auth() : void
      {
         var _loc4_:String = "https://save.api.4399.com/?ac=user_auth";
         var _loc3_:URLRequest = new URLRequest(_loc4_);
         var _loc2_:URLVariables = new URLVariables();
         _loc2_.gameId = "100051601";
         _loc2_.userId = this.GetUseObj().uid;
         _loc2_.userName = this.GetUseObj().name;
         _loc3_.method = "POST";
         _loc3_.data = _loc2_;
         var _loc1_:URLLoader = new URLLoader();
         _loc1_.load(_loc3_);
         _loc1_.addEventListener("complete",completeHandler);
         _loc1_.addEventListener("ioError",onError);
      }
      
      private function onError(param1:Event) : void
      {
         SimpleTextLog.getIns().log("获取平台token:错误");
      }
      
      protected function completeHandler(param1:Event) : void
      {
         var value:String;
         var w:WarnBar;
         var event:Event = param1;
         SimpleTextLog.getIns().log("获取平台token:" + value);
         value = String((event.currentTarget as URLLoader).data);
         if(value.indexOf("Error: ") == 0)
         {
            w = CreateComponent.createWarnBar("登录失败请重新登录");
            w.onlyShowSureBtn();
            w.newAddEventListener("sure",function(param1:*):void
            {
               PlatformModelManager.getIns().Logout();
            });
            return;
         }
         this._token = value;
         if(this.GetUseObj())
         {
            this._useobj.token = value;
            _stage.dispatchEvent(new Event(PlatformModelManager.LOGIN_SUCCESS));
            this._authed = true;
         }
      }
      
      public function GetUId() : Number
      {
         if(!ExternalInterface.available)
         {
            return NaN;
         }
         return Number(ExternalInterface.call("UniLogin.getUid"));
      }
      
      public function GetUname() : String
      {
         return ExternalInterface.call("UniLogin.getUname");
      }
      
      public function GetNickName() : String
      {
         return ExternalInterface.call("UniLogin.getDisplayNameText");
      }
      
      public function PayMoney() : void
      {
         PlatformModelManager.openPay("");
      }
   }
}

