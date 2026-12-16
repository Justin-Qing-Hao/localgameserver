package modules.secondPassword.view
{
   import com.ywxgame.models.manager.EventManager;
   import com.ywxgame.models.manager.SecondPasswordManager;
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.secondPassword.model.SPProxy;
   import org.puremvc.as3.interfaces.INotification;
   
   public class SPInputMediator extends EventMediator
   {
      
      private var viewer:SPInputView = new SPInputView();
      
      private var proxy:SPProxy;
      
      private var callBack:Function;
      
      private var closeBack:Function;
      
      public function SPInputMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         if(param1 == "btn_sure")
         {
            SecondPasswordManager.getIns().password = viewer.password;
            if(Boolean(this.callBack))
            {
               this.callBack();
            }
            facade.sendNotification("close password main");
         }
         else if(param1 == "btn_forget")
         {
            facade.sendNotification("OPEN_SP_FORGET");
            facade.sendNotification("INPUT_ERROR_CANCEL");
            EventManager.emit("INPUT_ERROR_CANCEL");
         }
         else if(param1 == "btn_close")
         {
            if(Boolean(this.closeBack))
            {
               this.closeBack(null);
            }
            facade.sendNotification("close password main");
            facade.sendNotification("INPUT_ERROR_CANCEL");
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_SP_INPUT"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:String = param1.getName();
         if("OPEN_SP_INPUT" === _loc2_)
         {
            callBack = param1.getBody().callBack;
            closeBack = param1.getBody().closeBack;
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

