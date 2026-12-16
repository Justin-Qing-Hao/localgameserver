package modules.campAgainst.view
{
   import com.ywxgame.models.manager.ActivityManager;
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.campAgainst.model.CampAgainstProxy;
   import org.puremvc.as3.interfaces.INotification;
   
   public class CACountMediator extends EventMediator
   {
      
      private var viewer:CACountView = new CACountView();
      
      private var proxy:CampAgainstProxy;
      
      public function CACountMediator(param1:String = null, param2:Object = null, param3:String = null)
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
            proxy.turnCount({});
            viewer.addCover(4);
         }
         else if(param1 == "btn_open")
         {
            proxy.openModule(ActivityManager.getIns().campAgainstHelp.openModule,null,true);
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_COUNT","TURN_COUNT"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "OPEN_COUNT":
               container.addChild(viewer);
               break;
            case "TURN_COUNT":
               viewer.start(param1.getBody());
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

