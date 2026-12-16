package modules.redPacket.view
{
   import com.ywxgame.models.manager.RedPacketManager;
   import flash.display.Sprite;
   import flash.utils.setTimeout;
   import modules.EventMediator;
   import modules.redPacket.model.RedPacketProxy;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class KaiHuLuMediator extends EventMediator
   {
      
      private var viewer:KaiHuLuView = new KaiHuLuView();
      
      private var proxy:RedPacketProxy;
      
      public function KaiHuLuMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = facade.retrieveProxy("RedPacketProxy") as RedPacketProxy;
         viewer.newAddEventListener("event-click",onClick);
      }
      
      protected function onClick(param1:MoonEvent) : void
      {
         proxy.buyShop(param1.data);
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
         else if(param1 == "btnFree")
         {
            if(viewer.hasNum1)
            {
               sendMeeage(0);
            }
         }
         else if(param1 == "btnOne")
         {
            if(viewer.hasNum2)
            {
               sendMeeage(2);
            }
         }
         else if(param1 == "btnMore")
         {
            if(viewer.hasNum2)
            {
               sendMeeage(3);
            }
         }
         else if(param1 == "btnShop")
         {
            proxy.openShop(7);
         }
      }
      
      protected function sendMeeage(param1:*) : void
      {
         var id:String;
         var param:Object;
         var time:int;
         var type:* = param1;
         proxy.isMoreOpen = false;
         id = RedPacketManager.getIns().getRecId;
         param = {
            "type":type,
            "id":id
         };
         if(type == 3)
         {
            facade.sendNotification("OPEN_BATCH_MEDIATOR",param);
         }
         else
         {
            time = 2;
            viewer.play();
            viewer.addCover(time);
            setTimeout(function():void
            {
               proxy.getRedGift(param);
            },time * 1000);
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_KAI_HULU","CMD_SHOW_ITEM","UPDATE_LIGHT_EFFECT","EffectPlayComplete"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
         switch(param1.getName())
         {
            case "OPEN_KAI_HULU":
               container.addChild(viewer);
               break;
            case "CMD_SHOW_ITEM":
            case "UPDATE_LIGHT_EFFECT":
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

