package models.managers
{
   import com.wdcgame.utils.SimpleTextLog;
   import com.wdcgame.utils.Singleton;
   
   public class TestUserManager extends Singleton
   {
      
      public static var IsAPI:Boolean;
      
      private var _uids:Vector.<Number> = new Vector.<Number>();
      
      public function TestUserManager()
      {
         super();
      }
      
      public static function getIns() : TestUserManager
      {
         return Singleton.getIns(TestUserManager);
      }
      
      public function add(param1:Number) : void
      {
         _uids.push(param1);
      }
      
      public function isTestUser(param1:Number) : Boolean
      {
         SimpleTextLog.getIns().log("isTestUser=" + (_uids.indexOf(param1) > -1));
         return _uids.indexOf(param1) > -1;
      }
   }
}

