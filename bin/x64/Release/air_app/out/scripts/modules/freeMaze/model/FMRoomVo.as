package modules.freeMaze.model
{
   import com.wdcgame.utils.VoBasic;
   
   public class FMRoomVo extends VoBasic
   {
      
      public var floor:Object = {};
      
      public var moveFloor:Object = {};
      
      public var door:Object = {};
      
      public var prop:Object = {};
      
      public var snare:Object = {};
      
      public var wall:Object = {91000:{
         "id":91000,
         "x":0,
         "y":0
      }};
      
      public var roomId:int = -1;
      
      public function FMRoomVo()
      {
         super();
      }
      
      public function clearData() : void
      {
         floor = null;
         moveFloor = null;
         door = null;
         prop = null;
         snare = null;
         wall = null;
      }
   }
}

