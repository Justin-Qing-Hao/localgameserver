package modules.petQualityUp.view
{
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.petQualityUp.model.PetQualityUpProxy;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class SystemRecommendMediator extends EventMediator
   {
      
      private var viewer:SystemRecommendView = new SystemRecommendView();
      
      private var proxy:PetQualityUpProxy;
      
      public function SystemRecommendMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = facade.retrieveProxy("PetQualityUpProxy") as PetQualityUpProxy;
         viewer.newAddEventListener("event-click",onClick);
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         viewer.removeFromParent();
      }
      
      protected function onClick(param1:MoonEvent) : void
      {
         facade.sendNotification("CMD_SELECT_PET",param1.data,"FROM_SYSTEM");
         viewer.removeFromParent();
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_SYSTEM_CONTROL"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:String = param1.getName();
         if("OPEN_SYSTEM_CONTROL" === _loc2_)
         {
            container.addChild(viewer);
            viewer.setData(param1.getBody());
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

