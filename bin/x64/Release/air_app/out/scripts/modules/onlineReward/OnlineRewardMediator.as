package modules.onlineReward
{
   import com.ywxgame.models.manager.BuffSceneManager;
   import com.ywxgame.models.manager.OnlineRewardManager;
   import models.proxys.RequestProxy;
   import modules.BasicMediator;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class OnlineRewardMediator extends BasicMediator
   {
      
      private var viewer:OnlineRewardModule;
      
      private var proxy:RequestProxy;
      
      public function OnlineRewardMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         viewer = param2 as OnlineRewardModule;
         viewer.newAddEventListener("event-click",onClick);
      }
      
      protected function onClick(param1:MoonEvent) : void
      {
         proxy = new RequestProxy();
         var _loc2_:Object = OnlineRewardManager.getIns().currTask;
         if(_loc2_)
         {
            _loc2_ = {"qId":_loc2_.id};
            proxy.sendMessage("scene.questHandler.commitQuest",commitBack,_loc2_);
         }
      }
      
      protected function commitBack(param1:Object) : void
      {
         var _loc2_:int = param1.give.length - 1;
         if(param1.give[_loc2_].type == "buff")
         {
            viewer.alert(0,"领取成功");
            BuffSceneManager.getIns().initData(param1.give[_loc2_].data);
         }
         else
         {
            proxy.updateSaveData(param1);
         }
         OnlineRewardManager.getIns().pushData(param1.newQuest);
         OnlineRewardManager.getIns().updateData(param1.quest);
         viewer.update();
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
         var _loc2_:String = param1.getName();
         if("" !== _loc2_)
         {
         }
      }
      
      override protected function createNameList() : void
      {
         super.createNameList();
      }
      
      override public function onRemove() : void
      {
         super.onRemove();
      }
   }
}

