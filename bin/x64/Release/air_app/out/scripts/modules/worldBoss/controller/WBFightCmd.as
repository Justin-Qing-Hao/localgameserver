package modules.worldBoss.controller
{
   import com.ywxgame.controller.BasicCommand;
   import controllers.battle.union.HandWorldBossInfoCmd;
   import org.puremvc.as3.interfaces.INotification;
   
   public class WBFightCmd extends BasicCommand
   {
      
      private var body:Object;
      
      private var _isLoading:Boolean;
      
      public function WBFightCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         "CMD_FIGHT";
         var _loc2_:Object = param1.getBody();
         this.body = _loc2_;
         if(this._isLoading)
         {
            return;
         }
         this._isLoading = true;
         HandWorldBossInfoCmd.Clear();
         sendMessage("scene.worldBossHandler.joinWorldBossCopy",callBack,_loc2_);
      }
      
      protected function callBack(param1:Object) : void
      {
         param1.bossId = this.body.bossId;
         HandWorldBossInfoCmd.buildResponse(param1);
         facade.sendNotification("CLOSE_MODULE");
         this._isLoading = false;
      }
   }
}

