package viewers.container.uis
{
   import com.wdcgame.frame.MediatorBase;
   import flash.events.Event;
   import models.vo.UserVO;
   import org.puremvc.as3.interfaces.INotification;
   
   public class PetInfoViewerMediator extends MediatorBase
   {
      
      public static const NAME1:String = "PetInfoViewerMediator11";
      
      public static const NAME2:String = "PetInfoViewerMediator12";
      
      public static const NAMES:Array = ["PetInfoViewerMediator11","PetInfoViewerMediator12","PetInfoViewerMediator13","PetInfoViewerMediator21","PetInfoViewerMediator22","PetInfoViewerMediator23"];
      
      private var currFrame:int = 0;
      
      public function PetInfoViewerMediator(param1:String, param2:Object)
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
            this.currFrame++;
            if(this.currFrame < 2)
            {
               return;
            }
            this.currFrame -= 2;
            getview().update(param1);
         }
      }
      
      private function remove(param1:UserVO) : void
      {
         if(param1 == getview().userVo)
         {
            facade.removeMediator(this.getMediatorName());
         }
      }
      
      public function getview() : PetInfoViewer
      {
         return getViewComponent() as PetInfoViewer;
      }
      
      override public function onRemove() : void
      {
         super.onRemove();
      }
   }
}

