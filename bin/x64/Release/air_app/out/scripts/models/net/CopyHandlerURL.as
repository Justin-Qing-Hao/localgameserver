package models.net
{
   public class CopyHandlerURL
   {
      
      public static const prefix:String = "copy.copyHandler.";
      
      public function CopyHandlerURL()
      {
         super();
      }
      
      public static function get_enter() : String
      {
         return "copy.copyHandler.enter";
      }
      
      public static function get_loadComplete() : String
      {
         return "copy.copyHandler.loadComplete";
      }
      
      public static function get_keyOperation() : String
      {
         return "copy.copyHandler.keyOperation";
      }
      
      public static function get_testNetwork() : String
      {
         return "copy.copyHandler.testNetwork";
      }
      
      public static function get_ping() : String
      {
         return "copy.copyHandler.ping";
      }
      
      public static function get_chat() : String
      {
         return "copy.copyHandler.chat";
      }
      
      public static function get_battleExit() : String
      {
         return "copy.copyHandler.battleExit";
      }
   }
}

