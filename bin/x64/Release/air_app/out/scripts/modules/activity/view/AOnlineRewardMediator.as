package modules.activity.view
{
   import com.ywxgame.models.manager.BuffSceneManager;
   import com.ywxgame.models.manager.OnlineRewardManager;
   import flash.display.Sprite;
   import models.proxys.RequestProxy;
   import models.vo.module.ActivityVo;
   import modules.EventMediator;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class AOnlineRewardMediator extends EventMediator
   {
      
      private var viewer:AOnlineRewardView = new AOnlineRewardView();
      
      private var bagType:int;
      
      private var proxy:RequestProxy;
      
      public function AOnlineRewardMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         viewer.newAddEventListener("event-click",onSendMessage);
      }
      
      protected function onSendMessage(param1:MoonEvent) : void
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
      
      override public function listNotificationInterests() : Array
      {
         return [undefined,"OPEN_ACT_CONTENT_MEDIATOR"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:ActivityVo = null;
         var _loc3_:String = param1.getName();
         if("OPEN_ACT_CONTENT_MEDIATOR" === _loc3_)
         {
            _loc2_ = param1.getBody() as ActivityVo;
            viewer.removeFromParent();
            if(_loc2_.id == 230)
            {
               container.addChild(viewer);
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

