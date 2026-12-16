package modules.treeWater.model
{
   import com.ywxgame.models.manager.EveryDaySetting;
   import models.vo.module.TreeWaterVo;
   import modules.task.model.TaskProxy;
   import modules.utils.Unify;
   
   public class TreeWaterProxy extends TaskProxy
   {
      
      public static const NAME:String = "TreeWaterProxy";
      
      public static var helpVo:TreeWaterVo;
      
      public static var treeData:Object;
      
      private var score:int = 0;
      
      public function TreeWaterProxy(param1:String = null, param2:Object = null)
      {
         super("TreeWaterProxy",param2);
         helpVo = Unify.vo(1,"TreeWater");
      }
      
      public static function get friendNum() : int
      {
         var _loc1_:int = helpVo.treeWater1DayMax;
         var _loc2_:int = Unify.objLength(EveryDaySetting.getIns().meWaterOtherUid);
         return _loc1_ - _loc2_;
      }
      
      public static function get gameNum() : int
      {
         var _loc1_:int = helpVo.tenWaterDayNum;
         var _loc2_:int = EveryDaySetting.getIns().treePlantingGameCnt;
         return _loc1_ - _loc2_;
      }
      
      public static function getTreeFrame(param1:int) : int
      {
         var _loc4_:int = 0;
         var _loc2_:Array = helpVo.gradeGrowth;
         var _loc3_:int = _loc2_.length - 1;
         _loc4_ = 1;
         while(_loc4_ < _loc2_.length)
         {
            if(param1 < int(_loc2_[_loc4_]))
            {
               _loc3_ = _loc4_ - 1;
               break;
            }
            _loc4_++;
         }
         return _loc3_;
      }
      
      public static function getExpTip(param1:int) : String
      {
         var _loc7_:int = 0;
         var _loc5_:int = 0;
         var _loc3_:String = "";
         var _loc2_:Array = helpVo.gradeGrowth;
         var _loc6_:int = 0;
         var _loc4_:String = "";
         _loc7_ = 1;
         while(_loc7_ < _loc2_.length)
         {
            _loc5_ = int(_loc2_[_loc7_]);
            if(param1 < _loc5_)
            {
               _loc6_ = _loc5_;
               _loc4_ = helpVo.gradeName[_loc7_];
               break;
            }
            _loc7_++;
         }
         _loc6_ -= param1;
         if(_loc6_ >= 0)
         {
            _loc3_ = Unify.tip(1079,[_loc4_,_loc6_]);
         }
         else
         {
            _loc3_ = "植物已经成熟";
         }
         return _loc3_;
      }
      
      public static function getReward(param1:int = -1) : int
      {
         var _loc9_:int = 0;
         var _loc8_:int = 0;
         var _loc6_:Array = helpVo.gradeGrowth;
         var _loc4_:Array = helpVo.gradeRewardId;
         var _loc5_:Object = treeData.data.reward || {};
         var _loc3_:int = int(treeData.data.exp || 0);
         var _loc7_:Array = [];
         var _loc2_:int = 0;
         if(treeData.data.sow == 1)
         {
            _loc9_ = 1;
            while(_loc9_ < _loc6_.length)
            {
               _loc8_ = int(_loc6_[_loc9_]);
               if(_loc3_ >= _loc8_)
               {
                  _loc7_.push(_loc4_[_loc9_]);
               }
               _loc9_++;
            }
            if(param1 == -1)
            {
               _loc9_ = 0;
               while(_loc9_ < _loc7_.length)
               {
                  if(!_loc5_[_loc7_[_loc9_]])
                  {
                     _loc2_ = 1;
                  }
                  _loc9_++;
               }
            }
            else
            {
               _loc9_ = 0;
               while(_loc9_ < _loc7_.length)
               {
                  if(_loc7_[_loc9_] == param1)
                  {
                     if(!_loc5_[_loc7_[_loc9_]])
                     {
                        _loc2_ = 1;
                     }
                     else
                     {
                        _loc2_ = 2;
                     }
                  }
                  _loc9_++;
               }
            }
         }
         return _loc2_;
      }
      
      private function updateTree(param1:Object) : void
      {
         treeData = param1;
         facade.sendNotification("UPDATE_TREE",param1);
      }
      
      public function getInfo(param1:Object) : void
      {
         sendMessage("scene.activityHandler.getTreePlantingData",getInfoBack,param1);
      }
      
      private function getInfoBack(param1:Object) : void
      {
         updateTree(param1);
      }
      
      public function sow(param1:Object) : void
      {
         sendMessage("scene.activityHandler.treePlantingSowing",sowBack,param1);
      }
      
      private function sowBack(param1:Object) : void
      {
         updateTree(param1);
         this.alert(0,"种植成功");
      }
      
      public function goFriend(param1:Object) : void
      {
         sendMessage("scene.activityHandler.getTreePlantingData",goFriendBack,param1);
      }
      
      private function goFriendBack(param1:Object) : void
      {
         facade.sendNotification("OPEN_TREE_WATER_FRIEND",param1);
      }
      
      public function gameStart(param1:Object) : void
      {
         sendMessage("scene.activityHandler.treePlantingGameBegin",gameStartBack,param1);
      }
      
      private function gameStartBack(param1:Object) : void
      {
         EveryDaySetting.getIns().initData(param1);
      }
      
      public function gameOver(param1:Object) : void
      {
         score = param1.score;
         sendMessage("scene.activityHandler.treePlantingGameEnd",gameOverBack,param1);
         facade.sendNotification("PLAYER_EFFECT");
      }
      
      private function gameOverBack(param1:Object) : void
      {
         var _loc2_:int = param1.data.exp - treeData.data.exp;
         var _loc3_:Array = helpVo.tenWaterGame;
         if(score <= 0)
         {
            score = _loc3_[0];
         }
         else if(score >= 10)
         {
            score = _loc3_[10];
         }
         else
         {
            score = _loc3_[score];
         }
         this.alert(0,Unify.tip(1085,[score,_loc2_]));
         updateTree(param1);
      }
      
      public function friendWater(param1:Object) : void
      {
         sendMessage("scene.activityHandler.treePlantingWater_other",friendWaterBack,param1);
      }
      
      private function friendWaterBack(param1:Object) : void
      {
         EveryDaySetting.getIns().initData(param1);
         this.alert(0,Unify.tip(1086,param1.data.name));
         facade.sendNotification("scene.activityHandler.treePlantingWater_other",param1);
         facade.sendNotification("PLAYER_EFFECT");
      }
      
      public function myWater(param1:Object) : void
      {
         sendMessage("scene.activityHandler.treePlantingWater_self",myWaterBack,param1);
      }
      
      private function myWaterBack(param1:Object) : void
      {
         updateTree(param1);
         this.alert(1084);
         facade.sendNotification("PLAYER_EFFECT");
      }
      
      public function log(param1:Object) : void
      {
         sendMessage("scene.activityHandler.treePlantingExpLog",logBack,param1);
      }
      
      private function logBack(param1:Object) : void
      {
         facade.sendNotification("scene.activityHandler.treePlantingExpLog",param1);
      }
      
      public function reward(param1:Object) : void
      {
         sendMessage("scene.activityHandler.getTreePlantingReward",rewardBack,param1);
      }
      
      private function rewardBack(param1:Object) : void
      {
         this.updateSaveData(param1);
         updateTree(param1);
      }
      
      override protected function commitBack(param1:Object) : void
      {
         super.commitBack(param1);
         facade.sendNotification("UPDATE_WATER",param1.give[0].count);
      }
   }
}

