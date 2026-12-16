package modules.magicWeapon.view
{
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.magicWeapon.model.MagicWeaponProxy;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class MagicStrongMediator extends EventMediator
   {
      
      private var viewer:MagicStrongView = new MagicStrongView();
      
      private var bagType:int;
      
      private var proxy:MagicWeaponProxy;
      
      public function MagicStrongMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = facade.retrieveProxy("MagicWeaponProxy") as MagicWeaponProxy;
         viewer.newAddEventListener("event-click",onClick);
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         var btnName:String = param1;
         if(btnName == "btn_close")
         {
            viewer.removeFromParent();
         }
         else if(btnName == "btn_sure")
         {
            if(viewer.isCan)
            {
               proxy.againSure(0,viewer.tips).backFunction = function():void
               {
                  onSendMessage(2);
                  viewer.removeFromParent();
               };
            }
         }
      }
      
      protected function onClick(param1:MoonEvent) : void
      {
         onSendMessage(1);
      }
      
      protected function onSendMessage(param1:int) : void
      {
         if(param1 == 1)
         {
            proxy.strongTry(viewer.param);
         }
         else
         {
            proxy.strongSure(viewer.param);
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_STRONG_MEDIATOR","scene.magicWeaponHandler.tryResetLuckyAttr","UPDATE_DATA","UPDATE_ITEMVO"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "UPDATE_DATA":
               viewer.setData(param1.getBody());
               break;
            case "UPDATE_ITEMVO":
               if(viewer.parent)
               {
                  viewer.updateItemVo(param1.getBody());
               }
               break;
            case "scene.magicWeaponHandler.tryResetLuckyAttr":
               viewer.updateByObject({"newMagicWeapon":param1.getBody()});
               break;
            case "OPEN_STRONG_MEDIATOR":
               container.addChild(viewer);
               viewer.updateItemVo(param1.getBody());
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

