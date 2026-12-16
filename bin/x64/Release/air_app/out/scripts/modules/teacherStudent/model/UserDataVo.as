package modules.teacherStudent.model
{
   import com.wdcgame.utils.VoBasic;
   import models.GameData;
   
   public class UserDataVo extends VoBasic
   {
      
      public var uid:Number;
      
      public var power:Number;
      
      public var charId:Number;
      
      public var level:Number;
      
      public var currLevel:Number;
      
      public var name:String;
      
      public var chushi:Boolean;
      
      public var liking:Number;
      
      public var createTime:Number;
      
      public var loginTime:Number;
      
      public function UserDataVo()
      {
         super();
      }
      
      public function get teacherDay() : String
      {
         var _loc2_:String = null;
         var _loc1_:Number = (GameData.serverTime - createTime) / 1000;
         var _loc3_:int = Math.floor(_loc1_ / 86400);
         if(_loc3_ <= 0 || loginTime <= 0)
         {
            _loc2_ = "已拜师：1天";
         }
         else
         {
            _loc2_ = "已拜师：" + _loc3_ + "天";
         }
         return _loc2_;
      }
   }
}

