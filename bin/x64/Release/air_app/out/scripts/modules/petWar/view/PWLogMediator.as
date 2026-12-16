package modules.petWar.view
{
   import flash.display.Sprite;
   import modules.EventMediator;
   import org.puremvc.as3.interfaces.INotification;
   
   public class PWLogMediator extends EventMediator
   {
      
      private var viewer:PWLogView = new PWLogView();
      
      public function PWLogMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         if(param1 == "btn_close")
         {
            viewer.removeFromParent();
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_LOG","CLOSE_VIEW"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "OPEN_LOG":
               container.addChild(viewer);
               break;
            case "CLOSE_VIEW":
               viewer.removeFromParent();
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

