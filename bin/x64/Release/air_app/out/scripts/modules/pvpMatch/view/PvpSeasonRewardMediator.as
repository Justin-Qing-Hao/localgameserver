package modules.pvpMatch.view
{
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.pvpMatch.model.PvpMatchProxy;
   import modules.pvpMatch.utils.PvpMatchConst;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class PvpSeasonRewardMediator extends EventMediator
   {
      
      private var viewer:PvpSeasonRewardView = new PvpSeasonRewardView();
      
      private var proxy:PvpMatchProxy;
      
      public function PvpSeasonRewardMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = facade.retrieveProxy("PvpMatchProxy") as PvpMatchProxy;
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
         return ["OPEN_PVP_REWARD_SEASON",PvpMatchConst.UPDATE_REWARD];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "OPEN_PVP_REWARD_SEASON":
               container.addChild(viewer);
               viewer.update();
               break;
            case PvpMatchConst.UPDATE_REWARD:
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

