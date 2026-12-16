package modules.tongtianRiver.view
{
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.tongtianRiver.model.TTRProxy;
   import org.puremvc.as3.interfaces.INotification;
   
   public class TTRApplyMediator extends EventMediator
   {
      
      private var viewer:TTRApplyView = new TTRApplyView();
      
      private var proxy:TTRProxy;
      
      public function TTRApplyMediator(param1:String = null, param2:Object = null, param3:String = null)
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
         else if(param1 == "btn_apply")
         {
            proxy.employeApply({});
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_TTR_APPLY","LOG_LIST","HIRE_APPLY"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "OPEN_TTR_APPLY":
               container.addChild(viewer);
               proxy.getLog({});
               break;
            case "LOG_LIST":
               if(viewer.parent)
               {
                  viewer.setInitDataHandler(param1.getBody());
               }
               break;
            case "HIRE_APPLY":
               if(viewer.parent)
               {
                  viewer.update();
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

