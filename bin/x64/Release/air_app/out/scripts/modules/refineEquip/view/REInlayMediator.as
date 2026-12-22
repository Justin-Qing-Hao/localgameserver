package modules.refineEquip.view
{
   import controllers.ClickRoleHead;
   import modules.utils.Unify;
   import flash.display.Sprite;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;

   public class REInlayMediator extends REAbcMediator
   {

      public function REInlayMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         viewer = new REInlayView();
         super(param1,viewer,param3);
         container = param2 as Sprite;
         viewer.newAddEventListener("change",onInlayMessage);
      }

      private function onInlayMessage(param1:MoonEvent) : void
      {
         viewer.addCover(0.5);
         var _loc2_:Object = param1.data;
         // 单机道具堆也有 entityId，必须按灵玉表判断，避免拖入时发送角色穿装备请求。
         if(_loc2_.entityId && !Unify.vo(_loc2_.itemId,"SpiritOrbAtt"))
         {
            if(_loc2_.isDown)
            {
               facade.sendNotification("CMD_PUT_DOWN_ITEM",{
                  "itemVo":_loc2_.itemVo,
                  "index":ClickRoleHead.index
               },"backpack");
            }
            else
            {
               facade.sendNotification("CMD_PUT_ON_ITEM",{
                  "itemVo":_loc2_.itemVo,
                  "index":ClickRoleHead.index
               },"backpack");
            }
         }
         else
         {
            delete _loc2_.itemVo;
            delete _loc2_.entityId;
            _loc2_.isDown = _loc2_.isDown ? 1 : 0;
            proxy.inlayOrUninlay(_loc2_);
         }
      }

      override public function listNotificationInterests() : Array
      {
         return ["CLOSE_VIEW_2","OPEN_INLAY_MEDIATOR","UPDATE_ITEM"];
      }

      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
         switch(param1.getName())
         {
            case "OPEN_INLAY_MEDIATOR":
               container.addChild(viewer);
               // 两个原皮肤占位按钮在旧版 McTabBar 外，角色选择由头像组件处理。
               viewer.getMc("p1").visible = false;
               viewer.getMc("p2").visible = false;
               break;
            case "UPDATE_ITEM":
               if(viewer.parent)
               {
                  viewer.updateView();
               }
         }
      }
   }
}
