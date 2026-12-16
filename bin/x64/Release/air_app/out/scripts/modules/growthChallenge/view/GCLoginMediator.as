package modules.growthChallenge.view
{
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.growthChallenge.model.GrowthChallengeProxy;
   import modules.loginReward.model.LoginRewardProxy;
   import org.puremvc.as3.interfaces.INotification;
   
   public class GCLoginMediator extends EventMediator
   {
      
      private var viewer:GCLoginView = new GCLoginView();
      
      private var proxy:GrowthChallengeProxy;
      
      public function GCLoginMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = facade.retrieveProxy("GrowthChallengeProxy") as GrowthChallengeProxy;
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         var _loc2_:LoginRewardProxy = null;
         if(param1 == "btn_getReward")
         {
            _loc2_ = new LoginRewardProxy();
            _loc2_.getReward({"loginAct":viewer.actId});
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_GC_LOGIN","close_gc_view","UPDATE_ITEM"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:MovieClip = param1.getBody() as MovieClip;
         switch(param1.getName())
         {
            case "close_gc_view":
               viewer.removeFromParent();
               break;
            case "UPDATE_ITEM":
               if(viewer.parent)
               {
                  viewer.update();
               }
               break;
            case "OPEN_GC_LOGIN":
               _loc2_.addChild(viewer);
         }
      }
      
      override public function onRemove() : void
      {
         viewer.removeFromParent(true);
         viewer = null;
         container = null;
      }
   }
}

