package modules.tongtianRiver.view
{
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.tongtianRiver.model.TTRProxy;
   import org.puremvc.as3.interfaces.INotification;
   
   public class TTRLogMediator extends EventMediator
   {
      
      private var viewer:TTRLogView = new TTRLogView();
      
      private var proxy:TTRProxy;
      
      public function TTRLogMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = facade.retrieveProxy("TTRProxy") as TTRProxy;
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         if(param1 == "btn_close")
         {
            viewer.removeFromParent();
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_TTR_LOG","LOG_LIST"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "OPEN_TTR_LOG":
               container.addChild(viewer);
               proxy.getLog({});
               break;
            case "LOG_LIST":
               if(viewer.parent)
               {
                  viewer.setInitDataHandler(param1.getBody());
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

