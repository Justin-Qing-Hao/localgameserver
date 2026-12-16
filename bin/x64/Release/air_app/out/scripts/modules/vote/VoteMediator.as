package modules.vote
{
   import com.ywxgame.models.manager.RecordUserManager;
   import models.configs.CommonConfig;
   import models.proxys.RequestProxy;
   import models.vo.module.ActivityVo;
   import modules.BasicMediator;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   
   public class VoteMediator extends BasicMediator
   {
      
      private var viewer:VoteModule;
      
      private var proxy:RequestProxy;
      
      public function VoteMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         viewer = param2 as VoteModule;
         viewer.newAddEventListener("event-click",onSendMessage);
         viewer.newAddEventListener("start",getInfo);
         proxy = new RequestProxy();
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         proxy.sendMessage("scene.userHandler.vote",onBallCall,param1.data);
      }
      
      private function getInfo(param1:MoonEvent) : void
      {
         proxy.sendMessage("scene.userHandler.getVote",onBallCallNext,param1.data);
      }
      
      protected function onBallCall(param1:Object) : void
      {
         proxy.alert(0,"投票成功");
         RecordUserManager.getIns().vote = param1.vote;
         this.onBallCallNext(param1);
      }
      
      protected function onBallCallNext(param1:Object) : void
      {
         viewer.setData(param1);
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         var _loc2_:ActivityVo = null;
         super.buttonHandler(param1);
         if(param1 == "btnGoWeb")
         {
            _loc2_ = Unify.vo(CommonConfig.voleActivityId,"Activity");
            Unify.openWebByUrl(_loc2_.webUrl);
         }
      }
      
      override public function onRemove() : void
      {
         super.onRemove();
      }
   }
}

