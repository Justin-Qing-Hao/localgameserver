package modules.createRole
{
   import com.ywxgame.models.manager.RecordUserManager;
   import com.ywxgame.models.vo.RecordUserVo;
   import models.vo.RequestVO;
   import modules.BasicMediator;
   import modules.createRole.view.CartoonMediator;
   import modules.utils.CreateComponent;
   
   public class CreateRoleMediator extends BasicMediator
   {
      
      private var viewer:CreateRoleModule;
      
      private var data:Object;
      
      public function CreateRoleMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         viewer = param2 as CreateRoleModule;
      }
      
      override protected function initStartupCommand() : void
      {
         facade.registerMediator(new CartoonMediator("CARTOON_MEDIATOR",viewComponent,moduleName));
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         switch(param1)
         {
            case "backBtn":
               removeMySelf();
               break;
            case "resetBtn":
               viewer.reset();
               break;
            case "startBtn":
               start();
         }
      }
      
      private function start() : void
      {
         var _loc1_:RequestVO = null;
         if(viewer.isSelectComplete)
         {
            data = viewer.data;
            _loc1_ = new RequestVO("connector.roleHandler.createRecord",data,createIsSucceed);
            facade.sendNotification("cmdRequestServer",_loc1_);
         }
         else
         {
            CreateComponent.createAutoWarnBar("",3,8);
         }
      }
      
      private function createIsSucceed(param1:Object) : void
      {
         var _loc2_:RecordUserVo = RecordUserManager.getIns().data[data.index];
         _loc2_.buildFromObject(param1.record);
         facade.sendNotification("cmdEnterRecord",_loc2_);
         facade.sendNotification("OPEN_CARTOON_MEDIATOR",data);
      }
      
      override public function onRemove() : void
      {
         facade.removeMediator("CARTOON_MEDIATOR");
         super.onRemove();
      }
   }
}

