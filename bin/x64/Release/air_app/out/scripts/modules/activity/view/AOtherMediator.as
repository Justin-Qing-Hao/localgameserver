package modules.activity.view
{
   import flash.display.Sprite;
   import models.vo.module.ActivityCommon;
   import models.vo.module.ActivityVo;
   import modules.EventMediator;
   import org.puremvc.as3.interfaces.INotification;
   
   public class AOtherMediator extends EventMediator
   {
      
      private var viewer:AOtherView = new AOtherView();
      
      public function AOtherMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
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
         return [undefined,"OPEN_ACT_CONTENT_MEDIATOR"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:ActivityVo = null;
         var _loc3_:* = param1.getName();
         if("OPEN_ACT_CONTENT_MEDIATOR" === _loc3_)
         {
            _loc2_ = param1.getBody() as ActivityVo;
            viewer.removeFromParent();
            _loc3_ = _loc2_.id;
            if(ActivityCommon.xiongShouId === _loc3_)
            {
               container.addChild(viewer);
               viewer.setData(_loc2_);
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

