package modules.stove.view
{
   import com.greensock.TweenLite;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import flash.utils.clearTimeout;
   import flash.utils.setTimeout;
   import modules.EventMediator;
   import org.puremvc.as3.interfaces.INotification;
   
   public class StoveShowMediator extends EventMediator
   {
      
      private var viewer:StoveShowView = new StoveShowView();
      
      private var timeId:Number;
      
      public function StoveShowMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         viewer.addEventListener("click",onClose);
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_SHOW_MEDIATOR"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var notification:INotification = param1;
         var _loc2_:String = notification.getName();
         if("OPEN_SHOW_MEDIATOR" === _loc2_)
         {
            viewer.setData(notification.getBody());
            if(viewer.isSuccess)
            {
               container.addChild(viewer);
               viewer.alpha = 0;
               setTimeout((function():*
               {
                  var delay:Function;
                  return delay = function():void
                  {
                     TweenLite.to(viewer,1,{"alpha":1});
                  };
               })(),1000);
               timeId = setTimeout((function():*
               {
                  var delay:Function;
                  return delay = function():void
                  {
                     if(viewer)
                     {
                        TweenLite.to(viewer,1,{
                           "alpha":0,
                           "onComplete":(function():*
                           {
                              var onCom:Function;
                              return onCom = function():void
                              {
                                 viewer.removeFromParent();
                              };
                           })()
                        });
                     }
                  };
               })(),3000);
            }
         }
      }
      
      protected function onClose(param1:MouseEvent = null) : void
      {
         if(viewer.alpha == 1)
         {
            clearTimeout(timeId);
            viewer.removeFromParent();
         }
      }
      
      override public function onRemove() : void
      {
         viewer.removeEventListener("click",onClose);
         viewer.dispose();
         viewer = null;
         container = null;
      }
   }
}

