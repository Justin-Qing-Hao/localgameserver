package models
{
   import flash.display.Stage;
   
   public class GameData
   {
      
      private static var _gameVersion:int = 2;
      
      public static const publish:Boolean = false;
      
      public static const testPublic:Boolean = false;
      
      public static const FPS:int = 30;
      
      public static var uid:Number = 100;
      
      public static var token:String = "100|100|99181269|1783565677329|75ac578f2116a1080c4d3c8f878a9c1a";
      
      public static var ver:String = "v 6.3";
      
      public static var cm:int = 1;
      
      public static var login_url:String = "";
      
      public static var serverid:int = 1;
      
      public static var client:int = 0;
      
      public static const SECOND_PAS_NO:int = 1;
      
      public static const SECOND_PAS_HAVE:int = 2;
      
      public static const SECOND_PAS_SAVE:int = 3;
      
      public static const MONSTER_FID:int = 3000;
      
      public static const NPC_FID:int = 1000;
      
      public static const ROLE_FID:int = 2000;
      
      public static var STAGE_WIDTH:int = 940;
      
      public static var STAGE_HEIGHT:int = 590;
      
      public static const SCREEN_WIDTH:int = 940;
      
      public static const SCREEN_HEIGHT:int = 590;
      
      public static var flag:String;
      
      public static var time:Number;
      
      public static var php_to_c_key:String = "zxkmdj2013lxeeya";
      
      public static var port:uint = 3010;
      
      public static var ip:String = "192.168.62.159";
      
      public static var logPort:uint = 1688;
      
      public static var currentRoomID:int = 0;
      
      public static var playerIsInTown:Boolean = true;
      
      public static var gameURL:String = "";
      
      public static var gameScale:Number = 1;
      
      public static var GAME_RESOURCE_URL:String = "gameresources.xml";
      
      public static var isGm:Boolean = true;
      
      public static var scenceTimeStamp:int = 0;
      
      public static var fbTimeStamp:int = 0;
      
      public static var isBeUnionServer:Boolean = false;
      
      public static var stage:Stage;
      
      public static var isNewPlayer:Boolean;
      
      public static var isActivate:int = -1;
      
      public static var isLogin:Boolean;
      
      public static var playerIsInGameMenu:Boolean = true;
      
      public static var playerName:String = "逗你玩";
      
      public static var playerPos:String = "";
      
      public static var playerPrevPos:String = "";
      
      public static var serverTime:Number;
      
      public static var gmLevel:Number;
      
      public static var isRightToken:Boolean = true;
      
      public static var onlyShowRecord:Boolean = false;
      
      public static var protos:Object = {};
      
      public static var countOpenModuleData:Object = {};
      
      public function GameData()
      {
         super();
      }
      
      public static function get isDebug() : Boolean
      {
         return _gameVersion == 1;
      }
      
      public static function set GameVersion(param1:int) : void
      {
         _gameVersion = param1;
         switch(_gameVersion - 4)
         {
            case 0:
         }
      }
      
      public static function get isTestLocal() : Boolean
      {
         return _gameVersion == 0;
      }
      
      public static function get isDevelopLocal() : Boolean
      {
         return _gameVersion == 2;
      }
      
      public static function get isRelease() : Boolean
      {
         return _gameVersion == 4;
      }
      
      public static function get isDevelopAPI() : Boolean
      {
         return _gameVersion == 3;
      }
      
      public static function isChargeServer() : Boolean
      {
         return serverid < 900;
      }
      
      public static function getChongzhiUrl() : String
      {
         return "http://cz.4399.com/zmxy/?je=50&serverid=" + serverid;
      }
      
      public static function get testIP() : Boolean
      {
         return ip == "192.168.62.159";
      }
   }
}

