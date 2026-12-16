package modules.guide.view
{
   import modules.basic.BasicView;
   
   public class ArrowView extends BasicView
   {
      
      public function ArrowView()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClip("arrowPanel");
         mainPanel.stop();
         mainPanel.addFrameScript(mainPanel.totalFrames - 1,frameHandler);
      }
      
      public function nextFrame() : void
      {
         mainPanel.nextFrame();
         if(mainPanel.currentFrame == 4)
         {
            mainPanel.gotoAndStop(9);
         }
      }
      
      private function frameHandler() : void
      {
         this.newDispatchEvent("complete");
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

