package modules.freeMaze.utils
{
   import com.ywxgame.models.manager.LocalDataManager;
   import models.GameData;
   import models.managers.DateModelManager;
   import models.vo.module.FreeMazeCommon;
   import modules.freeMaze.model.FMDataVo;
   import modules.freeMaze.model.FMItemVo;
   import modules.freeMaze.view.item.BasicItem;
   import modules.freeMaze.view.item.Door;
   import modules.freeMaze.view.item.Floor;
   import modules.freeMaze.view.item.MoveFloor;
   import modules.freeMaze.view.item.Snare;
   import modules.freeMaze.view.item.Wall;
   
   public class FMUnify
   {
      
      public static var recommendRemainTime:Number = 0;
      
      public static var gameOverData:Object = {};
      
      public function FMUnify()
      {
         super();
      }
      
      public static function get isPlayState() : Boolean
      {
         return FMConst.currState == 3;
      }
      
      public static function get isTestState1() : Boolean
      {
         return FMConst.currState == 11;
      }
      
      public static function get isTestState2() : Boolean
      {
         return FMConst.currState == 12;
      }
      
      public static function get isPlayTest() : Boolean
      {
         if(FMConst.currState == 3)
         {
            return true;
         }
         if(FMConst.currState == 11)
         {
            return true;
         }
         if(FMConst.currState == 12)
         {
            return true;
         }
         return false;
      }
      
      public static function get isEditTest1() : Boolean
      {
         if(FMConst.currState == 2)
         {
            return true;
         }
         if(FMConst.currState == 11)
         {
            return true;
         }
         return false;
      }
      
      public static function get isPlayTest2() : Boolean
      {
         if(FMConst.currState == 3)
         {
            return true;
         }
         if(FMConst.currState == 12)
         {
            return true;
         }
         return false;
      }
      
      public static function get roomName() : String
      {
         var _loc1_:String = FMConst.mazeName;
         if(_loc1_.split(":").length == 2)
         {
            _loc1_ = _loc1_.split(":")[1];
         }
         return _loc1_;
      }
      
      public static function getFMItemVo(param1:Object) : FMItemVo
      {
         return new FMItemVo(param1);
      }
      
      public static function getItemId(param1:int) : Number
      {
         return int(FMConst.itemId++ + param1);
      }
      
      public static function getConfigId(param1:Number) : int
      {
         var _loc2_:int = 10000;
         return int(int(param1 / _loc2_ * 10) * _loc2_ / 10);
      }
      
      public static function getLineName(param1:String, param2:Number) : String
      {
         var _loc3_:int = getConfigId(param2);
         return param1 + "_" + _loc3_;
      }
      
      public static function createItem(param1:String, param2:Boolean = true) : BasicItem
      {
         var _loc5_:BasicItem = null;
         var _loc6_:Array = param1.split("_");
         var _loc4_:String = _loc6_[0];
         var _loc3_:String = _loc6_[1];
         switch(_loc4_)
         {
            case "floor":
               _loc5_ = new Floor();
               break;
            case "moveFloor":
               _loc5_ = new MoveFloor();
               break;
            case "snare":
               _loc5_ = new Snare();
               break;
            case "door":
               _loc5_ = new Door();
               break;
            case "wall":
               _loc5_ = new Wall();
         }
         if(param2)
         {
            _loc5_.id = _loc4_ == "door" ? int(_loc3_) : getItemId(int(_loc3_));
         }
         else
         {
            _loc5_.id = int(_loc3_);
         }
         return _loc5_;
      }
      
      public static function get loadDataName() : String
      {
         return "freeMaze" + GameData.uid;
      }
      
      public static function get localData() : LocalDataManager
      {
         return LocalDataManager.getIns();
      }
      
      public static function encode(param1:String) : String
      {
         var _loc5_:* = null;
         var _loc4_:Array = param1.split("_");
         var _loc3_:String = Number(_loc4_[0]).toString(32);
         var _loc2_:String = _loc4_[1];
         return _loc3_ + _loc2_;
      }
      
      public static function decode(param1:String) : String
      {
         var _loc5_:* = null;
         var _loc4_:int = param1.length;
         var _loc3_:String = param1.substr(0,_loc4_ - 1);
         var _loc2_:String = param1.substr(_loc4_ - 1,1);
         return parseInt(_loc3_,32) + "_" + _loc2_;
      }
      
      public static function getRecommendTime(param1:int, param2:Number = 0) : String
      {
         var _loc3_:String = "";
         var _loc4_:Number = recommendRemainTime < GameData.serverTime ? GameData.serverTime : recommendRemainTime;
         if(param1 == 1)
         {
            _loc3_ = DateModelManager.getIns().getRemainDayAndTime(_loc4_ + param2);
         }
         else
         {
            _loc3_ = "截止时间：" + DateModelManager.getIns().getFullDateTimeHz(_loc4_ + param2);
         }
         return _loc3_;
      }
      
      public static function getTips(param1:FMDataVo) : String
      {
         var _loc5_:int = 0;
         var _loc4_:Array = FreeMazeCommon.criticism.split(";");
         var _loc2_:String = "";
         if(param1.criticism)
         {
            _loc5_ = 0;
            while(_loc5_ < _loc4_.length)
            {
               _loc2_ += _loc4_[_loc5_] + int(param1.criticism[_loc5_] / param1.outCnt * 100) + "% <br>";
               _loc5_++;
            }
         }
         var _loc3_:String = (FreeMazeCommon.standard * 100).toFixed(2) + "%";
         _loc2_ += "当前通关次数：" + param1.outCnt + "<br>";
         _loc2_ += "当前挑战总数：" + int(param1.inCnt) + "<br>";
         _loc2_ += "历史挑战总数：" + (int(param1.inCntTotal + param1.inCnt)) + "<br>";
         return _loc2_ + ("当前通关率：" + getPass(param1) + "<br>标准通关率：" + _loc3_ + "<br>");
      }
      
      public static function getPass(param1:Object, param2:int = 2) : String
      {
         return param1.outCnt == 0 ? "0.00%" : (param1.outCnt / param1.inCnt * 100).toFixed(param2) + "%";
      }
   }
}

