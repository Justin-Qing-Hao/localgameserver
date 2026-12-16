package modules.guide.view
{
   import modules.basic.BasicView;
   
   public class NewOldView extends BasicView
   {
      
      public function NewOldView()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClip("newOldPanel");
         super.render();
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

