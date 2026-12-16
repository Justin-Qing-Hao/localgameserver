package modules.gameHighJump.view
{
   import modules.abasicGame.BasicMinRankMediator;
   
   public class HJRankMediator extends BasicMinRankMediator
   {
      
      public function HJRankMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,param2,param3);
      }
      
      override protected function initView() : void
      {
         viewer = new HJRankView();
      }
   }
}

