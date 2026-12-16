package modules.battleEntry
{
   import flash.display.MovieClip;
   import flash.text.TextField;
   import modules.BasicModule;
   
   public class BattleEntryModule extends BasicModule
   {
      
      public var stars:Array;
      
      public var oks:Array;
      
      private var txtPkNum:TextField;
      
      private var txtPass:TextField;
      
      private var txtEntry:TextField;
      
      public function BattleEntryModule()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClip("commonPanel");
         super.render();
         initView();
      }
      
      protected function initView() : void
      {
         var _loc2_:int = 0;
         var _loc1_:MovieClip = null;
         stars = [];
         oks = [];
         _loc2_ = 1;
         while(_loc2_ <= 3)
         {
            _loc1_ = mainPanel["star" + _loc2_];
            _loc1_.stop();
            stars.push(_loc1_);
            _loc1_ = mainPanel["ok" + _loc2_];
            _loc1_.stop();
            oks.push(_loc1_);
            _loc2_++;
         }
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

