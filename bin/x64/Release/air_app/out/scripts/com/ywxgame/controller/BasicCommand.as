package com.ywxgame.controller
{
   import com.ywxgame.models.manager.BagModelManager;
   import models.proxys.RequestProxy;
   import modules.utils.time.ITime;
   import org.moon.WarnBar;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class BasicCommand extends SimpleCommand
   {
      
      private static var proxy:RequestProxy;
      
      public function BasicCommand()
      {
         super();
         if(!proxy)
         {
            proxy = new RequestProxy("BasicCommand");
         }
      }
      
      public function sendMessage(param1:String, param2:Function, param3:Object = null, param4:Function = null, param5:Function = null) : void
      {
         proxy.sendMessage(param1,param2,param3,param4,param5);
      }
      
      public function playEffect(param1:String, param2:String) : void
      {
         proxy.playEffect(param1,param2);
      }
      
      public function alert(param1:int = 0, param2:String = "") : void
      {
         proxy.alert(param1,param2);
      }
      
      public function againSure(param1:int = 0, param2:String = "", param3:Boolean = false) : WarnBar
      {
         return proxy.againSure(0,param2,param3);
      }
      
      public function getBagItemNum(param1:int) : int
      {
         return BagModelManager.getIns().getUseItemNumById(param1);
      }
      
      public function getTimerCountDown(param1:String, param2:int) : ITime
      {
         return proxy.getTimerCountDown(param1,param2);
      }
      
      public function updateSaveData(param1:Object) : void
      {
         proxy.updateSaveData(param1);
      }
      
      public function openModule(param1:String, param2:Object = null) : void
      {
         proxy.openModule(param1,param2);
      }
   }
}

