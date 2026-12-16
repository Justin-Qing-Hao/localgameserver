package modules.systemSet.view
{
   import flash.events.MouseEvent;
   import modules.basic.BasicView;
   
   public class HelpView extends BasicView
   {
      
      public function HelpView(param1:String)
      {
         this.moduleName = param1;
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClip("helpPanel");
         mainPanel.btn_close.addEventListener("click",onClick);
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         this.removeFromParent(true);
      }
      
      override public function dispose() : void
      {
         mainPanel.btn_close.removeEventListener("click",onClick);
         super.dispose();
      }
   }
}

