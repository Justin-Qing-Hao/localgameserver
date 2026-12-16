package modules.arenaPet.view
{
   import com.ywxgame.models.manager.PetHorseManager;
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.arena.model.ArenaProxy;
   import org.puremvc.as3.interfaces.INotification;
   
   public class ArenaLayoutMediator extends EventMediator
   {
      
      protected var viewer:ArenaLayoutView = new ArenaLayoutView();
      
      protected var proxy:ArenaProxy;
      
      public function ArenaLayoutMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = facade.retrieveProxy("ArenaProxy") as ArenaProxy;
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         if(viewer.isDo)
         {
            viewer.isDo = false;
            proxy.saveTeam({"pets":viewer.param});
            PetHorseManager.getIns().initPetTeam({"petTeam":viewer.param});
         }
         viewer.removeFromParent();
         facade.sendNotification("CLOSE_ARENA_LAYOUT");
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_ARENA_LAYOUT"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:String = param1.getName();
         if("OPEN_ARENA_LAYOUT" === _loc2_)
         {
            container.addChild(viewer);
         }
      }
      
      override public function onRemove() : void
      {
         super.onRemove();
         viewer.removeFromParent(true);
      }
   }
}

