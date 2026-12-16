package modules.pvp2Match.view
{
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.pvp2Match.model.Pvp2MatchProxy;
   import org.puremvc.as3.interfaces.INotification;
   
   public class Pvp2LoadMediator extends EventMediator
   {
      
      private var viewer:Pvp2LoadView = new Pvp2LoadView();
      
      private var proxy:Pvp2MatchProxy;
      
      public function Pvp2LoadMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = facade.retrieveProxy("Pvp2MathProxy") as Pvp2MatchProxy;
      }
      
      override protected function buttonHandler(param1:String) : void
      {
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_PVP_LOAD","PVP_LOAD","onPingWaitingRoom"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "OPEN_PVP_LOAD":
               container.addChild(viewer);
               viewer.showTime();
               break;
            case "PVP_LOAD":
               viewer.percent(param1.getBody());
               break;
            case "onPingWaitingRoom":
               if(viewer.parent)
               {
                  viewer.updateWeb(param1.getBody());
               }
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

