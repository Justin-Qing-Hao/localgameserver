package modules.secondPassword.view
{
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.secondPassword.model.SPProxy;
   import org.puremvc.as3.interfaces.INotification;
   
   public class SPHomeMediator extends EventMediator
   {
      
      private var viewer:SPHomeView = new SPHomeView();
      
      private var proxy:SPProxy;
      
      private var callBack:Function;
      
      public function SPHomeMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = facade.retrieveProxy("SPProxy") as SPProxy;
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         switch(param1)
         {
            case "btn_create":
               facade.sendNotification("OPEN_SP_CREATE");
               viewer.removeFromParent();
               break;
            case "btn_change":
               facade.sendNotification("OPEN_SP_CHANGE");
               viewer.removeFromParent();
               break;
            case "btn_delete":
               facade.sendNotification("OPEN_SP_DELETE");
               viewer.removeFromParent();
               break;
            case "btn_close":
               facade.sendNotification("close password main");
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_SP_HOME"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:String = param1.getName();
         if("OPEN_SP_HOME" === _loc2_)
         {
            container.addChild(viewer);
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

