package models.vo
{
   import com.wdcgame.engine.model.SceneConfigVO;
   import com.wdcgame.utils.VoBasic;
   
   public class TownParam extends VoBasic
   {
      
      private var _id:int;
      
      private var _bid:int;
      
      private var _s:SceneConfigVO;
      
      public var onOpenNextAc:int;
      
      public function TownParam(param1:int, param2:int, param3:SceneConfigVO)
      {
         super();
         this._s = param3;
         this._bid = param2;
         this._id = param1;
      }
      
      public function get sceneConfig() : SceneConfigVO
      {
         return _s;
      }
      
      public function get Id() : int
      {
         return _id;
      }
      
      public function get bId() : int
      {
         return _bid;
      }
      
      public function IsTownCity() : Boolean
      {
         return this._bid > 0 && this._s.type == 2;
      }
      
      public function IsScene() : Boolean
      {
         return this._bid < 1 && this._s.type == 1;
      }
      
      public function IsWorld() : Boolean
      {
         return Id == 2;
      }
   }
}

