package modules.petWorldCup.view
{
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.petWorldCup.model.PetWorldCupProxy;
   import org.puremvc.as3.interfaces.INotification;
   
   public class PwcRuleMediator extends EventMediator
   {
      
      private var viewer:PwcRuleView = new PwcRuleView();
      
      private var proxy:PetWorldCupProxy;
      
      public function PwcRuleMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = facade.retrieveProxy("PetWorldCupProxy") as PetWorldCupProxy;
      }
      
      override protected function buttonHandler(param1:String) : void
      {
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_PWC_RULE","CLOSE_PWC_VIEW"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "CLOSE_PWC_VIEW":
               viewer.removeFromParent();
               break;
            case "OPEN_PWC_RULE":
               container.addChild(viewer);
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

