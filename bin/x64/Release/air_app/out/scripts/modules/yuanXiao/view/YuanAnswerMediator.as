package modules.yuanXiao.view
{
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.yuanXiao.model.YuanXiaoProxy;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class YuanAnswerMediator extends EventMediator
   {
      
      private var viewer:YuanAnswerView = new YuanAnswerView();
      
      private var proxy:YuanXiaoProxy;
      
      public function YuanAnswerMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         viewer.newAddEventListener("event-click",onSendMessage);
         proxy = facade.retrieveProxy("YuanXiaoProxy") as YuanXiaoProxy;
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         proxy.answer(param1.data);
         viewer.removeFromParent();
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_YUAN_ANSWER"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:String = param1.getName();
         if("OPEN_YUAN_ANSWER" === _loc2_)
         {
            container.addChild(viewer);
            viewer.setData(param1.getBody());
         }
      }
      
      override public function onRemove() : void
      {
         viewer.removeFromParent(true);
         viewer = null;
         super.onRemove();
      }
   }
}

