package modules.growthChallenge.view
{
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import models.configs.CommonConfig;
   import modules.EventMediator;
   import modules.growthChallenge.model.GrowthChallengeProxy;
   import modules.newPlayerTask.model.NewPlayerTaskProxy;
   import modules.newPlayerTask.view.NPContentMediator;
   import modules.newPlayerTask.view.NPRewardMediator;
   import modules.newPlayerTask.view.NPShopMediator;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class GCNewPlayerMediator extends EventMediator
   {
      
      private var viewer:GCNewPlayerView = new GCNewPlayerView();
      
      private var proxy:GrowthChallengeProxy;
      
      public function GCNewPlayerMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         viewer.newAddEventListener("event-click",onSendMessage);
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         facade.sendNotification("CLOSE_VIEW");
         if(param1.data <= CommonConfig.newPlayerTask)
         {
            facade.sendNotification("OPEN_NP_CONTENT",param1.data);
            facade.sendNotification("OPEN_NP_REWARD",param1.data);
         }
         else
         {
            facade.sendNotification("OPEN_NP_SHOP");
         }
      }
      
      override public function onRegister() : void
      {
         facade.registerProxy(new NewPlayerTaskProxy(null,"GCNew"));
         facade.registerMediator(new NPRewardMediator("NP_REWARD_MEDIATOR",viewComponent.content,"growthChallenge"));
         facade.registerMediator(new NPContentMediator("NP_CONTENT_MEDIATOR",viewComponent.content,"growthChallenge"));
         facade.registerMediator(new NPShopMediator("NP_SHOW_MEDIATOR",viewComponent.content,"growthChallenge"));
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_NEW_PLAYER","close_gc_view","UPDATE_ITEM"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:MovieClip = param1.getBody() as MovieClip;
         switch(param1.getName())
         {
            case "close_gc_view":
               viewer.removeFromParent();
               break;
            case "OPEN_NEW_PLAYER":
               _loc2_.addChild(viewer);
               break;
            case "UPDATE_ITEM":
               if(viewer.parent)
               {
                  viewer.updateGetIcon();
               }
         }
      }
      
      override public function onRemove() : void
      {
         facade.removeMediator("NP_REWARD_MEDIATOR");
         facade.removeMediator("NP_CONTENT_MEDIATOR");
         facade.removeMediator("NP_SHOW_MEDIATOR");
         viewer.removeFromParent(true);
         viewer = null;
         container = null;
      }
   }
}

