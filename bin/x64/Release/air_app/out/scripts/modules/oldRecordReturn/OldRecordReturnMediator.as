package modules.oldRecordReturn
{
   import modules.BasicMediator;
   import modules.oldRecordReturn.model.OldRecordReturnProxy;
   import modules.oldRecordReturn.view.NewMediator;
   import modules.oldRecordReturn.view.OldMediator;
   
   public class OldRecordReturnMediator extends BasicMediator
   {
      
      private var viewer:OldRecordReturnModule;
      
      public function OldRecordReturnMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         viewer = param2 as OldRecordReturnModule;
      }
      
      override public function setInitData(param1:Object) : void
      {
         super.setInitData(param1);
         facade.sendNotification(param1.localData);
      }
      
      override protected function initStartupCommand() : void
      {
         facade.registerProxy(new OldRecordReturnProxy());
         facade.registerMediator(new OldMediator("OLD_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new NewMediator("NEW_MEDIATOR",viewComponent,moduleName));
      }
      
      override public function onRemove() : void
      {
         facade.removeProxy("OldRecordReturnProxy");
         facade.removeMediator("OLD_MEDIATOR");
         facade.removeMediator("NEW_MEDIATOR");
      }
   }
}

