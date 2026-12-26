package modules.refineEquip.view
{
   public class RECoreLevelView extends REAbcView
   {

      public function RECoreLevelView()
      {
         super();
      }

      override protected function render() : void
      {
         mainPanel = addMovieClip("coreLevelPanel");
         super.render();
      }
   }
}
