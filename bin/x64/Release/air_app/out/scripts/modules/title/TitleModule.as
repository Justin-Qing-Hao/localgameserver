package modules.title
{
   import modules.BasicModule;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McMoreButton;
   
   public class TitleModule extends BasicModule
   {
      
      protected var btnSz:McMoreButton;
      
      public function TitleModule()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClip("mainPanel");
         this.addChildAt(mainPanel,0);
         super.render();
         btnSz = createMcMoreButton("btn_sz",mainPanel);
         mainPanel.btn_sz.x = 640;
         mainPanel.btn_sz.y = 508;
         btnSz.currentPage = userVo.showTitle;
      }
      
      override protected function onMoonHandler(param1:MoonEvent) : void
      {
         if(param1.currentTarget == btnSz)
         {
            btnSz.currentPage = 1 - btnSz.currentPage;
            this.newDispatchEvent("change role",btnSz.currentPage);
         }
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

