package modules.activity.model
{
   import com.ywxgame.models.manager.ActivityManager;
   import com.ywxgame.models.manager.EveryDaySetting;
   import com.ywxgame.models.manager.EveryWeekSetting;
   import models.proxys.RequestProxy;
   import models.vo.module.ActivityVo;
   import models.vo.module.ItemVoManager;
   import modules.utils.Unify;
   import platforms.Platrom870;
   
   public class ActivityProxy extends RequestProxy
   {
      
      public static const NAME:String = "ActivityProxy";
      
      public function ActivityProxy(param1:String = null, param2:Object = null)
      {
         super("ActivityProxy",param2);
      }
      
      public function get list() : Array
      {
         var _loc3_:Object = null;
         var _loc4_:ActivityVo = null;
         var _loc2_:Array = [];
         var _loc1_:Object = ItemVoManager.getIns().getConfigData("Activity");
         for(var _loc5_:String in _loc1_)
         {
            _loc3_ = _loc1_[_loc5_];
            _loc4_ = new ActivityVo();
            _loc4_.buildFromObject(_loc3_);
            if(_loc4_.showLocation(1) && _loc4_.openTime && noIn870(_loc4_))
            {
               if(_loc4_.roleConditions == 0)
               {
                  _loc2_.push(_loc4_);
               }
               else if(Unify.checkRole(_loc4_.roleConditions))
               {
                  _loc2_.push(_loc4_);
               }
            }
         }
         Unify.arraySortByParam(_loc2_,"order");
         return _loc2_;
      }
      
      private function noIn870(param1:ActivityVo) : Boolean
      {
         if(param1.type === 871)
         {
            if(Platrom870.getIns().is870)
            {
               return false;
            }
         }
         return true;
      }
      
      public function getReward(param1:Object) : void
      {
         sendMessage("scene.activityHandler.getActivityReward",getRewardBack,param1);
      }
      
      private function getRewardBack(param1:Object) : void
      {
         ActivityManager.getIns().updateRewardNum(param1);
         facade.sendNotification("CMD_GIVE_ITEM",param1);
         facade.sendNotification("CMD_SHOW_ITEM",param1);
         facade.sendNotification("UPDATE_ITEM");
      }
      
      public function getRewardReset(param1:Object) : void
      {
         sendMessage("scene.activityHandler.getResetActivityReward",getRewardResetBack,param1);
      }
      
      private function getRewardResetBack(param1:Object) : void
      {
         EveryDaySetting.getIns().initData(param1);
         EveryWeekSetting.getIns().initData(param1);
         ActivityManager.getIns().updateActReward(param1);
         facade.sendNotification("CMD_GIVE_ITEM",param1);
         facade.sendNotification("CMD_SHOW_ITEM",param1);
         facade.sendNotification("UPDATE_ITEM");
      }
      
      public function openChild(param1:Object) : void
      {
         var _loc2_:Array = null;
         var _loc3_:String = null;
         var _loc4_:String = null;
         var _loc5_:ActivityVo = param1 as ActivityVo;
         if(_loc5_.webUrl != "-1")
         {
            Unify.openWebByUrl(_loc5_.webUrl);
         }
         else if(_loc5_.iconUrl != "-1")
         {
            _loc2_ = _loc5_.iconUrl.split(";");
            _loc3_ = _loc2_[0];
            _loc4_ = _loc2_.length == 2 ? _loc2_[1] : null;
            facade.sendNotification("CMD_CREATE_MODULE",_loc4_,_loc3_);
         }
      }
      
      public function getArgotReward(param1:Object) : void
      {
         sendMessage("scene.activityHandler.getArgotReward",getArgotRewardBack,param1);
      }
      
      private function getArgotRewardBack(param1:Object) : void
      {
         this.updateSaveData(param1);
      }
   }
}

