package modules.cardFightRank
{
   import modules.BasicModule;
   
   public class CardFightRankModule extends BasicModule
   {
      
      public function CardFightRankModule()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("mainPanel");
         super.render();
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

