package modules.wing.view
{
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.wing.model.WingProxy;
   import org.puremvc.as3.interfaces.INotification;
   
   public class FeatherAdvanceMediator extends EventMediator
   {
      
      private var viewer:FeatherAdvanceView = new FeatherAdvanceView();
      
      private var proxy:WingProxy;
      
      public function FeatherAdvanceMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = facade.retrieveProxy("WingProxy") as WingProxy;
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         var btnName:String = param1;
         if(btnName == "btn_close")
         {
            viewer.removeFromParent();
         }
         else if(btnName == "btn_submit")
         {
            viewer.againSure(0,viewer.tips).backFunction = (function():*
            {
               var callBack:Function;
               return callBack = function():void
               {
                  proxy.advance(viewer.param);
               };
            })();
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return [undefined,"OPEN_FEATHER_ADVANCE","UPDATE_ADVANCE"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "OPEN_FEATHER_ADVANCE":
               container.addChild(viewer);
               viewer.setData(param1.getBody());
               break;
            case "UPDATE_ADVANCE":
               viewer.removeFromParent();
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

