package modules.mallYuanbao
{
   import modules.mall.MallMediator;
   import modules.mall.utils.MallConst;
   import org.puremvc.as3.interfaces.INotification;
   
   public class MallYuanbaoMediator extends MallMediator
   {
      
      public function MallYuanbaoMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
      }
      
      override protected function initModuleName() : void
      {
         MallConst.moduleName = "mallYuanbao";
      }
      
      override protected function initViewer() : void
      {
         viewer = viewComponent as MallYuanbaoModule;
         viewer.newAddEventListener("event-click",onSendMessage);
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         super.buttonHandler(param1);
         if(param1 == "btn_get_yuanbao")
         {
            facade.sendNotification("CMD_CREATE_MODULE",null,"monthCard");
            this.removeMySelf();
         }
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

