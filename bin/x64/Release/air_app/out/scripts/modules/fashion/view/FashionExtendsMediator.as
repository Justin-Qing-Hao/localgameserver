package modules.fashion.view
{
   import flash.display.Sprite;
   import models.vo.module.ItemVoManager;
   import org.puremvc.as3.interfaces.INotification;
   
   public class FashionExtendsMediator extends FashionCompoundMediator
   {
      
      public function FashionExtendsMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         initViewer(param2);
         super(param1,viewer,param3);
      }
      
      override protected function initViewer(param1:Object) : void
      {
         if(viewer == null)
         {
            viewer = new FashionExtendsView();
            container = param1 as Sprite;
            viewer.newAddEventListener("event-click",onSendMessage);
         }
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         var backFun:*;
         var btnName:String = param1;
         if(viewer.hasParam)
         {
            backFun = function():void
            {
               proxy.extendsFashion(viewer.param);
            };
            if(viewer.expRemain > 0)
            {
               viewer.againSure(0,ItemVoManager.getIns().getTipIdAndReplace(933,"num",viewer.expRemain)).backFunction = backFun;
            }
            else
            {
               backFun();
            }
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_F_EXTENDS_MEDIATOR","ITEM_DRAG","CLOSE_VIEW","UPDATE_FASION","CLEAR_ITEM","UPDATE_ROLE_HEAD"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "CLOSE_VIEW":
               viewer.removeFromParent();
               viewer.clearData();
               break;
            case "CLEAR_ITEM":
               if(viewer.parent)
               {
                  viewer.clearReturnData();
               }
               break;
            case "OPEN_F_EXTENDS_MEDIATOR":
               container.addChild(viewer);
               break;
            case "UPDATE_FASION":
               if(viewer.parent)
               {
                  viewer.update();
               }
               break;
            case "ITEM_DRAG":
               if(viewer.parent)
               {
                  viewer.setData(param1.getBody());
               }
               break;
            case "UPDATE_ROLE_HEAD":
               viewer.clearData();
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

