package modules.freeMaze.model
{
   import modules.freeMaze.view.map.MapEditTool;
   import modules.freeMaze.view.map.MapItem;
   
   public class DataEdit
   {
      
      private var maps:Array;
      
      public function DataEdit(param1:Array)
      {
         super();
         this.maps = param1;
      }
      
      public function get editData() : String
      {
         var _loc6_:Object = null;
         var _loc3_:String = null;
         var _loc1_:int = 0;
         var _loc5_:String = "{";
         var _loc8_:int = 0;
         for each(var _loc4_:MapItem in maps)
         {
            _loc6_ = _loc4_.roomVo;
            _loc3_ = "\"" + _loc6_["roomId"] + "\":" + JSON.stringify(_loc6_) + ",";
            _loc5_ += _loc3_;
         }
         var _loc7_:Object = {};
         var _loc2_:Array = SkinDataManager.getIns().skinConfigIds;
         _loc8_ = 0;
         while(_loc8_ < _loc2_.length)
         {
            _loc1_ = int(_loc2_[_loc8_]);
            _loc7_[_loc1_] = SkinDataManager.getIns().getSelectSkin(_loc1_);
            _loc8_++;
         }
         _loc5_ += "\"skin\":" + JSON.stringify(_loc7_) + ",";
         _loc5_ = _loc5_ + ("\"pos\":" + MazeDataManager.getIns().getCurrMaze().pos);
         return _loc5_ + "}";
      }
      
      public function createData(param1:Object, param2:MapEditTool) : void
      {
         var _loc5_:FMRoomVo = null;
         if(param1)
         {
            for each(var _loc4_:MapItem in maps)
            {
               _loc5_ = _loc4_.roomVo;
               _loc4_.roomData = param1[_loc5_.roomId];
            }
         }
         for each(_loc4_ in maps)
         {
            _loc5_ = _loc4_.roomVo;
            for(var _loc3_:String in _loc5_.door)
            {
               for each(var _loc6_:MapItem in maps)
               {
                  if(int(_loc3_) == _loc6_.roomVo.roomId)
                  {
                     param2.drawLine(_loc4_);
                     param2.drawLine(_loc6_);
                  }
               }
            }
         }
      }
   }
}

