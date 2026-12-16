package models.vo
{
   import com.wdcgame.utils.Vector2D;
   import com.wdcgame.utils.VoBasic;
   
   public class GateWayParam extends VoBasic
   {
      
      public static const ExitBattleNoResult:int = -1;
      
      public static const ExitBattle:int = 1;
      
      public static const ExitBattleFU:int = 11;
      
      public static const ToOtherBattle:int = 2;
      
      public static const TransPostion:int = 3;
      
      public static const ReplayBattle:int = 4;
      
      public static const GotoTownCity:int = 5;
      
      public static const ToOtherTower:int = 6;
      
      public var type:int;
      
      public var battleId:int;
      
      private var _bids:Array;
      
      public var otherData:Object;
      
      private var _deleRes:Boolean;
      
      public var whoPos:Vector2D;
      
      public var noClearBattleAndSound:Boolean;
      
      public function GateWayParam(param1:int, param2:int, param3:Array, param4:Boolean)
      {
         super();
         this.deleRes = param4;
         this._bids = param3;
         battleId = param2;
         this.type = param1;
      }
      
      public function get deleRes() : Boolean
      {
         return _deleRes;
      }
      
      public function set deleRes(param1:Boolean) : void
      {
         _deleRes = param1;
      }
      
      public function get bids() : Array
      {
         return _bids;
      }
   }
}

