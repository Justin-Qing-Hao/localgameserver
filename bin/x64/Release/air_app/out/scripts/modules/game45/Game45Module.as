package modules.game45
{
   import flash.text.TextField;
   import modules.BasicModule;
   import modules.utils.Unify;
   import org.moon.TextManager;
   
   public class Game45Module extends BasicModule
   {
      
      private var lists:Array;
      
      private var items:Array;
      
      private var skillId:int;
      
      public function Game45Module()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("mainPanel");
         super.render();
         var _loc1_:TextField = TextManager.createTextMultiline(280,186,462,186,18);
         _loc1_.htmlText = Unify.tip(951);
         this.addChild(_loc1_);
      }
   }
}

