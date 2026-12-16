package com.wdcgame.frame
{
   import com.wdcgame.frame.controls.WExitGameToMenuCmd;
   import com.wdcgame.frame.controls.WExitGameToStageSelectCmd;
   import com.wdcgame.frame.controls.WGoInGameCmd;
   import com.wdcgame.frame.controls.WRePlayCmd;
   import com.wdcgame.utils.Debug;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class StartupCommand extends SimpleCommand
   {
      
      public function StartupCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         Debug.Log("StartupCommand: ");
         var _loc2_:Class = ApplicationFacade.getInstance().gameMediatorClass;
         facade.registerMediator(new _loc2_(null,param1.getBody()));
         if(!ApplicationFacade.getInstance().StartGameCmdClass)
         {
            throw new Error("ApplicationFacade.getInstance().StartGameCmdClass=null,在setClass中设置");
         }
         facade.registerCommand("startGame",ApplicationFacade.getInstance().StartGameCmdClass);
         facade.sendNotification("startGame",param1.getBody());
         facade.registerCommand("cmdGoInGame",WGoInGameCmd);
         facade.registerCommand("cmdReplayer",WRePlayCmd);
         facade.registerCommand("cmdExitToStageSlect",WExitGameToStageSelectCmd);
         facade.registerCommand("cmdExitToMenu",WExitGameToMenuCmd);
      }
   }
}

