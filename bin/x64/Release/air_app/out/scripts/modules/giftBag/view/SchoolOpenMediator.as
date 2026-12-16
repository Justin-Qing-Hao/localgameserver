package modules.giftBag.view
{
   import flash.display.Sprite;
   import localfix.LocalActivityUI;
   import models.vo.module.ShopVo;
   import modules.EventMediator;
   import modules.giftBag.model.GiftBagProxy;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class SchoolOpenMediator extends EventMediator
   {
      
      private var viewer:SchoolOpenView = new SchoolOpenView();
      
      private var proxy:GiftBagProxy;
      
      public function SchoolOpenMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = facade.retrieveProxy("GiftBagProxy") as GiftBagProxy;
         viewer.newAddEventListener("event-click",onClick);
      }
      
      protected function onClick(param1:MoonEvent) : void
      {
         var e:MoonEvent;
         var shopId:int;
         var vo:ShopVo;
         var str:String;
         LocalActivityUI.claimGift(proxy,param1.data);
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         if(param1 == "btn_close")
         {
            facade.sendNotification("CLOSE_MODULE");
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["SCHOOL_OPEN_OPEN","UPDATE_MONEY","UPDATE_ITEM"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "SCHOOL_OPEN_OPEN":
               container.addChild(viewer);
               break;
            case "UPDATE_MONEY":
            case "UPDATE_ITEM":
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

