package com.ywxgame.controller
{
   import com.wdcgame.engine.managers.ManResourceManager;
   import com.ywxgame.models.manager.UnionManager;
   import models.GameData;
   import models.configs.CommonConfig;
   import models.managers.BattleModelManager;
   import models.managers.UserModelManager;
   import models.vo.RequestVO;
   import models.vo.TownParam;
   import modules.utils.Unify;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   import platforms.Platrom870;
   
   public class WantGoWhereCmd extends SimpleCommand
   {
      
      private var data:Object;
      
      public function WantGoWhereCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         "CMD_WANT_GO_WHERE";
         data = param1.getBody();
         GameData.playerPrevPos = GameData.playerPos;
         GameData.playerPos = param1.getType();
         chatShowHide(true);
         taskShowHide(true);
         if(facade.hasMediator("social"))
         {
            facade.sendNotification("CLOSE_MODULE",null,"social");
         }
         var _loc2_:int = -1;
         switch(GameData.playerPos)
         {
            case "menu":
               goStartMenu();
               break;
            case "scnen":
               goScene();
               _loc2_ = UserModelManager.getIns().currentSceneId;
               break;
            case "battle":
               goBattle();
               _loc2_ = BattleModelManager.getIns().levelInfo.Config.id;
               break;
            case "loader":
         }
         Platrom870.getIns().changeSceneStatus({
            "scene":GameData.playerPos,
            "id":_loc2_
         });
         facade.sendNotification("UPDATE_WANT_GO_WHERE",GameData.playerPos);
      }
      
      private function goStartMenu() : void
      {
         var _loc1_:RequestVO = new RequestVO("connector.entryHandler.recordLeave",null);
         facade.sendNotification("cmdRequestServer",_loc1_);
         facade.sendNotification("CLOSE_TOOL_MAIN");
         facade.retrieveMediator("gameEnter").getViewComponent().visible = true;
         facade.sendNotification("NF_GO_GAME_MENU");
         chatShowHide(false);
         ManResourceManager.getIns().destroy();
      }
      
      private function goScene() : void
      {
         var _loc1_:TownParam = UserModelManager.getIns().getLastEnterTown();
         if(UserModelManager.getIns().currentSceneId == 2 || _loc1_ && _loc1_.IsWorld())
         {
            facade.sendNotification("CLOSE_TOOL_MAIN");
            facade.sendNotification("NF_ON_TOWN_WORLD");
         }
         else
         {
            facade.sendNotification("NF_ON_TOWN");
            facade.sendNotification("OPEN_TOOL_MAIN");
         }
         var _loc2_:Object = facade.retrieveMediator("gameEnter");
         if(_loc2_ && _loc2_.getViewComponent())
         {
            _loc2_.getViewComponent().visible = false;
         }
      }
      
      private function goBattle() : void
      {
         facade.sendNotification("CLOSE_TOOL_MAIN");
         facade.retrieveMediator("gameEnter").getViewComponent().visible = false;
         taskShowHideById(BattleModelManager.getIns().levelInfo.Config.id);
      }
      
      private function taskShowHideById(param1:int) : void
      {
         var _loc2_:int = 0;
         var _loc3_:Array = Unify.getConfigIds(CommonConfig.hideTask);
         _loc2_ = 0;
         while(_loc2_ < _loc3_.length)
         {
            if(param1 == _loc3_[_loc2_])
            {
               taskShowHide(false);
            }
            _loc2_++;
         }
      }
      
      private function chatShowHide(param1:Boolean) : void
      {
         if(facade.retrieveMediator("chat"))
         {
            if(UnionManager.getIns().myUnionId != "")
            {
               facade.retrieveMediator("chat").getViewComponent().visible = param1;
            }
         }
      }
      
      private function taskShowHide(param1:Boolean) : void
      {
         if(facade.retrieveMediator("taskNavigate"))
         {
            facade.retrieveMediator("taskNavigate").getViewComponent().visible = param1;
         }
      }
   }
}

