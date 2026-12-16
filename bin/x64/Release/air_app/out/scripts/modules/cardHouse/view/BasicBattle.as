package modules.cardHouse.view
{
   import flash.display.MovieClip;
   import flash.text.TextField;
   import modules.basic.BasicView;
   import modules.utils.IconLoad;
   import org.moon.TextManager;
   import org.moon.sun.McButton;
   import org.moon.sun.McMoreButton;
   
   public class BasicBattle extends BasicView
   {
      
      protected var btnStart:McMoreButton;
      
      protected var btnRevamp:McButton;
      
      protected var btnRelease:McButton;
      
      protected var txtName:TextField;
      
      protected var txtNumber:TextField;
      
      protected var txtStart:TextField;
      
      protected var star:MovieClip;
      
      protected var battleBg:MovieClip;
      
      protected var iconContainer:MovieClip;
      
      protected var iconLoad:IconLoad;
      
      public function BasicBattle()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         this.mainPanel = this.addMovieClip("battleItem");
         this.createText();
         this.btnStart = this.createMcMoreButton("btnStart");
         this.btnRevamp = this.createMcButton("btnRevamp");
         this.btnRelease = this.createMcButton("btnRelease");
         this.star = mainPanel["star"];
         this.battleBg = mainPanel["battleBg"];
         this.iconContainer = mainPanel["iconContainer"];
         this.star.stop();
         this.battleBg.stop();
         this.star.visible = false;
         this.initIconLoad();
         this.btnStart.buttonmc.visible = false;
         this.btnRevamp.buttonmc.visible = false;
         this.btnRelease.buttonmc.visible = false;
      }
      
      protected function createText() : void
      {
         this.txtName = this.createTextField(54,8,96,23,"center",16,16763904);
         this.txtStart = this.createTextField(110,31,50,23,"left",16,16763904);
         this.txtNumber = TextManager.createTextMultiline(15,134,180,80,16,16777215);
         this.addChild(txtNumber);
      }
      
      protected function initIconLoad() : void
      {
         iconLoad = new IconLoad();
         iconContainer.addChild(iconLoad);
      }
      
      protected function loadIcon(param1:int, param2:String) : void
      {
         iconLoad.loadByResource(param1,param2);
      }
      
      override public function dispose() : void
      {
         if(btnStart)
         {
            removeMcBtnEvent(btnStart);
            removeMcBtnEvent(btnRevamp);
            removeMcBtnEvent(btnRelease);
            btnStart.dispose();
            btnRevamp.dispose();
            btnRelease.dispose();
            iconLoad.removeFromParent(true);
            btnStart = null;
            btnRevamp = btnRelease = null;
            iconLoad = null;
         }
         super.dispose();
      }
   }
}

