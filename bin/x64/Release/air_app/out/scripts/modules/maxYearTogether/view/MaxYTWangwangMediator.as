package modules.maxYearTogether.view
{
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.activity.model.ActivityProxy;
   import org.puremvc.as3.interfaces.INotification;
   
   public class MaxYTWangwangMediator extends EventMediator
   {
      
      private var viewer:MaxYTWangwangView = new MaxYTWangwangView();
      
      private var proxy:ActivityProxy;
      
      public function MaxYTWangwangMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = new ActivityProxy();
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         if(param1 == "btn_get")
         {
            proxy.getRewardReset(viewer.param);
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_WANGWANG","CLOSE_VIEW","UPDATE_ITEM"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "CLOSE_VIEW":
               viewer.removeFromParent();
               break;
            case "OPEN_WANGWANG":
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

