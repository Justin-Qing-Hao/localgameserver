package modules.arenaPet.view
{
   import modules.arena.view.ArenaHomeMediator;
   import org.moon.event.MoonEvent;
   
   public class ArenaHomePetMediator extends ArenaHomeMediator
   {
      
      public function ArenaHomePetMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,param2,param3);
      }
      
      override protected function initView() : void
      {
         viewer = new ArenaHomePetView();
      }
      
      override protected function onStart(param1:MoonEvent) : void
      {
         var _loc2_:Object = param1.data;
         viewer.addCover(1);
         proxy.sweepPet({"targetId":_loc2_.rid});
      }
   }
}

