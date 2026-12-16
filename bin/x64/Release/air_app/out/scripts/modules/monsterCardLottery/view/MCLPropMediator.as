package modules.monsterCardLottery.view
{
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.monsterCardLottery.model.MCLProxy;
   import org.puremvc.as3.interfaces.INotification;
   
   public class MCLPropMediator extends EventMediator
   {
      
      private var viewer:MCLPropView = new MCLPropView();
      
      private var proxy:MCLProxy;
      
      public function MCLPropMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = facade.retrieveProxy("MCLProxy") as MCLProxy;
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         if(viewer.hasEmptyBag)
         {
            proxy.getReward({"id":viewer.id});
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_MCL_PROP","UPDATE_DATA","UPDATE_ITEM"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "OPEN_MCL_PROP":
               container.addChild(viewer);
               break;
            case "UPDATE_DATA":
               viewer.setData(param1.getBody());
               break;
            case "UPDATE_ITEM":
               viewer.updateText();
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

