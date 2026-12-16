package xingdou.controls
{
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class MazeOpenTextEventCmd extends SimpleCommand
   {
      
      public function MazeOpenTextEventCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         super.execute(param1);
         facade.sendNotification("OPEN_STAR_MAZE_EVENT",param1.getBody());
      }
   }
}

