package modules.campAgainst.view
{
   import com.ywxgame.models.manager.ActivityManager;
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.campAgainst.model.CampAgainstProxy;
   import org.puremvc.as3.interfaces.INotification;
   
   public class CAWhoMediator extends EventMediator
   {
      
      private var viewer:CAWhoView = new CAWhoView();
      
      private var proxy:CampAgainstProxy;
      
      public function CAWhoMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = facade.retrieveProxy("CampAgainstProxy") as CampAgainstProxy;
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         if(param1 == "btn_close")
         {
            viewer.removeFromParent();
         }
         else if(param1 == "btn_start")
         {
            proxy.turnWho({});
            viewer.addCover(4);
         }
         else if(param1 == "btn_open")
         {
            proxy.openModule(ActivityManager.getIns().campAgainstHelp.openModule,null,true);
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_WHO","TURN_WHO"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "OPEN_WHO":
               container.addChild(viewer);
               break;
            case "TURN_WHO":
               viewer.start();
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

