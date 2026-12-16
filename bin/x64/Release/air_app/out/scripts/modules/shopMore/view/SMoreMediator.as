package modules.shopMore.view
{
   import com.ywxgame.models.manager.UnionManager;
   import flash.display.Sprite;
   import models.vo.module.ShopMoreVo;
   import modules.EventMediator;
   import modules.shop.model.ShopProxy;
   import modules.union.model.UnionProxy;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class SMoreMediator extends EventMediator
   {
      
      private var viewer:SMoreView = new SMoreView();
      
      private var proxy:ShopProxy;
      
      private var vo:ShopMoreVo;
      
      public function SMoreMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = facade.retrieveProxy("ShopProxy") as ShopProxy;
         viewer.newAddEventListener("event-click",onClick);
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         if(param1 == "btn_close")
         {
            viewer.removeFromParent();
         }
      }
      
      protected function onClick(param1:MoonEvent) : void
      {
         var _loc2_:UnionProxy = null;
         if(UnionManager.getIns().hasUnion)
         {
            vo = param1.data as ShopMoreVo;
            _loc2_ = new UnionProxy();
            _loc2_.getUnionInfo({"leagueId":UnionManager.getIns().myUnionId});
         }
         else
         {
            proxy.openModule("union",null,true);
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_SHOP_MORE","GET_UNION_INFO"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "OPEN_SHOP_MORE":
               container.addChild(viewer);
               break;
            case "GET_UNION_INFO":
               proxy.openModule("shop",vo.shopType,true);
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

