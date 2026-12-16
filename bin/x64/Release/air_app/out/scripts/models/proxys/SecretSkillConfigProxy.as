package models.proxys
{
   import com.wdcgame.engine.error.NullError;
   import com.wdcgame.engine.model.proxy.BaseConfigProxy;
   import com.wdcgame.frame.ApplicationFacade;
   
   public class SecretSkillConfigProxy extends BaseConfigProxy
   {
      
      public static const NAME:String = "SecretSkillConfigProxy";
      
      private static var _configs:Array = [];
      
      public function SecretSkillConfigProxy(param1:Object = null, param2:String = "json")
      {
         super("SecretSkillConfigProxy",param1,param2);
      }
      
      public static function getConfigById(param1:int, param2:Boolean = false) : Object
      {
         if(_configs[param1] && param2 == false)
         {
            return _configs[param1];
         }
         var _loc3_:SecretSkillConfigProxy = ApplicationFacade.getInstance().retrieveProxy("SecretSkillConfigProxy") as SecretSkillConfigProxy;
         if(!_loc3_.getData())
         {
            return null;
         }
         var _loc4_:Object = _loc3_.getData()[param1];
         if(!_loc4_)
         {
            throw new NullError("SecretSkill表中找不到=" + param1);
         }
         if(param2 == false)
         {
            _configs[param1] = _loc4_;
         }
         return _loc4_;
      }
   }
}

