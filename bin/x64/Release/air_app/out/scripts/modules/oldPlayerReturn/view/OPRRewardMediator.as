package modules.oldPlayerReturn.view
{
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.oldPlayerReturn.model.OldPlayerReturnProxy;
   import org.puremvc.as3.interfaces.INotification;
   
   public class OPRRewardMediator extends EventMediator
   {
      
      private var viewer:OPRRewardView = new OPRRewardView();
      
      private var proxy:OldPlayerReturnProxy;
      
      public function OPRRewardMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = facade.retrieveProxy("OldPlayerReturnProxy") as OldPlayerReturnProxy;
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         if(param1 == "btn_close")
         {
            facade.sendNotification("CLOSE_MODULE");
         }
         else
         {
            proxy.getReward({});
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_OPR_REWARD"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:String = param1.getName();
         if("OPEN_OPR_REWARD" === _loc2_)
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

