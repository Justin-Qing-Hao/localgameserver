package modules.arenaPet.view
{
   import modules.arena.view.ArenaRankMediator;
   
   public class ArenaRankPetMediator extends ArenaRankMediator
   {
      
      public function ArenaRankPetMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,param2,param3);
      }
      
      override protected function initView() : void
      {
         viewer = new ArenaRankPetView();
      }
   }
}

