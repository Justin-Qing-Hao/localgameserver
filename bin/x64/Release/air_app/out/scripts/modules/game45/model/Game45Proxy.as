package modules.game45.model
{
   import com.ywxgame.models.manager.Game45Manager;
   import modules.task.model.TaskProxy;
   
   public class Game45Proxy extends TaskProxy
   {
      
      public static const NAME:String = "Game45Proxy";
      
      public function Game45Proxy(param1:String = null, param2:Object = null)
      {
         super("Game45Proxy",param2);
      }
      
      public function start(param1:Object) : void
      {
         sendMessage("scene.dragonTreasureHandler.goNext",startBack,param1);
      }
      
      private function startBack(param1:Object) : void
      {
         this.updateSaveData(param1);
         Game45Manager.getIns().setStep(param1.step);
         facade.sendNotification("START_GO");
      }
      
      public function choose(param1:Object) : void
      {
         sendMessage("scene.dragonTreasureHandler.guessChoose",chooseBack,param1);
      }
      
      private function chooseBack(param1:Object) : void
      {
         facade.sendNotification("CMD_ShowWinLoseCmd",param1);
         facade.sendNotification("UPDATE_MONEY");
      }
   }
}

