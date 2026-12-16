package models.vo
{
   import com.wdcgame.engine.model.LevelResultParamBase;
   
   public class LevelResultParam extends LevelResultParamBase
   {
      
      public static const ESCAPE:int = 1;
      
      public static const SAME:int = 2;
      
      public static const NOT_END:int = 3;
      
      public static const FAIL:int = 4;
      
      public static const SUCCESS:int = 5;
      
      public static var QUIT:int = 1;
      
      private var _hpPer:Number;
      
      private var _mpPer:Number;
      
      public var enterW:Boolean;
      
      public var players:Vector.<UserVO>;
      
      private var _star:int;
      
      private var _mutilResult:int;
      
      private var _levelId:int;
      
      public var starInfo:int;
      
      public var rewardItems:Object;
      
      public var targetId:String;
      
      public var pk:Object;
      
      public var pvp:Object;
      
      public var pvp2:Object;
      
      public var card:Object;
      
      public var unionBoss:Object;
      
      public var worldBoss:Object;
      
      public var curFrame:int;
      
      public var data:Object;
      
      public var isXingDou:Boolean;
      
      public var pvpVideo:Object;
      
      public var pvp2Video:Boolean;
      
      public var video:Boolean;
      
      private var _useMagicWeaponCnt:int;
      
      private var _killMonsterCnt:int;
      
      private var _useBossCardCnt:int;
      
      private var _from:String;
      
      public function LevelResultParam(param1:Boolean, param2:Number, param3:int, param4:Number, param5:Number, param6:int, param7:int, param8:int, param9:int, param10:int, param11:int, param12:String)
      {
         super(param1,param2,param3);
         this._killMonsterCnt = param10;
         this._useMagicWeaponCnt = param9;
         this._useBossCardCnt = param11;
         this._levelId = param7;
         this._mpPer = param5;
         this._hpPer = param4;
         this._star = param6;
         this._mutilResult = param8;
         this._from = param12 || "";
      }
      
      public function get killMonsterCnt() : int
      {
         return _killMonsterCnt;
      }
      
      public function get useMagicWeaponCnt() : int
      {
         return _useMagicWeaponCnt;
      }
      
      public function get useBossCardCnt() : int
      {
         return _useBossCardCnt;
      }
      
      public function get levelId() : int
      {
         return _levelId;
      }
      
      public function get mutilResult() : int
      {
         return _mutilResult;
      }
      
      public function get from() : String
      {
         return _from;
      }
      
      public function get star() : int
      {
         return _star;
      }
      
      public function get hpPer() : Number
      {
         return _hpPer;
      }
      
      public function get mpPer() : Number
      {
         return _mpPer;
      }
      
      override public function toString() : String
      {
         var _loc1_:String = super.toString();
         _loc1_ += "|win:" + win;
         _loc1_ += "|time:" + time;
         _loc1_ += "|hitComboMax:" + hitComboMax;
         _loc1_ += "|hpPer:" + hpPer;
         return _loc1_ + ("|mpPer:" + mpPer);
      }
   }
}

