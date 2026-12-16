package viewers.container.uis
{
   import flash.events.Event;
   import models.constants.BattleConst;
   import models.vo.UserVO;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class RoleInfoViewerMediator extends Mediator
   {
      
      public static const NAME1:String = "RoleInfoViewerMediator1";
      
      public static const NAME2:String = "RoleInfoViewerMediator2";
      
      public static const NAME3:String = "RoleInfoViewerMediator3";
      
      public static const NAME4:String = "RoleInfoViewerMediator4";
      
      public static const OTHER_NAME1:String = "OTHER_NAME1";
      
      public static const NAMES:Array = ["RoleInfoViewerMediator1","RoleInfoViewerMediator2","RoleInfoViewerMediator3","RoleInfoViewerMediator4"];
      
      private var _lastUpdateTime:int = 3;
      
      public function RoleInfoViewerMediator(param1:String, param2:Object)
      {
         super(param1,param2);
      }
      
      override public function onRegister() : void
      {
         super.onRegister();
      }
      
      protected function onAddTOStage(param1:Event) : void
      {
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["nfPlayerInfoChange","nfChangeRole","nfGoToTown","nfUpdateHorseList","nfAddBuff","nfDelBuff","nfAddMazeState",BattleConst.NF_RELEASE_WING_SKILL];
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
            case "nfChangeRole":
               break;
            case "nfAddBuff":
               getview().addBuff(param1.getBody());
               break;
            case "nfAddMazeState":
               getview().addMazeState(param1.getBody());
               break;
            case "nfDelBuff":
               getview().delBuff(param1.getBody());
               break;
            case BattleConst.NF_RELEASE_WING_SKILL:
               getview().releaseWingSkill(param1.getBody() as UserVO);
         }
      }
      
      private function updateInfo(param1:UserVO) : void
      {
         if(param1 == getview().userVo)
         {
            getview().update(param1);
         }
      }
      
      public function getview() : *
      {
         return getViewComponent();
      }
      
      override public function onRemove() : void
      {
         super.onRemove();
      }
   }
}

