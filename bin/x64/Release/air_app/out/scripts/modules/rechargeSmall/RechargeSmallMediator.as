package modules.rechargeSmall
{
   import com.ywxgame.models.manager.RecordUserManager;
   import models.proxys.RequestProxy;
   import modules.BasicMediator;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class RechargeSmallMediator extends BasicMediator
   {
      
      private var viewer:RechargeSmallModule;
      
      private var proxy:RequestProxy = new RequestProxy();
      
      private var uid:Number;
      
      private var index:int = 0;
      
      public function RechargeSmallMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         viewer = param2 as RechargeSmallModule;
         viewer.newAddEventListener("event-click",onClick);
      }
      
      protected function onClick(param1:MoonEvent) : void
      {
         var _loc2_:int = Number(param1.data);
         proxy.sendMessage("scene.activityHandler.getSmallRechargeReward",callBack,{"smallId":_loc2_});
      }
      
      protected function callBack(param1:Object) : void
      {
         proxy.updateSaveData(param1);
         RecordUserManager.getIns().updateSmallRecharge(param1.smallRecharge);
         viewer.updateView();
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         super.buttonHandler(param1);
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["UPDATE_RECHARGE","UPDATE_ITEM"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
         switch(param1.getName())
         {
            case "UPDATE_RECHARGE":
            case "UPDATE_ITEM":
               break;
            default:
               return;
         }
         viewer.updateView();
      }
      
      override public function onRemove() : void
      {
         proxy.onRemove();
         proxy = null;
         super.onRemove();
      }
   }
}

