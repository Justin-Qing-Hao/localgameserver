package modules.gameEnter.view
{
   import flash.events.MouseEvent;
   import modules.basic.BasicView;
   
   public class Year12View extends BasicView
   {
      
      public function Year12View(param1:String)
      {
         this.moduleName = param1;
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClip("year12");
         super.render();
         this.getBtn("btn_close").addEventListener("click",onClick);
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         this.removeFromParent();
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

