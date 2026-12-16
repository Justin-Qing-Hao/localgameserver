package viewers.container.uis
{
   import com.wdcgame.frame.MediatorBase;
   import com.ywxgame.models.manager.EventManager;
   import models.constants.BattleConst;
   import models.constants.Const;
   import models.vo.UserVO;
   import org.puremvc.as3.interfaces.INotification;
   
   public class RoleSkillViewerMediator extends MediatorBase
   {
      
      public static const NAME1:String = "RoleSkillViewerMediator1";
      
      public static const NAME2:String = "RoleSkillViewerMediator2";
      
      public static const NAME3:String = "RoleSkillViewerMediator3";
      
      public static const NAME4:String = "RoleSkillViewerMediator4";
      
      public static const NAMES:Array = ["RoleSkillViewerMediator1","RoleSkillViewerMediator2","RoleSkillViewerMediator3","RoleSkillViewerMediator4"];
      
      public function RoleSkillViewerMediator(param1:String, param2:Object)
      {
         super(param1,param2);
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["nfPlayerInfoChange",BattleConst.NF_TRANSFORMING,Const.NF_CHANGE_SKILL,"NF_REMOVE_ROLE_SKILL"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:* = null;
         var _loc3_:* = null;
         switch(param1.getName())
         {
            case "nfPlayerInfoChange":
               updateInfo(param1.getBody() as UserVO);
               break;
            case BattleConst.NF_TRANSFORMING:
               transforming(param1.getBody() as UserVO);
               break;
            case Const.NF_CHANGE_SKILL:
               onSkillChange(param1.getBody() as UserVO);
               EventManager.emit(Const.NF_CHANGE_SKILL,param1.getBody());
               break;
            case "NF_REMOVE_ROLE_SKILL":
               toRemove(param1.getBody() as UserVO);
         }
      }
      
      private function toRemove(param1:UserVO) : void
      {
         if(param1 == getview().userVo)
         {
            facade.removeMediator(this.getMediatorName());
         }
      }
      
      private function onSkillChange(param1:UserVO) : void
      {
         if(param1 == getview().userVo)
         {
            getview().onSkillChange(param1);
            param1.checkTakeSkill = true;
         }
      }
      
      private function transforming(param1:UserVO) : void
      {
         if(param1 == getview().userVo)
         {
            getview().transforming(param1);
         }
      }
      
      private function updateInfo(param1:UserVO) : void
      {
         if(param1 == getview().userVo)
         {
            getview().update(param1);
         }
      }
      
      public function getview() : RoleSkillView
      {
         return getViewComponent() as RoleSkillView;
      }
      
      override public function onRemove() : void
      {
         super.onRemove();
      }
   }
}

