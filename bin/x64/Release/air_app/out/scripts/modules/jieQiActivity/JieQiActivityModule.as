package modules.jieQiActivity
{
   import modules.BasicModule;
   import modules.jieQiActivity.view.ChuShuView;
   import modules.jieQiActivity.view.QiuFenView;
   import org.moon.event.MoonEvent;
   
   public class JieQiActivityModule extends BasicModule
   {
      
      protected var view:ChuShuView;
      
      public function JieQiActivityModule()
      {
         super();
      }
      
      override protected function render() : void
      {
         view = new QiuFenView(this.moduleName);
         this.addChild(view);
         view.newAddEventListener("event-click",onClick);
         view.newAddEventListener("add",onClick);
         view.newAddEventListener("remove",onClick);
      }
      
      protected function onClick(param1:MoonEvent) : void
      {
         this.newDispatchEvent(param1.type,param1.data);
      }
      
      public function update() : void
      {
         view.update();
      }
   }
}

