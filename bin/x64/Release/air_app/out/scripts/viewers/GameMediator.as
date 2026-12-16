package viewers
{
   import com.wdcgame.frame.MediatorBase;
   import models.constants.Const;
   import models.vo.TownParam;
   import org.puremvc.as3.interfaces.INotification;
   import viewers.container.BattlemapNew;
   import viewers.container.TownViewer;
   import viewers.container.TownViewerMediator;
   
   public class GameMediator extends MediatorBase
   {
      
      private var _townViewer:TownViewer;
      
      private var _pvpData:Object;
      
      public function GameMediator(param1:Object)
      {
         super("GameMediator",param1);
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["nfShowGameMenu","nfGoToTown","NF_START_BATTLE","nfGetPlayerInfoComplete","NF_LEG_BOSS_END","NF_GO_GAME_MENU"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "nfShowGameMenu":
               facade.sendNotification(Const.REMOVE_BUTTON_LIGHT);
               break;
            case "nfGoToTown":
               showTown(param1.getBody());
               break;
            case "NF_START_BATTLE":
               showBattle();
               break;
            case "nfGetPlayerInfoComplete":
            case "NF_LEG_BOSS_END":
            case "NF_GO_GAME_MENU":
         }
      }
      
      private function showBattle() : void
      {
         viewComponent.gameLayer.addChild(new BattlemapNew());
      }
      
      private function showTown(param1:Object) : void
      {
         if(facade.hasMediator("TownViewerMediator") == false)
         {
            _townViewer = new TownViewer();
            facade.registerMediator(new TownViewerMediator(_townViewer));
            viewComponent.gameLayer.addChild(_townViewer.Display);
            _townViewer.changeTownMap(param1 as TownParam);
         }
      }
   }
}

