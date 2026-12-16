package modules.tool.model
{
   import models.GameData;
   import models.managers.DateModelManager;
   import models.vo.module.OpenTimeVo;
   import modules.utils.Unify;
   
   public class ToolManager
   {
      
      private static var topIcons:Array;
      
      private static var topIconKeyName:Object = [];
      
      public function ToolManager()
      {
         super();
      }
      
      public static function initData() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Object = null;
         topIcons = Unify.vos("ToolTopIcon");
         _loc2_ = 0;
         while(_loc2_ < topIcons.length)
         {
            _loc1_ = topIcons[_loc2_];
            topIconKeyName[_loc1_.content] = _loc1_;
            _loc2_++;
         }
      }
      
      public static function isOverOpen(param1:String) : Boolean
      {
         if(topIconKeyName[param1])
         {
            return topIconKeyName[param1].isOverOpen == 1;
         }
         return false;
      }
      
      public static function openTimes(param1:String) : Object
      {
         var _loc4_:String = topIconKeyName[param1].openTime;
         var _loc10_:int = int(_loc4_.split(";")[0]);
         var _loc8_:int = int(_loc4_.split(";")[1]);
         _loc10_ = Unify.getOpenTimeId(_loc10_);
         if(_loc10_ == 0)
         {
            return {
               "isOpen1":false,
               "isOpen2":false,
               "downTime":0
            };
         }
         var _loc2_:OpenTimeVo = Unify.vo(_loc10_,"OpenTime") as OpenTimeVo;
         var _loc12_:Array = _loc2_.time.split("-");
         var _loc5_:String = DateModelManager.getIns().getFullDatetime(GameData.serverTime);
         var _loc3_:String = _loc5_.split(" ")[0] + " " + _loc12_[0];
         var _loc13_:String = _loc5_.split(" ")[0] + "-" + _loc12_[0];
         var _loc14_:String = _loc5_.split(" ")[0] + "-" + _loc12_[1];
         var _loc6_:Date = new Date(_loc3_);
         var _loc7_:Date = new Date(_loc3_);
         _loc6_.time -= _loc8_ * 1000;
         _loc3_ = DateModelManager.getIns().getFullDatetimeOther(_loc6_.time);
         var _loc9_:Boolean = DateModelManager.getIns().isTimeWithin(_loc3_,_loc13_);
         var _loc11_:Boolean = DateModelManager.getIns().isTimeWithin(_loc3_,_loc14_) && _loc2_.isOpen == 1;
         _loc8_ = (_loc7_.time - GameData.serverTime) / 1000;
         return {
            "isOpen1":_loc9_,
            "isOpen2":_loc11_,
            "downTime":_loc8_
         };
      }
      
      public static function openTimeData(param1:String) : Object
      {
         var _loc12_:Array = null;
         var _loc6_:String = null;
         var _loc8_:int = 0;
         var _loc3_:Array = null;
         var _loc4_:String = null;
         var _loc13_:String = null;
         var _loc9_:Boolean = false;
         var _loc7_:Date = null;
         var _loc10_:int = 0;
         var _loc5_:String = topIconKeyName[param1].openTime;
         var _loc11_:int = int(_loc5_.split(";")[0]);
         _loc11_ = Unify.getOpenTimeId(_loc11_);
         var _loc2_:OpenTimeVo = Unify.vo(_loc11_,"OpenTime") as OpenTimeVo;
         if(_loc2_)
         {
            _loc12_ = _loc2_.time.split(";");
            _loc6_ = DateModelManager.getIns().getFullDatetime(GameData.serverTime);
            _loc8_ = 0;
            while(_loc8_ < _loc12_.length)
            {
               _loc3_ = _loc12_[_loc8_].split("-");
               _loc4_ = _loc6_.split(" ")[0] + "-" + _loc3_[0];
               _loc13_ = _loc6_.split(" ")[0] + "-" + _loc3_[1];
               _loc9_ = DateModelManager.getIns().isTimeWithin(_loc4_,_loc13_);
               if(_loc9_)
               {
                  _loc7_ = new Date(_loc13_);
                  _loc10_ = (_loc7_.time - GameData.serverTime) / 1000;
                  return {
                     "isOpen":true,
                     "downTime":_loc10_
                  };
               }
               _loc8_++;
            }
         }
         return {"isOpen":false};
      }
   }
}

