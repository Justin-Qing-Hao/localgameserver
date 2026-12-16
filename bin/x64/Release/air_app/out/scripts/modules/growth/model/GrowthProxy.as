package modules.growth.model
{
   import com.ywxgame.models.manager.EveryDaySetting;
   import com.ywxgame.models.manager.EveryWeekSetting;
   import flash.display.MovieClip;
   import flash.text.TextField;
   import models.vo.module.ItemVoManager;
   import models.vo.module.LivenessVo;
   import models.vo.module.StrongerVo;
   import modules.changeStrong.utils.CSExpManager;
   import modules.changeStrong.view.ACSBasicView;
   import modules.changeStrong.view.CSFactory;
   import modules.task.model.TaskProxy;
   import modules.utils.Unify;
   import org.moon.sun.McProgressBar;
   
   public class GrowthProxy extends TaskProxy
   {
      
      public static const NAME:String = "RefineProxy";
      
      private var livenessId:int;
      
      public function GrowthProxy(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
      }
      
      override public function commit(param1:Object) : void
      {
         super.commit(param1);
         livenessId = param1.qId;
      }
      
      override protected function commitBack(param1:Object) : void
      {
         var _loc2_:LivenessVo = ItemVoManager.getIns().getConfigVoById(livenessId,"Liveness") as LivenessVo;
         EveryDaySetting.getIns().activePoint = EveryDaySetting.getIns().activePoint + _loc2_.activePoint;
         EveryWeekSetting.getIns().activePoint = EveryWeekSetting.getIns().activePoint + _loc2_.activePoint;
         super.commitBack(param1);
      }
      
      public function getReward(param1:Object) : void
      {
         sendMessage("scene.livenessHandler.getReward",getRewardBack,{"rewardId":param1.id});
      }
      
      protected function getRewardBack(param1:Object) : void
      {
         if(isShowItem)
         {
            updateSaveData(param1);
         }
         else
         {
            facade.sendNotification("CMD_GIVE_ITEM",param1);
            facade.sendNotification("GET_REWARD_SHOW_ALL",param1);
         }
         EveryDaySetting.getIns().initData(param1);
         EveryWeekSetting.getIns().initData(param1);
         facade.sendNotification("UPDATE_ITEM");
      }
      
      public function submitStrong() : void
      {
         var vos:Array;
         var datas:Array;
         var param:Object;
         var num:int;
         var all:int;
         var i:int;
         var vo:StrongerVo;
         var name:String;
         var key:String;
         var view:ACSBasicView;
         var mc:MovieClip;
         var txt:TextField;
         var progress:McProgressBar;
         var callBack:*;
         if(!Unify.oneDayTrue("RefineProxy"))
         {
            return;
         }
         CSExpManager.everyData = {};
         vos = Unify.vos("Stronger");
         datas = [];
         param = {};
         num = 0;
         all = 0;
         i = 0;
         while(i < vos.length)
         {
            vo = vos[i];
            if(vo.type === "1")
            {
               all = all + 1;
            }
            i = i + 1;
         }
         i = 0;
         while(i < vos.length)
         {
            vo = vos[i];
            if(vo.type === "1")
            {
               callBack = function(param1:Object):void
               {
                  var _loc4_:int = 0;
                  var _loc3_:Object = null;
                  var _loc2_:Object = null;
                  datas.push(param1);
                  num = num + 1;
                  if(num == all)
                  {
                     _loc4_ = 0;
                     while(_loc4_ < datas.length)
                     {
                        _loc3_ = datas[_loc4_];
                        param[_loc3_.key] = _loc3_.value || 0;
                        _loc4_++;
                     }
                     _loc2_ = CSExpManager.everyData;
                     for(var _loc5_:String in _loc2_)
                     {
                        param[_loc5_] = _loc2_[_loc5_];
                     }
                     sendMessage("scene.characterHandler.trainProgress",null,{"data":param});
                  }
               };
               name = vo.name;
               key = vo.describe;
               view = CSFactory.getIns().create(name);
               mc = new MovieClip();
               txt = new TextField();
               progress = new McProgressBar();
               progress.progressmc = mc;
               CSExpManager.getIns().setTotal({
                  "progress":progress,
                  "txt":txt,
                  "scoreIcon":mc,
                  "thisObj":view,
                  "callBack":callBack,
                  "key":key
               });
            }
            i = i + 1;
         }
      }
   }
}

