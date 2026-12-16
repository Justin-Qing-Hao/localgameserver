package com.wdcgame.frame
{
   import org.puremvc.as3.patterns.facade.Facade;
   
   public class ApplicationFacade extends Facade
   {
      
      private static var _ins:ApplicationFacade;
      
      public var StartGameCmdClass:Class;
      
      private var _gameMediatorClass:Class;
      
      public function ApplicationFacade()
      {
         super();
      }
      
      public static function getInstance() : ApplicationFacade
      {
         if(_ins == null)
         {
            _ins = new ApplicationFacade();
         }
         return _ins;
      }
      
      override protected function initializeController() : void
      {
         super.initializeController();
         registerCommand("START_UP",StartupCommand);
      }
      
      public function startUp(param1:*) : void
      {
         sendNotification("START_UP",param1);
      }
      
      public function set gameMediatorClass(param1:Class) : void
      {
         _gameMediatorClass = param1;
      }
      
      public function get gameMediatorClass() : Class
      {
         return _gameMediatorClass;
      }
   }
}

