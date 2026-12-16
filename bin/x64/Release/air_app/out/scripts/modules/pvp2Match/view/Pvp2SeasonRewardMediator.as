package modules.pvp2Match.view
{
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.pvp2Match.model.Pvp2MatchProxy;
   import modules.pvp2Match.utils.Pvp2MatchConst;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class Pvp2SeasonRewardMediator extends EventMediator
   {
      
      private var viewer:Pvp2SeasonRewardView = new Pvp2SeasonRewardView();
      
      private var proxy:Pvp2MatchProxy;
      
      public function Pvp2SeasonRewardMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = facade.retrieveProxy("Pvp2MathProxy") as Pvp2MatchProxy;
         viewer.newAddEventListener("event-click",onClick);
      }
      
      protected function onClick(param1:MoonEvent) : void
      {
         proxy.getReward(param1.data);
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
         return ["OPEN_PVP_REWARD_SEASON",Pvp2MatchConst.UPDATE_REWARD];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "OPEN_PVP_REWARD_SEASON":
               container.addChild(viewer);
               viewer.update();
               break;
            case Pvp2MatchConst.UPDATE_REWARD:
               if(viewer.parent)
               {
                  viewer.update();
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

