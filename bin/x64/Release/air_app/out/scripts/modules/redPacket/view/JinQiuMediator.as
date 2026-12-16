package modules.redPacket.view
{
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.redPacket.model.RedPacketProxy;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class JinQiuMediator extends EventMediator
   {
      
      private var viewer:JinQiuView = new JinQiuView();
      
      private var proxy:RedPacketProxy;
      
      private var param:Object;
      
      public function JinQiuMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = facade.retrieveProxy("RedPacketProxy") as RedPacketProxy;
         viewer.newAddEventListener("change",onSendMessage);
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         param = param1.data;
         if(param.type == 3)
         {
            facade.sendNotification("OPEN_BATCH_MEDIATOR",param);
         }
         else
         {
            proxy.isMoreOpen = false;
            proxy.getRedGift(param);
         }
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         if(param1 == "btn_close")
         {
            proxy.closeModule("redPacket");
         }
         else if(param1 == "btn_logPanel")
         {
            facade.sendNotification("OPEN_RED_LOG");
         }
         else if(param1 == "btn_recharge")
         {
            Unify.goTopUp();
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_JIN_QIU","CMD_SHOW_ITEM","UPDATE_LIGHT_EFFECT","EffectPlayComplete"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
         switch(param1.getName())
         {
            case "OPEN_JIN_QIU":
               container.addChild(viewer);
               break;
            case "CMD_SHOW_ITEM":
            case "UPDATE_LIGHT_EFFECT":
               if(viewer.parent)
               {
                  viewer.update();
               }
               break;
            case "EffectPlayComplete":
               if(viewer.parent)
               {
                  viewer.showAni();
                  proxy.isMoreOpen = false;
                  proxy.getRedGift(param);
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

