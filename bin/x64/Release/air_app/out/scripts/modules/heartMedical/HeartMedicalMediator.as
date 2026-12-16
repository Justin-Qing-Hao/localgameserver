package modules.heartMedical
{
   import modules.BasicMediator;
   import modules.heartMedical.model.HeartMedicalProxy;
   import modules.heartMedical.view.HeartMediator;
   import modules.heartMedical.view.MedicalMediator;
   
   public class HeartMedicalMediator extends BasicMediator
   {
      
      private var viewer:HeartMedicalModule;
      
      public function HeartMedicalMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         viewer = param2 as HeartMedicalModule;
      }
      
      override protected function initStartupCommand() : void
      {
         facade.registerMediator(new MedicalMediator("MEDICAL_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new HeartMediator("HEART_MEDIATOR",viewComponent,moduleName));
         var _loc1_:HeartMedicalProxy = new HeartMedicalProxy();
         facade.registerProxy(_loc1_);
         _loc1_.check();
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         super.buttonHandler(param1);
      }
      
      override public function setInitData(param1:Object) : void
      {
         super.setInitData(param1);
         setTwoHead();
      }
      
      override public function onRemove() : void
      {
         facade.removeMediator("HEART_MEDIATOR");
         facade.removeMediator("MEDICAL_MEDIATOR");
         facade.removeProxy("HeartMedicalProxy");
      }
   }
}

