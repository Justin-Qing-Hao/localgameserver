package modules.gameHighJump.model
{
   import com.ywxgame.models.manager.EveryDaySetting;
   import models.vo.module.ClimbHighVo;
   import models.vo.module.ItemVoManager;
   import modules.abasicGame.BMProxy;
   
   public class GHJProxy extends BMProxy
   {
      
      private static var _helpVo:ClimbHighVo;
      
      public function GHJProxy(param1:String = null, param2:Object = null)
      {
         super("BMProxy",param2);
         routeStart = "scene.activityHandler.beginClimbHigh";
         routeStartTicket = "scene.activityHandler.beginClimbHighWithTicket";
         routeOver = "scene.activityHandler.endClimbHigh";
         routeRank = "scene.activityHandler.getClimbHighRank";
         routeMyRank = "scene.activityHandler.getMyClimbHighRank";
         againTicket = helpVo.challengeAgainTicket;
      }
      
      public static function get helpVo() : ClimbHighVo
      {
         if(_helpVo == null)
         {
            _helpVo = ItemVoManager.getIns().getConfigVoById(1,"ClimbHigh") as ClimbHighVo;
         }
         return _helpVo;
      }
      
      public static function get remain() : int
      {
         return int(helpVo.freeNum - EveryDaySetting.getIns().climbFreeNum);
      }
   }
}

