package modules.activityAlone
{
   import modules.BasicModule;
   import modules.activityAlone.iface.IActivityAlone;
   import modules.activityAlone.iface.IActivityAloneFactory;
   import modules.activityAlone.view.ActivtiyAloneBasic;
   import modules.activityAlone.view.ActivtiyAloneFactory;
   
   public class ActivityAloneModule extends BasicModule
   {
      
      private var activityAloneFactor:IActivityAloneFactory;
      
      private var activityAlone:IActivityAlone;
      
      public function ActivityAloneModule()
      {
         super();
      }
      
      override protected function render() : void
      {
      }
      
      public function get loginBasic() : ActivtiyAloneBasic
      {
         return ActivtiyAloneBasic(activityAlone);
      }
      
      override public function setInitData(param1:Object) : void
      {
         initData = param1;
         activityAloneFactor = new ActivtiyAloneFactory();
         activityAlone = activityAloneFactor.create(initData.localData);
         this.addChild(loginBasic);
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

