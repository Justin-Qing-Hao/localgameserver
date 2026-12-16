package modules.gameEnter.view
{
   import modules.basic.BasicView;
   
   public class SelectP1P2View extends BasicView
   {
      
      public function SelectP1P2View()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClip("selectP1P2");
         super.render();
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

