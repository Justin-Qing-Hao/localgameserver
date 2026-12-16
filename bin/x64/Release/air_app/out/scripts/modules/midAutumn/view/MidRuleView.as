package modules.midAutumn.view
{
   import modules.basic.BasicView;
   import modules.utils.DisplayObjectTips;
   
   public class MidRuleView extends BasicView
   {
      
      private var disTip:DisplayObjectTips;
      
      public function MidRuleView()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClip("midRule");
         super.render();
         disTip = new DisplayObjectTips();
         disTip.addEvent(mainPanel["btn_wenhao"],251);
      }
      
      override public function dispose() : void
      {
         if(disTip)
         {
            disTip.dispose();
            disTip = null;
         }
         super.dispose();
      }
   }
}

