package viewers.container.uis
{
   import com.wdcgame.frame.MediatorBase;
   import flash.events.Event;
   import models.managers.BattleModelManager;
   import models.vo.UserVO;
   import org.puremvc.as3.interfaces.INotification;
   
   public class PetPKInfoViewerMediator extends MediatorBase
   {
      
      public static const NAME1:String = "PetPKInfoViewerMediator11";
      
      public static const NAME2:String = "PetPKInfoViewerMediator12";
      
      public static const NAMES:Array = ["PetPKInfoViewerMediator11","PetPKInfoViewerMediator12","PetPKInfoViewerMediator13","PetPKInfoViewerMediator21","PetPKInfoViewerMediator22","PetPKInfoViewerMediator23"];
      
      public function PetPKInfoViewerMediator(param1:String, param2:Object)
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
         return ["nfPlayerInfoChange","nfChangeRole","nfGoToTown","nfUpdateHorseList","nfAddBuff","nfDelBuff","nfRemovePet"];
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
            case "nfRemovePet":
               remove(param1.getBody() as UserVO);
               break;
            case "nfAddBuff":
               getview().addBuff(param1.getBody());
               break;
            case "nfDelBuff":
               getview().delBuff(param1.getBody());
         }
      }
      
      private function updateInfo(param1:UserVO) : void
      {
         if(param1 == getview().userVo)
         {
            getview().update(param1);
         }
         if(BattleModelManager.getIns().levelInfo && BattleModelManager.getIns().levelInfo.test1000)
         {
            if(param1.Id == getview().userVo.Id)
            {
               getview().update(param1);
            }
         }
      }
      
      private function remove(param1:UserVO) : void
      {
         if(param1 == getview().userVo)
         {
            facade.removeMediator(this.getMediatorName());
         }
      }
      
      public function getview() : PetPKInfoViewer
      {
         return getViewComponent() as PetPKInfoViewer;
      }
      
      override public function onRemove() : void
      {
         super.onRemove();
      }
   }
}

