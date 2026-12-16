package xingdou.controls
{
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class MazeOpenShopCmd extends SimpleCommand
   {
      
      public function MazeOpenShopCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         super.execute(param1);
         facade.sendNotification("OPEN_STAR_MAZE_SHOP",param1.getBody());
      }
   }
}

