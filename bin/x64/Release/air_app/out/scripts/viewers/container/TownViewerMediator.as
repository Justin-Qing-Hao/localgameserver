package viewers.container
{
   import models.vo.TownParam;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class TownViewerMediator extends Mediator
   {
      
      public static const NAME:String = "TownViewerMediator";
      
      private var _viewer:TownViewer;
      
      public function TownViewerMediator(param1:Object = null)
      {
         super("TownViewerMediator",param1);
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["nfGoToTown"];
      }
      
      override public function onRegister() : void
      {
         super.onRegister();
         _viewer = viewComponent as TownViewer;
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:TownParam = null;
         var _loc3_:String = param1.getName();
         if("nfGoToTown" === _loc3_)
         {
            _loc2_ = param1.getBody() as TownParam;
            if(_loc2_)
            {
               viewComponent.changeTownMap(_loc2_);
            }
         }
      }
      
      override public function onRemove() : void
      {
         super.onRemove();
      }
   }
}

