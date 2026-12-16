package modules.arenaPet.view
{
   import com.ywxgame.models.manager.EveryWeekSetting;
   import models.managers.DateModelManager;
   import modules.arena.view.ArenaHomeView;
   import modules.arenaPet.view.item.ItemHomePet;
   import modules.utils.Unify;
   
   public class ArenaHomePetView extends ArenaHomeView
   {
      
      public function ArenaHomePetView()
      {
         super();
      }
      
      override protected function createItem() : void
      {
         var _loc2_:int = 0;
         var _loc1_:ItemHomePet = null;
         _loc2_ = 0;
         while(_loc2_ < 8)
         {
            _loc1_ = new ItemHomePet(this,this.moduleName);
            _loc1_.newAddEventListener("event-click",onClick);
            _loc1_.newAddEventListener("start",onClick);
            items.push(_loc1_);
            _loc2_++;
         }
         Unify.displayRank(items,4,10,5,247,165);
         Unify.hide(items);
      }
      
      override public function update() : void
      {
         var _loc1_:Object = EveryWeekSetting.getIns().petArenaSetting.week;
         txtNum.text = String(max - (_loc1_[DateModelManager.getIns().week] || 0));
      }
   }
}

