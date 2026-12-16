package modules.secondPassword.view
{
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.secondPassword.model.SPProxy;
   import org.puremvc.as3.interfaces.INotification;
   
   public class SPChangeMediator extends EventMediator
   {
      
      private var viewer:SPChangeView = new SPChangeView();
      
      private var proxy:SPProxy;
      
      public function SPChangeMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = facade.retrieveProxy("SPProxy") as SPProxy;
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         if(param1 == "btn_sure")
         {
            if(viewer.hasRightPassword)
            {
               proxy.changePassword({
                  "newPwd":viewer.password,
                  "oldPwd":viewer.oldPassword
               });
            }
         }
         else if(param1 == "btn_close")
         {
            facade.sendNotification("close password main");
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_SP_CHANGE"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:String = param1.getName();
         if("OPEN_SP_CHANGE" === _loc2_)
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

