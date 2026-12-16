package modules.midAutumn.view
{
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.midAutumn.model.MidAutumnProxy;
   import org.puremvc.as3.interfaces.INotification;
   
   public class MidRecordMediator extends EventMediator
   {
      
      private var viewer:MidRecordView = new MidRecordView();
      
      private var proxy:MidAutumnProxy;
      
      public function MidRecordMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = facade.retrieveProxy("MidAutumnProxy") as MidAutumnProxy;
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         viewer.removeFromParent();
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_MID_RECORD","UPDATE_MID_RECORD"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "OPEN_MID_RECORD":
               proxy.getLog();
               break;
            case "UPDATE_MID_RECORD":
               container.addChild(viewer);
               viewer.update(param1.getBody());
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

