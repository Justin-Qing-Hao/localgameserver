package modules.arenaPet.view
{
   import modules.arena.view.ArenaRankView;
   import modules.arenaPet.view.item.ItemRankPet;
   import modules.utils.Unify;
   
   public class ArenaRankPetView extends ArenaRankView
   {
      
      public function ArenaRankPetView()
      {
         super();
      }
      
      override protected function createItem() : void
      {
         var _loc2_:int = 0;
         var _loc1_:ItemRankPet = null;
         onePageNum = 8;
         _loc2_ = 0;
         while(_loc2_ < onePageNum)
         {
            _loc1_ = new ItemRankPet(this,this.moduleName);
            items.push(_loc1_);
            _loc2_++;
         }
         Unify.displayRank(items,1,0,0,251,192);
         Unify.hide(items);
      }
   }
}

