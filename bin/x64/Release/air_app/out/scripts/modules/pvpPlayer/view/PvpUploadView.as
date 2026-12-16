package modules.pvpPlayer.view
{
   import modules.basic.BasicView;
   
   public class PvpUploadView extends BasicView
   {
      
      public function PvpUploadView()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("pvpUpload");
         super.render();
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

