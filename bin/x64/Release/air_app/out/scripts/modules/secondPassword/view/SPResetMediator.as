package modules.secondPassword.view
{
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.secondPassword.model.SPProxy;
   import org.puremvc.as3.interfaces.INotification;
   
   public class SPResetMediator extends EventMediator
   {
      
      private var viewer:SPResetView = new SPResetView();
      
      private var proxy:SPProxy;
      
      public function SPResetMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = facade.retrieveProxy("SPProxy") as SPProxy;
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         if(param1 == "btn_sure")
         {
            facade.sendNotification("close password main");
         }
         else if(param1 == "btn_cancel")
         {
            proxy.deleteResetPassword({});
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_SP_RESET","CMD_CREATE_MODULE"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "OPEN_SP_RESET":
               container.addChild(viewer);
               break;
            case "CMD_CREATE_MODULE":
               if(viewer.parent)
               {
                  facade.sendNotification("close password main");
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

