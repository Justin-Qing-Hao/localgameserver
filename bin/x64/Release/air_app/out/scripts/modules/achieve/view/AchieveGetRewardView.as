package modules.achieve.view
{
   import com.ywxgame.models.manager.AchieveManager;
   import com.ywxgame.models.vo.TaskDataVo;
   import flash.events.MouseEvent;
   import models.managers.UserModelManager;
   import modules.basic.BasicGetRewardView;
   import modules.basic.BasicViewScroll;
   import modules.utils.Unify;
   
   public class AchieveGetRewardView extends BasicViewScroll
   {
      
      private var view:BasicGetRewardView;
      
      private var ids:Array = [];
      
      private var rIds:Array = [];
      
      private var type:int = 0;
      
      private var labelType:String;
      
      public function AchieveGetRewardView()
      {
         super();
      }
      
      override protected function render() : void
      {
         view = new BasicGetRewardView();
         view.isShowRemain = false;
         this.addChild(view);
         view.btnClose.addEventListener("click",onClick);
      }
      
      public function start(param1:Object) : void
      {
         this.labelType = String(param1);
         setData(this.labelType);
         sendMessage();
      }
      
      private function setData(param1:String) : void
      {
         var _loc3_:Array = null;
         var _loc2_:int = 0;
         var _loc6_:int = 0;
         var _loc5_:Object = null;
         var _loc4_:TaskDataVo = null;
         ids = [];
         if(param1 == "reward")
         {
            this.checkRewardIds();
         }
         else
         {
            _loc3_ = AchieveManager.getIns().getChildVosByLabelType(param1);
            _loc2_ = int(_loc3_.length);
            _loc6_ = 0;
            while(_loc6_ < _loc2_)
            {
               _loc5_ = _loc3_[_loc6_];
               _loc4_ = AchieveManager.getIns().getAchieveTask(_loc5_.id);
               if(_loc4_ && _loc4_.isCanGetReward)
               {
                  ids.push(_loc5_.id);
               }
               _loc6_++;
            }
         }
         view.totalPage = ids.length;
      }
      
      protected function checkRewardIds() : void
      {
         var _loc7_:int = 0;
         var _loc6_:Object = null;
         var _loc1_:Boolean = false;
         var _loc4_:Boolean = false;
         rIds = [];
         var _loc5_:Array = Unify.vos("AchievementReward");
         var _loc3_:Object = UserModelManager.getIns().getCurretPlayerInfo().achieveReward;
         var _loc2_:Number = Number(UserModelManager.getIns().getCurretPlayerInfo().achievementPoints || 0);
         _loc7_ = 0;
         while(_loc7_ < _loc5_.length)
         {
            _loc6_ = _loc5_[_loc7_];
            _loc1_ = Boolean(_loc3_[_loc6_.id]);
            if(!_loc1_)
            {
               _loc4_ = _loc2_ >= _loc6_.achievementPoints;
               if(_loc4_)
               {
                  rIds.push(_loc6_.id);
               }
            }
            _loc7_++;
         }
      }
      
      protected function sendMessage() : void
      {
         var _loc1_:int = 0;
         if(this.parent)
         {
            if(ids.length > 0)
            {
               _loc1_ = ids.shift();
               type = 1;
               getReward({
                  "id":_loc1_,
                  "type":type
               });
            }
            else if(rIds.length > 0)
            {
               _loc1_ = rIds.shift();
               type = 2;
               getReward({
                  "id":_loc1_,
                  "type":type
               });
            }
            else
            {
               this.checkOver();
            }
         }
      }
      
      public function getReward(param1:Object) : void
      {
         this.newDispatchEvent("event-click",param1);
      }
      
      public function getRewardBack(param1:Object) : void
      {
         var _loc3_:int = 0;
         var _loc2_:Object = null;
         if(this.labelType != "reward")
         {
            if(param1.newQuest && param1.newQuest.length > 0)
            {
               _loc3_ = 0;
               while(_loc3_ < param1.newQuest.length)
               {
                  _loc2_ = param1.newQuest[_loc3_];
                  if(_loc2_.status == 2)
                  {
                     ids.push(_loc2_.id);
                  }
                  _loc3_++;
               }
            }
         }
         view.updateData(param1);
         sendMessage();
      }
      
      protected function checkOver() : void
      {
         if(ids.length == 0)
         {
            if(rIds.length == 0)
            {
               view.alert(667);
               Unify.sendNotification("UPDATE_RED_POINT");
            }
         }
      }
      
      protected function removeView() : void
      {
         this.removeFromParent();
      }
      
      protected function onClick(param1:MouseEvent) : void
      {
         this.removeView();
      }
   }
}

