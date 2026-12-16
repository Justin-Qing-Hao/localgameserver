package modules.fashion.view
{
   import flash.display.Sprite;
   import models.vo.players.ItemVo;
   import org.puremvc.as3.interfaces.INotification;
   
   public class FashionResolveMediator extends FashionCompoundMediator
   {
      
      public function FashionResolveMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         initViewer(param2);
         super(param1,viewer,param3);
      }
      
      override protected function initViewer(param1:Object) : void
      {
         if(viewer == null)
         {
            viewer = new FashionResolveView();
            container = param1 as Sprite;
            viewer.newAddEventListener("event-click",onSendMessage);
         }
      }
      
      override public function set itemVo(param1:ItemVo) : void
      {
         if(viewer.parent)
         {
            viewer.itemVo = param1;
         }
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         var btnName:String = param1;
         if(viewer.hasParam)
         {
            viewer.againSure(428).backFunction = (function():*
            {
               var back:Function;
               return back = function():void
               {
                  proxy.resolveFashion(viewer.param);
               };
            })();
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_F_RESOLVE_MEDIATOR","ITEM_DRAG","CLOSE_VIEW","UPDATE_FASION","CLEAR_ITEM","UPDATE_ROLE_HEAD"];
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
            case "OPEN_F_RESOLVE_MEDIATOR":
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
                  viewer.alert(427,"请先脱下时装后再分解");
                  facade.sendNotification("CLOSE_LIGHT");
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

