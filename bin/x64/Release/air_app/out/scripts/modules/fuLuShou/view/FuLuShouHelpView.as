package modules.fuLuShou.view
{
   import flash.display.MovieClip;
   import modules.basic.BasicView;
   
   public class FuLuShouHelpView extends BasicView
   {
      
      private var icon:MovieClip;
      
      public function FuLuShouHelpView()
      {
         super();
      }
      
      override protected function render() : void
      {
         super.render();
      }
      
      override protected function initModuleName() : void
      {
         mainPanel = addMovieClip("helpPanel");
         icon = mainPanel.icon;
         icon.gotoAndStop(1);
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
      
      public function setData(param1:Object) : void
      {
         icon.gotoAndStop(param1);
      }
   }
}

