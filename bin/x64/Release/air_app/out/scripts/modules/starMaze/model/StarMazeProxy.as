package modules.starMaze.model
{
   import com.ywxgame.models.manager.EveryWeekSetting;
   import models.proxys.RequestProxy;
   import xingdou.MazeDungeonManager;
   
   public class StarMazeProxy extends RequestProxy
   {
      
      public static const NAME:String = "MidAutumnProxy";
      
      public function StarMazeProxy(param1:String = null, param2:Object = null)
      {
         super("MidAutumnProxy",param2);
      }
      
      public function buy(param1:Object) : void
      {
         sendMessage("scene.mazeHandler.buy",buyBack,param1);
      }
      
      private function buyBack(param1:Object) : void
      {
         MazeDungeonManager.getIns().Give(param1);
         facade.sendNotification("OPEN_STAR_MAZE_SHOP",param1);
         facade.sendNotification("CMD_SHOW_ITEM",param1);
      }
      
      public function event(param1:Object) : void
      {
         MazeDungeonManager.getIns().SelectTextOption(param1,eventBack);
      }
      
      private function eventBack(param1:Object) : void
      {
      }
      
      public function box(param1:Object) : void
      {
         MazeDungeonManager.getIns().ChooseReward(param1,boxBack);
      }
      
      private function boxBack(param1:Object) : void
      {
         facade.sendNotification("CMD_SHOW_ITEM",param1);
      }
      
      public function weekBox(param1:Object) : void
      {
         sendMessage("scene.mazeHandler.getFinishRewardFree",weekBoxBack,param1);
      }
      
      public function weekBoxTicket(param1:Object) : void
      {
         sendMessage("scene.mazeHandler.getFinishRewardWithTicket",weekBoxBack,param1);
      }
      
      private function weekBoxBack(param1:Object) : void
      {
         EveryWeekSetting.getIns().initData(param1);
         facade.sendNotification("CMD_GIVE_ITEM",param1);
         facade.sendNotification("CMD_CONSUME_ITEM",param1);
         facade.sendNotification("CMD_SHOW_ITEM",param1);
         facade.sendNotification("NF_UPDATE_COIN_STRENGTH");
      }
      
      override public function buyShopBack(param1:Object) : void
      {
         MazeDungeonManager.getIns().Give(param1);
         facade.sendNotification("CMD_CONSUME_ITEM",param1);
         alert(476);
      }
   }
}

