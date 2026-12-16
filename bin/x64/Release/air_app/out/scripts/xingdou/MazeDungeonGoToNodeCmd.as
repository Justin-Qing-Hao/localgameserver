package xingdou
{
   import com.wdcgame.frame.ApplicationFacade;
   import com.wdcgame.utils.SimpleTextLog;
   import modules.utils.CreateComponent;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class MazeDungeonGoToNodeCmd extends SimpleCommand
   {
      
      public static var HasSend:Boolean = false;
      
      private var currMazeNode:MazeNode;
      
      private var _enterEvent:Object;
      
      public function MazeDungeonGoToNodeCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc3_:Object = null;
         super.execute(param1);
         if(HasSend)
         {
            return;
         }
         currMazeNode = param1.getBody() as MazeNode;
         var _loc2_:Boolean = MazeDungeonManager.getIns().strength >= 5;
         var _loc4_:Object = MazeDungeonManager.getIns().pos;
         if(_loc4_ && currMazeNode)
         {
            if(_loc4_.x == currMazeNode.rowNum && _loc4_.y == currMazeNode.index)
            {
               if(_loc4_.event == 500)
               {
                  _loc2_ = true;
               }
            }
         }
         if(_loc2_)
         {
            HasSend = true;
            _loc3_ = {
               "x":currMazeNode.rowNum,
               "y":currMazeNode.index
            };
            SimpleTextLog.getIns().log("x=" + _loc3_.x + "y=" + _loc3_.y);
            MazeDungeonManager.getIns().Request("scene.mazeHandler.goto",_loc3_,onBack);
         }
         else
         {
            CreateComponent.createAutoWarnBar("",3,460);
         }
      }
      
      private function onBack(param1:Object) : void
      {
         var _loc2_:int = 0;
         HasSend = false;
         SimpleTextLog.getIns().log(JSON.stringify(param1));
         if(param1.hasOwnProperty("code") && param1.code == 200)
         {
            MazeDungeonManager.getIns().Give(param1);
            currMazeNode.state = "active";
            currMazeNode.hasEnter = true;
            MazeDungeonManager.getIns().OnGoTo(param1.event,param1.param);
            MazeDungeonManager.getIns().SetCurrentNode(currMazeNode);
            _loc2_ = int(param1.event);
            switch(_loc2_)
            {
               case 101:
                  facade.sendNotification("CMD_MAZE_OPEN_TEXT_EVET",param1);
                  break;
               case 201:
               case 202:
               case 203:
                  HasSend = true;
                  this._enterEvent = {
                     "event":param1.event,
                     "param":param1.param
                  };
                  MazeDungeonManager.getIns().Request("scene.mazeHandler.enterDungeon",{},onEnterDungeon);
                  break;
               case 301:
                  HasSend = true;
                  MazeDungeonManager.getIns().Request("scene.mazeHandler.getShopData",{},onGetShopData);
                  MazeDungeonManager.getIns().pos = {
                     "x":currMazeNode.rowNum,
                     "y":currMazeNode.index,
                     "status":1
                  };
                  MazeDungeonManager.getIns().posHistory.push([currMazeNode.rowNum,currMazeNode.index]);
                  facade.sendNotification("NF_MazeDungeon_GO_TO",MazeDungeonManager.getIns().pos);
                  break;
               case 401:
                  currMazeNode.state = "close";
                  MazeDungeonManager.getIns().pos = {
                     "x":currMazeNode.rowNum,
                     "y":currMazeNode.index,
                     "status":1
                  };
                  MazeDungeonManager.getIns().posHistory.push([currMazeNode.rowNum,currMazeNode.index]);
                  facade.sendNotification("NF_MazeDungeon_GO_TO",MazeDungeonManager.getIns().pos);
                  MazeDungeonManager.getIns().Tip(param1);
                  break;
               case 501:
               case 500:
                  HasSend = true;
                  MazeDungeonManager.getIns().Request("scene.mazeHandler.getRewardList",{},onGetRewardListData);
            }
         }
      }
      
      private function onGetShopData(param1:Object) : void
      {
         HasSend = false;
         ApplicationFacade.getInstance().sendNotification("CMD_MAZE_OPEN_SHOP",param1);
      }
      
      private function onGetRewardListData(param1:Object) : void
      {
         HasSend = false;
         ApplicationFacade.getInstance().sendNotification("CMD_MAZE_OPEN_BOX",param1);
      }
      
      private function onEnterDungeon(param1:Object) : void
      {
         var _loc2_:Object = null;
         SimpleTextLog.getIns().log2(param1);
         HasSend = false;
         if(param1.hasOwnProperty("code") && param1.code == 200)
         {
            _loc2_ = {};
            if(_enterEvent.hasOwnProperty("event"))
            {
               _loc2_[0] = _enterEvent.event;
            }
            if(_enterEvent.hasOwnProperty("param"))
            {
               _loc2_[1] = _enterEvent.param;
            }
            ApplicationFacade.getInstance().sendNotification("CMD_MAZE_GOTO_BATTLE",_loc2_);
         }
      }
   }
}

