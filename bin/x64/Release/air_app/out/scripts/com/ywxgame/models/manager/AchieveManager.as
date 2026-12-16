package com.ywxgame.models.manager
{
   import com.wdcgame.utils.Singleton;
   import com.ywxgame.models.vo.TaskDataVo;
   import localachievement.AchievementBridge;
   import models.managers.UserModelManager;
   import modules.utils.Unify;
   
   public class AchieveManager extends Singleton
   {
      
      private var myxml:XML;
      
      private var childMenuVos:Object;
      
      private var childVos:Object;
      
      private var taskDic:Object = {};
      
      public function AchieveManager()
      {
         super();
      }
      
      public static function getIns() : AchieveManager
      {
         return Singleton.getIns(AchieveManager);
      }
      
      public function initData(param1:Object) : void
      {
         if(param1 && param1.hasOwnProperty("showPlayer"))
         {
         }
      }
      
      public function xmlData() : XML
      {
         var _loc12_:int = 0;
         var _loc13_:Object = null;
         _loc12_ = 0;
         _loc13_ = null;
         var _loc8_:Array = null;
         _loc12_ = 0;
         _loc13_ = null;
         _loc8_ = null;
         _loc12_ = 0;
         _loc13_ = null;
         var _loc6_:int = 0;
         var _loc18_:Array = null;
         var _loc11_:int = 0;
         var _loc4_:String = null;
         var _loc16_:String = null;
         var _loc1_:Boolean = false;
         var _loc9_:Array = null;
         var _loc10_:int = 0;
         var _loc20_:int = 0;
         var _loc15_:TaskDataVo = null;
         var _loc3_:Object = {};
         var _loc7_:Array = [];
         var _loc5_:int = 1;
         var _loc17_:String = "<node label=\"Root Node\">";
         var _loc19_:Array = Unify.vos("AchievementTree");
         var _loc14_:Array = [];
         childMenuVos = {};
         _loc12_ = 0;
         while(_loc12_ < _loc19_.length)
         {
            _loc13_ = _loc19_[_loc12_];
            if(_loc13_.type == 1)
            {
               _loc14_.push(_loc13_);
            }
            _loc12_++;
         }
         Unify.arraySortByParams(_loc19_,["order"]);
         _loc12_ = 0;
         while(_loc12_ < _loc19_.length)
         {
            _loc13_ = _loc19_[_loc12_];
            if(_loc13_.type == 2)
            {
               if(!childMenuVos[_loc13_.treeLabel])
               {
                  childMenuVos[_loc13_.treeLabel] = [];
               }
               _loc8_ = childMenuVos[_loc13_.treeLabel];
               _loc8_.push(_loc13_);
            }
            _loc12_++;
         }
         var _loc2_:Array = Unify.vos("Achievement");
         childVos = {};
         _loc12_ = 0;
         while(_loc12_ < _loc2_.length)
         {
            _loc13_ = _loc2_[_loc12_];
            if(!childVos[_loc13_.treeLabel])
            {
               childVos[_loc13_.treeLabel] = [];
            }
            _loc8_ = childVos[_loc13_.treeLabel];
            if(_loc13_.level < 9999)
            {
               _loc8_.push(_loc13_);
            }
            _loc12_++;
         }
         _loc12_ = 0;
         while(_loc12_ < _loc14_.length)
         {
            _loc13_ = _loc14_[_loc12_];
            _loc6_ = int(_loc13_.treeLabel);
            _loc17_ += "<node label=\"" + _loc13_.name + "\" id=\"" + _loc6_ + "\">";
            _loc18_ = childMenuVos[_loc13_.treeLabel];
            _loc11_ = 0;
            while(_loc11_ < _loc18_.length)
            {
               _loc13_ = _loc18_[_loc11_];
               _loc4_ = _loc6_ + "" + _loc5_++;
               _loc16_ = _loc6_ + "," + _loc13_.treeType;
               _loc1_ = false;
               _loc9_ = getChildVosByLabelType(_loc16_);
               _loc10_ = int(_loc9_.length);
               if(_loc10_ > 0)
               {
                  _loc20_ = 0;
                  while(_loc20_ < _loc10_)
                  {
                     _loc15_ = getAchieveTask(_loc9_[_loc20_].id);
                     if(_loc15_ && _loc15_.isCanGetReward)
                     {
                        _loc1_ = true;
                        break;
                     }
                     _loc20_++;
                  }
               }
               _loc17_ += "<node label=\"" + _loc13_.name + "\" id=\"" + _loc4_ + "\" labelType=\"" + _loc16_ + "\" hasCan=\"" + _loc1_ + "\">";
               _loc17_ = _loc17_ + "</node>";
               _loc11_++;
            }
            _loc5_ = 1;
            _loc17_ += "</node>";
            _loc12_++;
         }
         _loc17_ += "</node>";
         myxml = new XML(_loc17_);
         var _temp_13:* = myxml;
         return AchievementBridge.filteredXML(_temp_13,this);
      }
      
      public function getChildVosByLabelType(param1:String) : Array
      {
         var _loc7_:int = 0;
         var _loc9_:Object = null;
         var _loc4_:TaskDataVo = null;
         var _loc6_:Array = [];
         var _loc3_:Array = param1.split(",");
         var _loc8_:int = int(_loc3_[0]);
         var _loc2_:int = int(_loc3_[1]);
         var _loc5_:Array = childVos[_loc8_];
         if(_loc5_)
         {
            _loc7_ = 0;
            while(_loc7_ < _loc5_.length)
            {
               _loc9_ = _loc5_[_loc7_];
               if(_loc9_.treeType == _loc2_)
               {
                  _loc6_.push(_loc9_);
                  _loc4_ = getAchieveTask(_loc9_.id);
                  if(_loc4_)
                  {
                     _loc4_.config = _loc9_;
                     _loc9_.order2 = _loc4_.order;
                  }
               }
               _loc7_++;
            }
         }
         Unify.arraySortByParams(_loc6_,["order2","order"]);
         return _loc6_;
      }
      
      public function getAchieveTask(param1:Number) : TaskDataVo
      {
         return TaskDataVo(AchievementBridge.task(param1));
      }
      
      public function updateAchieveTask(param1:Object) : void
      {
         var _loc2_:TaskDataVo = taskDic[param1.id];
         if(_loc2_)
         {
            _loc2_.status = param1.status;
         }
      }
      
      public function checkTaskRP() : Boolean
      {
         var _loc4_:int = 0;
         var _loc2_:Object = null;
         var _loc3_:TaskDataVo = null;
         var _loc1_:Array = Unify.vos("Achievement");
         _loc4_ = 0;
         while(_loc4_ < _loc1_.length)
         {
            _loc2_ = _loc1_[_loc4_];
            _loc3_ = getAchieveTask(_loc2_.id);
            if(_loc3_ && _loc3_.isCanGetReward)
            {
               return true;
            }
            _loc4_++;
         }
         return false;
      }
      
      public function checkRewardRP() : Boolean
      {
         var _loc3_:Object = null;
         var _loc2_:Number = NaN;
         var _loc7_:int = 0;
         var _loc6_:Object = null;
         var _loc1_:Boolean = false;
         var _loc4_:Boolean = false;
         var _loc5_:Array = Unify.vos("AchievementReward");
         if(UserModelManager.getIns().getCurretPlayerInfo())
         {
            _loc3_ = UserModelManager.getIns().getCurretPlayerInfo().achieveReward;
            _loc2_ = Number(UserModelManager.getIns().getCurretPlayerInfo().achievementPoints || 0);
            _loc7_ = 0;
            while(_loc7_ < _loc5_.length)
            {
               _loc6_ = _loc5_[_loc7_];
               _loc1_ = Boolean(_loc3_[_loc6_.id]);
               if(!_loc1_ && _loc6_)
               {
                  _loc4_ = _loc2_ >= _loc6_.achievementPoints;
                  if(_loc4_)
                  {
                     return true;
                  }
               }
               _loc7_++;
            }
         }
         return false;
      }
      
      public function checkRedPoint() : Boolean
      {
         if(checkTaskRP())
         {
            return true;
         }
         if(checkRewardRP())
         {
            return true;
         }
         return false;
      }
      
      public function removeData() : void
      {
         taskDic = {};
      }
   }
}

