package modules.growth.view
{
   import com.ywxgame.models.manager.EveryDaySetting;
   import com.ywxgame.models.manager.EveryWeekSetting;
   import com.ywxgame.models.manager.TaskManager;
   import com.ywxgame.models.vo.TaskDataVo;
   import flash.events.MouseEvent;
   import models.vo.module.ItemVoManager;
   import models.vo.module.LivenessRewardVo;
   import modules.basic.BasicGetRewardView;
   import modules.basic.BasicViewScroll;
   import modules.utils.Unify;
   
   public class GrowthGetRewardView extends BasicViewScroll
   {
      
      private var view:BasicGetRewardView;
      
      private var ids:Array = [];
      
      private var rIds:Array = [];
      
      private var type:int = 0;
      
      public function GrowthGetRewardView()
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
      
      public function start() : void
      {
         setData();
         sendMessage();
      }
      
      private function setData() : void
      {
         var _loc5_:int = 0;
         var _loc4_:Object = null;
         var _loc3_:TaskDataVo = null;
         ids = [];
         var _loc2_:Array = Unify.vos("Liveness");
         var _loc1_:int = int(_loc2_.length);
         _loc5_ = 0;
         while(_loc5_ < _loc1_)
         {
            _loc4_ = _loc2_[_loc5_];
            _loc3_ = TaskManager.getIns().getLivenessData(_loc4_.id);
            if(_loc3_ && _loc3_.isCanGetReward)
            {
               ids.push(_loc4_.id);
            }
            _loc5_++;
         }
         view.totalPage = ids.length;
         this.checkRewardIds();
         if(ids.length == 0)
         {
            if(rIds.length == 0)
            {
               view.alert(667);
               this.removeView();
            }
         }
      }
      
      protected function checkRewardIds() : void
      {
         var _loc5_:int = 0;
         var _loc1_:LivenessRewardVo = null;
         rIds = [];
         var _loc2_:int = EveryDaySetting.getIns().activePoint;
         var _loc3_:int = EveryWeekSetting.getIns().activePoint;
         var _loc4_:Array = ItemVoManager.getIns().getConfigVosByKey("LivenessReward");
         _loc5_ = 0;
         while(_loc5_ < _loc4_.length)
         {
            _loc1_ = _loc4_[_loc5_];
            if(_loc2_ >= _loc1_.activePoint && _loc1_.livenessType == 0)
            {
               if(!EveryDaySetting.getIns().livenessReward.hasOwnProperty(_loc1_.id))
               {
                  rIds.push(_loc1_.id);
               }
            }
            if(_loc3_ >= _loc1_.activePoint && _loc1_.livenessType == 1)
            {
               if(!EveryWeekSetting.getIns().livenessReward.hasOwnProperty(_loc1_.id))
               {
                  rIds.push(_loc1_.id);
               }
            }
            _loc5_++;
         }
         view.totalPage += rIds.length;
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
         }
      }
      
      public function getReward(param1:Object) : void
      {
         this.newDispatchEvent("event-click",param1);
      }
      
      public function getRewardBack(param1:Object) : void
      {
         if(type == 1 && ids.length == 0)
         {
            view.totalPage = 0;
            this.checkRewardIds();
         }
         view.updateData(param1);
         sendMessage();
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

