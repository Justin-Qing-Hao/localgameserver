package modules.fashion.view
{
   import flash.display.Sprite;
   import models.vo.module.ItemVoManager;
   import modules.EventMediator;
   import modules.fashion.model.FashionProxy;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class FashionBatchMediator extends EventMediator
   {
      
      protected var viewer:FashionBatchView;
      
      protected var proxy:FashionProxy;
      
      public function FashionBatchMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         initViewer(param2);
         super(param1,viewer,param3);
         proxy = facade.retrieveProxy("FashionProxy") as FashionProxy;
      }
      
      protected function initViewer(param1:Object) : void
      {
         viewer = new FashionBatchView();
         viewer.newAddEventListener("event-click",onSendMessage);
         container = param1 as Sprite;
      }
      
      protected function onSendMessage(param1:MoonEvent) : void
      {
         if(param1.data)
         {
            proxy.compoundBatch(param1.data);
         }
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         var backFun:*;
         var btnName:String = param1;
         if(btnName == "btn_close")
         {
            viewer.removeFromParent();
            return;
         }
         if(viewer.hasParam)
         {
            backFun = function():void
            {
               proxy.compound(viewer.param);
            };
            if(viewer.expRemain > 0)
            {
               viewer.againSure(0,ItemVoManager.getIns().getTipIdAndReplace(265,"num",viewer.expRemain)).backFunction = backFun;
            }
            else
            {
               backFun();
            }
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_F_BATCH_MEDIATOR","UPDATE_FASION"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "OPEN_F_BATCH_MEDIATOR":
               container.addChild(viewer);
               viewer.setData(param1.getBody());
               break;
            case "UPDATE_FASION":
               if(viewer.parent)
               {
                  viewer.update();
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

