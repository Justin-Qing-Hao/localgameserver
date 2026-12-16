package com.wdcgame.net
{
   import com.wdcgame.engine.model.SkillConfigVO;
   
   public class AssetsURL
   {
      
      public static var PATH:String = "../";
      
      public function AssetsURL()
      {
         super();
      }
      
      public static function getMapURL(param1:String) : String
      {
         return AssetsURL.PATH + "assets/map/" + param1;
      }
      
      public static function getAssetsUrl(param1:String) : String
      {
         return AssetsURL.PATH + "assets/" + param1;
      }
      
      public static function getIconUrl(param1:String) : String
      {
         return AssetsURL.PATH + "assets/icon/" + param1;
      }
      
      public static function getDialogIcon(param1:String) : String
      {
         return AssetsURL.PATH + "assets/icon/skill/dialog/" + param1 + ".png";
      }
      
      public static function getPropUrl(param1:String) : String
      {
         return PATH + "assets/icon/prop/" + param1;
      }
      
      public static function getSkillUrl(param1:String, param2:Boolean = false) : String
      {
         if(param2)
         {
            return PATH + "assets/icon/skill/34x34/" + param1;
         }
         return PATH + "assets/icon/skill/" + param1;
      }
      
      public static function getActivity(param1:String) : String
      {
         return PATH + "assets/icon/activity/" + param1;
      }
      
      public static function getCreateRole(param1:String) : String
      {
         return PATH + "assets/man/createRole/" + param1;
      }
      
      public static function getNoticeUrl(param1:String) : String
      {
         return PATH + "assets/icon/notice/" + param1;
      }
      
      public static function getCartoonUrl(param1:String) : String
      {
         return PATH + "assets/cartoon/" + param1;
      }
      
      public static function getAssetsUrlBySkc(param1:SkillConfigVO) : String
      {
         var _loc2_:String = param1.param || param1.id.toString();
         _loc2_ += ".json";
         var _loc3_:String = "skill/" + _loc2_;
         return AssetsURL.getAssetsUrl(_loc3_);
      }
   }
}

