package modules.petWorldCup.view
{
   import modules.basic.BasicView;
   import org.moon.event.MoonEvent;
   
   public class PwcPkFinalView extends BasicView
   {
      
      private var layoutView:PwcPKLayout;
      
      private var data:Object;
      
      public function PwcPkFinalView()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("pkFinalPanel");
         super.render();
         layoutView = new PwcPKLayout(this.moduleName);
         layoutView.newAddEventListener("event-click",onClick);
         layoutView.isShowFinal = true;
         layoutView.x = 32;
         layoutView.y = 136;
         this.addChild(layoutView);
      }
      
      protected function onClick(param1:MoonEvent) : void
      {
         this.newDispatchEvent("event-click",param1.data);
      }
      
      public function setData(param1:Object) : void
      {
         this.data = param1;
         layoutView.setData(param1);
      }
      
      public function updateItem() : void
      {
         if(this.data)
         {
            layoutView.setData(this.data);
         }
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

