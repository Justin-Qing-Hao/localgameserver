package modules.growthChallenge.view
{
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.growthChallenge.model.GrowthChallengeProxy;
   import org.puremvc.as3.interfaces.INotification;
   
   public class GCBuffMediator extends EventMediator
   {
      
      private var viewer:GCBuffView = new GCBuffView();
      
      private var proxy:GrowthChallengeProxy;
      
      public function GCBuffMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = facade.retrieveProxy("GrowthChallengeProxy") as GrowthChallengeProxy;
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         var _loc2_:Object = {"qId":GrowthChallengeProxy.helpVo.buffTaskId};
         proxy.commit(_loc2_);
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_GC_BUFF","close_gc_view","UPDATE_ITEM"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:MovieClip = param1.getBody() as MovieClip;
         switch(param1.getName())
         {
            case "close_gc_view":
               viewer.removeFromParent();
               break;
            case "OPEN_GC_BUFF":
               _loc2_.addChild(viewer);
               break;
            case "UPDATE_ITEM":
               if(viewer.parent)
               {
                  viewer.update();
               }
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

