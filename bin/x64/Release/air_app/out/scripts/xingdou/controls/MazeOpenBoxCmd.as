package xingdou.controls
{
   import models.vo.RequestVO;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class MazeOpenBoxCmd extends SimpleCommand
   {
      
      public function MazeOpenBoxCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         super.execute(param1);
         var _loc2_:RequestVO = new RequestVO("scene.mazeHandler.getRewardList",{},callBack);
         facade.sendNotification("cmdRequestServer",_loc2_);
      }
      
      private function callBack(param1:Object) : void
      {
         facade.sendNotification("OPEN_STAR_MAZE_BOX",param1);
      }
   }
}

