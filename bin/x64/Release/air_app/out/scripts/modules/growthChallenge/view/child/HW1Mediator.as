package modules.growthChallenge.view.child
{
   import com.ywxgame.models.manager.BagModelManager;
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.growthChallenge.model.GrowthChallengeProxy;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class HW1Mediator extends EventMediator
   {
      
      private var viewer:HW1View = new HW1View();
      
      private var proxy:GrowthChallengeProxy;
      
      public function HW1Mediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = facade.retrieveProxy("GrowthChallengeProxy") as GrowthChallengeProxy;
         viewer.newAddEventListener("event-click",onClick);
      }
      
      protected function onClick(param1:MoonEvent) : void
      {
         proxy.getReward(param1.data);
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         super.buttonHandler(param1);
         if(param1 == "btnBuyWelfare")
         {
            facade.sendNotification("BUY_WELFARE");
         }
         else if(param1 == "btnGetReward")
         {
            if(BagModelManager.getIns().useItems.hasEmptyNum == 0)
            {
               viewer.alert(664);
               return;
            }
            if(BagModelManager.getIns().commonItems.hasEmptyNum == 0)
            {
               viewer.alert(663);
               return;
            }
            if(BagModelManager.getIns().feathers.hasEmptyNum == 0)
            {
               viewer.alert(83);
               return;
            }
            facade.sendNotification("GET_REWARD",1);
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_HW1","close_gc_view_task","UPDATE_ITEM"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "close_gc_view_task":
               viewer.removeFromParent();
               break;
            case "OPEN_HW1":
               container.addChild(viewer);
               break;
            case "UPDATE_ITEM":
               viewer.update();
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

