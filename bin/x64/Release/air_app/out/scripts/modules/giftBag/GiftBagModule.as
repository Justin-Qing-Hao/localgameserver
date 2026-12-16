package modules.giftBag
{
   import modules.BasicModule;
   
   public class GiftBagModule extends BasicModule
   {
      
      public function GiftBagModule()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("mainPanel");
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

