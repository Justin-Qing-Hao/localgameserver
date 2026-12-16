package models.vo.module
{
   import com.wdcgame.utils.VoBasic;
   import com.ywxgame.models.manager.FunctionOpenManager;
   import flash.geom.Point;
   import models.managers.DateModelManager;
   
   public class ActivityVo extends VoBasic
   {
      
      public var id:int;
      
      public var type:int;
      
      public var name:String;
      
      public var icon:String;
      
      public var picture:String;
      
      public var webUrl:String;
      
      public var iconUrl:String;
      
      public var rewardId:String;
      
      public var receiveNum:int;
      
      public var shelfTime:String;
      
      public var underTime:String;
      
      public var showShelfTime:String;
      
      public var showUnderTime:String;
      
      public var order:int;
      
      public var dungeonId:String;
      
      public var challengeAgainPointTicket:int;
      
      public var itemId:String;
      
      public var itemIds:Array;
      
      public var star:int;
      
      public var helpIcon:String;
      
      public var childId:String;
      
      public var childIds:Array;
      
      public var location:String;
      
      public var isInput:int;
      
      public var posName:String;
      
      public var weekDay:String;
      
      public var btnLabel:String;
      
      public var roleConditions:int;
      
      public var posNames:Array;
      
      public var resetType:int = 0;
      
      public var argot:String;
      
      public var functionOpen:int;
      
      public const LOC_ACTIVITY:int = 1;
      
      public const LOC_MAIN:int = 2;
      
      public const LOC_CITY:int = 3;
      
      public const LOC_TIME:int = 4;
      
      public function ActivityVo()
      {
         super();
      }
      
      override public function buildFromObject(param1:Object) : void
      {
         super.buildFromObject(param1);
         childIds = childId.split(";");
         itemIds = itemId.split(";");
         posNames = posName.split(";");
      }
      
      public function showLocation(param1:int) : Boolean
      {
         if(location == "-1")
         {
            return false;
         }
         var _loc2_:int = location.indexOf(param1.toString());
         return _loc2_ != -1;
      }
      
      public function get openTime() : Boolean
      {
         if(DateModelManager.getIns().isTimeWithin(showShelfTime,showUnderTime))
         {
            if(functionOpen == -1)
            {
               return true;
            }
            return FunctionOpenManager.getIns().isOpenById(functionOpen);
         }
         return false;
      }
      
      public function get btnName() : String
      {
         return posNames[2];
      }
      
      public function get btnPosition() : Point
      {
         return new Point(posNames[0],posNames[1]);
      }
   }
}

