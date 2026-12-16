package modules.newRoleVote
{
   import com.ywxgame.models.manager.RecordUserManager;
   import models.configs.CommonConfig;
   import models.proxys.RequestProxy;
   import models.vo.module.ActivityVo;
   import modules.BasicMediator;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   
   public class NewRoleVoteMediator extends BasicMediator
   {
      
      private var viewer:NewRoleVoteModule;
      
      private var proxy:RequestProxy;
      
      public function NewRoleVoteMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         viewer = param2 as NewRoleVoteModule;
         viewer.newAddEventListener("event-click",onSendMessage);
         proxy = new RequestProxy();
         this.getInfo();
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         proxy.sendMessage("scene.userHandler.newRoleVote",onBallCall,{"voteList":[param1.data]});
      }
      
      private function getInfo() : void
      {
         proxy.sendMessage("scene.userHandler.getNewRoleVote",onBallCallNext);
      }
      
      protected function onBallCall(param1:Object) : void
      {
         proxy.alert(0,"投票成功");
         RecordUserManager.getIns().newRoleVote = 1;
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

