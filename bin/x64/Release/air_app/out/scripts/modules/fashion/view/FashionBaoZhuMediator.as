package modules.fashion.view
{
   import com.ywxgame.face.IItemVo;
   import flash.display.Sprite;
   import models.vo.players.ItemVo;
   import modules.EventMediator;
   import modules.fashion.model.FashionProxy;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class FashionBaoZhuMediator extends EventMediator implements IItemVo
   {
      
      protected var viewer:FashionBaoZhuView;
      
      protected var proxy:FashionProxy;
      
      public function FashionBaoZhuMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         initViewer(param2);
         super(param1,viewer,param3);
         proxy = facade.retrieveProxy("FashionProxy") as FashionProxy;
      }
      
      protected function initViewer(param1:Object) : void
      {
         viewer = new FashionBaoZhuView();
         viewer.newAddEventListener("event-click",onSendMessage);
         container = param1 as Sprite;
      }
      
      protected function onSendMessage(param1:MoonEvent) : void
      {
         if(param1.data)
         {
            facade.sendNotification("CMD_ITEM_TRANSPOND",param1.data,"ITEM_TO_BAG");
         }
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         if(param1 == "btnSubmit")
         {
            proxy.baoZhuFashion(viewer.param);
         }
         else if(param1 == "btnMax")
         {
            viewer.setNumberMax();
         }
      }
      
      public function get itemVo() : ItemVo
      {
         return null;
      }
      
      public function set itemVo(param1:ItemVo) : void
      {
         if(viewer.parent)
         {
            viewer.itemVo = param1;
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_F_BAOZHU_MEDIATOR","CLOSE_VIEW","UPDATE_ROLE_HEAD","UPDATE_BAOZHU"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "CLOSE_VIEW":
               viewer.removeFromParent();
               viewer.clearData();
               break;
            case "OPEN_F_BAOZHU_MEDIATOR":
               container.addChild(viewer);
               break;
            case "UPDATE_ROLE_HEAD":
            case "UPDATE_BAOZHU":
               if(viewer.parent)
               {
                  viewer.clearData();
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

