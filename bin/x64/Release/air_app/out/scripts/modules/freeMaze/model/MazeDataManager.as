package modules.freeMaze.model
{
   import com.wdcgame.utils.Singleton;
   import localfix.LocalFreeMazeUI;
   import modules.freeMaze.utils.FMConst;
   import modules.freeMaze.utils.FMUnify;
   import modules.freeMaze.view.edit.CreateMazeData;
   import modules.freeMaze.view.map.MapItem;
   
   public class MazeDataManager
   {
      
      private var currMaze:FMDataVo;
      
      private var mazeDatas:Array = [];
      
      private var maps:Array;
      
      public function MazeDataManager()
      {
         super();
      }
      
      public static function getIns() : MazeDataManager
      {
         return Singleton.getIns(MazeDataManager);
      }
      
      public function clearData() : void
      {
         mazeDatas.length = 0;
      }
      
      public function pushData(param1:FMDataVo) : void
      {
         mazeDatas.push(param1);
      }
      
      public function getMazeData(param1:int) : FMDataVo
      {
         return mazeDatas[param1];
      }
      
      public function get mazeCount() : int
      {
         return mazeDatas.length;
      }
      
      public function setCurrMaze(param1:FMDataVo) : void
      {
         currMaze = param1;
      }
      
      public function getCurrMaze() : FMDataVo
      {
         return currMaze;
      }
      
      public function setMapData(param1:Array) : void
      {
         maps = param1;
      }
      
      public function getCurrRoom(param1:int) : FMRoomVo
      {
         for each(var _loc2_:MapItem in maps)
         {
            if(_loc2_.roomVo.roomId == param1)
            {
               return _loc2_.roomVo;
            }
         }
         return null;
      }
      
      public function get hasExitDoor() : Boolean
      {
         for each(var _loc1_:MapItem in maps)
         {
            for each(var _loc2_:Object in _loc1_.roomVo.door)
            {
               if(FMUnify.getConfigId(_loc2_.id) == 12000)
               {
                  return true;
               }
            }
         }
         return false;
      }
      
      public function removeDoor(param1:int, param2:int) : void
      {
         for each(var _loc3_:MapItem in maps)
         {
            if(_loc3_.roomVo.roomId == param1)
            {
               delete _loc3_.roomVo.door[param2];
            }
         }
      }
      
      public function recreate() : String
      {
         var _loc1_:CreateMazeData = new CreateMazeData();
         currMaze.data = _loc1_.getNewData(currMaze.pos + 4) as String;
         LocalFreeMazeUI.writeDraft(FMConst.mazeName,currMaze.data);
         return currMaze.data;
      }
   }
}

