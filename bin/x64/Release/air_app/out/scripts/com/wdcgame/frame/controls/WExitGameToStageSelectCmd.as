package com.wdcgame.frame.controls
{
   import com.wdcgame.engine.managers.ModelManagerBase;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class WExitGameToStageSelectCmd extends SimpleCommand
   {
      
      public function WExitGameToStageSelectCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         super.execute(param1);
         ModelManagerBase.getIns().clearCurrentLevelAsset();
         facade.sendNotification("nfBackToLevelSelect");
      }
   }
}

