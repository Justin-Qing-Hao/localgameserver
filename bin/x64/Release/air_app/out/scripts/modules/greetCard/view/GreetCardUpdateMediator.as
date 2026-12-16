package modules.greetCard.view
{
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.greetCard.model.GreetCardProxy;
   import org.puremvc.as3.interfaces.INotification;
   
   public class GreetCardUpdateMediator extends EventMediator
   {
      
      private var viewer:GreetCardUpdateView = new GreetCardUpdateView();
      
      private var proxy:GreetCardProxy;
      
      public function GreetCardUpdateMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = facade.retrieveProxy("GreetCardProxy") as GreetCardProxy;
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         if(param1 == "btn_close")
         {
            viewer.removeFromParent();
         }
         else
         {
            proxy.updateLevel({"itemId":viewer.itemId});
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_ITEM","UPDATE_ITEM"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "OPEN_ITEM":
               container.addChild(viewer);
               viewer.setData(param1.getBody());
               break;
            case "UPDATE_ITEM":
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

