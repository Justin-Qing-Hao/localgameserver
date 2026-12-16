package modules.utils
{
   import modules.basic.BasicView;
   
   public class CircleEffect extends BasicView
   {
      
      private var scale:Number;
      
      public function CircleEffect(param1:Number = 1)
      {
         this.scale = param1;
         super();
      }
      
      override protected function render() : void
      {
         this.moduleName = "toolScene";
         this.mainPanel = this.addMovieClip("effect");
         this.mainPanel.scaleX = this.mainPanel.scaleY = this.scale;
         this.setNoMouseEvent(this);
      }
   }
}

