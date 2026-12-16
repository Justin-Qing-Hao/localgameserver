package modules.starMaze.view
{
   import flash.events.MouseEvent;
   import modules.basic.BasicView;
   
   public class StarMazeHelp extends BasicView
   {
      
      public function StarMazeHelp(param1:String)
      {
         this.moduleName = param1;
         super();
      }
      
      override protected function render() : void
      {
         this.mainPanel = this.addMovieClip("helpPanel");
         this.getBtn("btn_close").addEventListener("click",onClick);
      }
      
      protected function onClick(param1:MouseEvent) : void
      {
         this.removeFromParent();
      }
      
      override public function dispose() : void
      {
         this.getBtn("btn_close").removeEventListener("click",onClick);
         super.dispose();
      }
   }
}

