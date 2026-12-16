package modules.giftBag.view
{
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.giftBag.model.GiftBagProxy;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class HelpFightMediator extends EventMediator
   {
      
      private var viewer:HelpFightView = new HelpFightView();
      
      private var proxy:GiftBagProxy;
      
      public function HelpFightMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = facade.retrieveProxy("GiftBagProxy") as GiftBagProxy;
         viewer.newAddEventListener("event-click",onClick);
      }
      
      protected function onClick(param1:MoonEvent) : void
      {
         proxy.getReward(param1.data);
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         var _loc2_:String = param1;
         if("btn_close" === _loc2_)
         {
            facade.sendNotification("CLOSE_MODULE");
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["helpFight","UPDATE_ITEM","UPDATE_MONEY"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "helpFight":
               container.addChild(viewer);
               viewer.update();
               break;
            case "UPDATE_ITEM":
            case "UPDATE_MONEY":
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

