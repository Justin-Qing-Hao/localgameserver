package modules.pvp2Match.view
{
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.pvp2Match.model.Pvp2MatchProxy;
   import org.puremvc.as3.interfaces.INotification;
   
   public class Pvp2LogMediator extends EventMediator
   {
      
      private var viewer:Pvp2LogView = new Pvp2LogView();
      
      private var proxy:Pvp2MatchProxy;
      
      public function Pvp2LogMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = facade.retrieveProxy("Pvp2MathProxy") as Pvp2MatchProxy;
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
         return ["OPEN_PVP_LOG","CLOSE_VIEW"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "OPEN_PVP_LOG":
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

