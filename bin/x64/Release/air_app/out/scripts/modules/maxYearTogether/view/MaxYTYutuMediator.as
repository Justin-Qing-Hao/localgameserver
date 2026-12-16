package modules.maxYearTogether.view
{
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.task.model.TaskProxy;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class MaxYTYutuMediator extends EventMediator
   {
      
      private var viewer:MaxYTYutuView = new MaxYTYutuView();
      
      private var proxy:TaskProxy;
      
      public function MaxYTYutuMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = new TaskProxy();
         viewer.newAddEventListener("complete",onComplete);
      }
      
      protected function onComplete(param1:MoonEvent) : void
      {
         var _loc2_:Object = param1.data;
         if(_loc2_.hasOwnProperty("id"))
         {
            proxy.commit({"qId":_loc2_.id});
         }
         else
         {
            proxy.openModule(_loc2_.open,_loc2_.param,true);
         }
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         if(param1 == "btnCoin")
         {
            proxy.commit(viewer.coinParam);
         }
         else if(param1 == "btnAllKey")
         {
            proxy.addProgress(viewer.progressParam);
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_YUTU","CLOSE_VIEW","UPDATE_ITEM"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "CLOSE_VIEW":
               viewer.removeFromParent();
               break;
            case "OPEN_YUTU":
               container.addChild(viewer);
               break;
            case "UPDATE_ITEM":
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

