package modules.minYearTogether.view
{
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.minYearTogether.model.MYTProxy;
   import org.puremvc.as3.interfaces.INotification;
   
   public class MYTCardMediator extends EventMediator
   {
      
      private var viewer:MYTCardView = new MYTCardView();
      
      private var proxy:MYTProxy;
      
      public function MYTCardMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = facade.retrieveProxy("MYTProxy") as MYTProxy;
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         if(param1 === "btn_getReward")
         {
            proxy.getCardReward(viewer.param);
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_MYT_CARD","UPDATE_ITEM","CLOSE_VIEW"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "CLOSE_VIEW":
               viewer.removeFromParent();
               break;
            case "OPEN_MYT_CARD":
               container.addChild(viewer);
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

