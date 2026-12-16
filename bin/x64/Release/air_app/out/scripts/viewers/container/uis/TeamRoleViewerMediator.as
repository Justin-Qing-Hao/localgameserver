package viewers.container.uis
{
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.frame.MediatorBase;
   import models.vo.UserVO;
   import org.puremvc.as3.interfaces.INotification;
   
   public class TeamRoleViewerMediator extends MediatorBase
   {
      
      public static const NAME1:String = "TeamRoleViewerMediator1";
      
      public static const NAME2:String = "TeamRoleViewerMediator2";
      
      public static const NAME3:String = "TeamRoleViewerMediator3";
      
      public static const NAMES:Array = ["TeamRoleViewerMediator1","TeamRoleViewerMediator2","TeamRoleViewerMediator3"];
      
      public function TeamRoleViewerMediator(param1:String, param2:Object)
      {
         super(param1,param2);
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["nfPlayerInfoChange","NF_REMOVE_ROLE_SKILL"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:* = null;
         var _loc3_:* = null;
         switch(param1.getName())
         {
            case "nfPlayerInfoChange":
               updateInfo(param1.getBody() as UserVO);
               if(param1.getBody() && UserVO(param1.getBody()).exit && GameFrame.battleModelManager.levelInfo.Config.isHalo() == false)
               {
                  toRemove(param1.getBody() as UserVO);
               }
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
      
      private function updateInfo(param1:UserVO) : void
      {
         if(param1 == getview().userVo)
         {
            getview().update(param1);
         }
      }
      
      public function getview() : TeamRoleViewer
      {
         return getViewComponent() as TeamRoleViewer;
      }
      
      override public function onRemove() : void
      {
         super.onRemove();
      }
   }
}

