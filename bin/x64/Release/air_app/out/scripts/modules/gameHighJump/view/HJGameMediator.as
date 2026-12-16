package modules.gameHighJump.view
{
   import modules.abasicGame.BasicMinGameMediator;
   
   public class HJGameMediator extends BasicMinGameMediator
   {
      
      public function HJGameMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,param2,param3);
      }
      
      override protected function initView() : void
      {
         viewer = new HJGameView();
      }
   }
}

