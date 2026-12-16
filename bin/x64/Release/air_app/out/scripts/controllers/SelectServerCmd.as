package controllers
{
   import models.GameData;
   import models.net.SelServerSocketProxy;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class SelectServerCmd extends SimpleCommand
   {
      
      public function SelectServerCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:Object = {};
         _loc2_.host = GameData.ip;
         _loc2_.port = GameData.port;
         facade.registerProxy(new SelServerSocketProxy(_loc2_.host,_loc2_.port));
      }
   }
}

