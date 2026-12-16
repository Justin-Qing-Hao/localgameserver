package com.wdcgame.frame.controls
{
   import com.wdcgame.engine.managers.ModelManagerBase;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class WRePlayCmd extends SimpleCommand
   {
      
      public function WRePlayCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         super.execute(param1);
         ModelManagerBase.getIns().clearCurrentLevelAsset();
         facade.sendNotification("nfRetry");
      }
   }
}

