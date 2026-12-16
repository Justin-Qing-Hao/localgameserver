package modules.halo.view
{
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.halo.model.HaloProxy;
   import org.puremvc.as3.interfaces.INotification;
   
   public class HaloTrainMediator extends EventMediator
   {
      
      private var viewer:HaloTrainView = new HaloTrainView();
      
      private var proxy:HaloProxy;
      
      public function HaloTrainMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = facade.retrieveProxy("HaloProxy") as HaloProxy;
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         if(param1 == "btn_active")
         {
            if(viewer.hasCan)
            {
               proxy.train({"trainId":viewer.trainId});
            }
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_TRAIN","CLOSE_VIEW","UPDATE_HALO","UPDATE_ATTR"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "CLOSE_VIEW":
               viewer.removeFromParent();
               break;
            case "OPEN_TRAIN":
               container.addChild(viewer);
               break;
            case "UPDATE_HALO":
               viewer.updateData(param1.getBody());
               break;
            case "UPDATE_ATTR":
               viewer.update();
         }
      }
      
      override public function onRemove() : void
      {
         viewer.dispose();
         viewer = null;
         container = null;
      }
   }
}

