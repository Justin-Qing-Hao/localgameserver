package modules.secondPassword.view
{
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.secondPassword.model.SPProxy;
   import org.puremvc.as3.interfaces.INotification;
   
   public class SPForgetMediator extends EventMediator
   {
      
      private var viewer:SPForgetView = new SPForgetView();
      
      private var proxy:SPProxy;
      
      public function SPForgetMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = facade.retrieveProxy("SPProxy") as SPProxy;
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         if(param1 == "btn_questionReset")
         {
            if(viewer.hasQuestion)
            {
               proxy.questionRest(viewer.param);
            }
         }
         else if(param1 == "btn_timeReset")
         {
            proxy.timeRest({});
         }
         else if(param1 == "btn_cancel")
         {
            proxy.deleteResetPassword({});
         }
         else if(param1 == "btn_close")
         {
            facade.sendNotification("close password main");
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_SP_FORGET"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:String = param1.getName();
         if("OPEN_SP_FORGET" === _loc2_)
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

