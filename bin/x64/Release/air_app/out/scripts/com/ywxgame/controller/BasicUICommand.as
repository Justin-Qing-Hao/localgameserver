package com.ywxgame.controller
{
   import controllers.ModuleCommand;
   import org.moon.WarnBar;
   
   public class BasicUICommand extends ModuleCommand
   {
      
      private static var basicCommand:BasicCommand;
      
      public function BasicUICommand()
      {
         super();
         if(!basicCommand)
         {
            basicCommand = new BasicCommand();
         }
      }
      
      public function sendMessage(param1:String, param2:Function, param3:Object = null, param4:Function = null, param5:Function = null) : void
      {
         basicCommand.sendMessage(param1,param2,param3,param4,param5);
      }
      
      public function playEffect(param1:String, param2:String) : void
      {
         basicCommand.playEffect(param1,param2);
      }
      
      public function alert(param1:int = 0, param2:String = "") : void
      {
         basicCommand.alert(param1,param2);
      }
      
      public function againSure(param1:int = 0, param2:String = "", param3:Boolean = false) : WarnBar
      {
         return basicCommand.againSure(0,param2,param3);
      }
      
      public function getBagItemNum(param1:int) : int
      {
         return basicCommand.getBagItemNum(param1);
      }
      
      public function updateSaveData(param1:Object) : void
      {
         basicCommand.updateSaveData(param1);
      }
   }
}

