package modules.growthChallenge.view.child
{
   import com.ywxgame.models.manager.DailyTaskManager;
   import com.ywxgame.models.manager.TaskManager;
   import com.ywxgame.models.vo.TaskDataVo;
   import models.vo.module.DailyTaskVo;
   import models.vo.module.ItemVoManager;
   import modules.basic.BasicView;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   
   public class DTItemView extends BasicView
   {
      
      protected var items:Array = [];
      
      public function DTItemView()
      {
         super();
      }
      
      override protected function render() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Item = null;
         _loc2_ = 0;
         while(_loc2_ < 2)
         {
            _loc1_ = new Item(this.moduleName);
            _loc1_.newAddEventListener("event-click",onClick);
            this.addChild(_loc1_);
            items.push(_loc1_);
            _loc2_++;
         }
         Unify.displayRank(items,2,2,2,203,458);
         this.setData();
      }
      
      private function onClick(param1:MoonEvent) : void
      {
         this.newDispatchEvent(param1.type,param1.data);
      }
      
      public function setData() : void
      {
         var _loc3_:Item = null;
         var _loc6_:int = 0;
         var _loc2_:DailyTaskVo = null;
         var _loc1_:TaskDataVo = null;
         var _loc4_:Array = ItemVoManager.getIns().getConfigVosByKey("DailyTask");
         Unify.arraySortByParam(_loc4_,"id");
         var _loc5_:int = 0;
         _loc6_ = 0;
         while(_loc6_ < _loc4_.length)
         {
            _loc2_ = _loc4_[_loc6_];
            if(_loc2_.id == 970001)
            {
               _loc3_ = items[_loc5_++];
               _loc3_.setConfig(_loc2_);
            }
            else
            {
               _loc1_ = TaskManager.getIns().getDailyData(_loc2_.id);
               if(_loc1_ && _loc1_.id == DailyTaskManager.getIns().helpVo.type1)
               {
                  _loc3_ = items[_loc5_++];
                  _loc3_.setConfig(_loc2_);
                  _loc3_.setTask(_loc1_);
               }
            }
            _loc6_++;
         }
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

import com.ywxgame.models.manager.DailyTaskManager;
import com.ywxgame.models.vo.TaskDataVo;
import flash.events.Event;
import flash.text.TextField;
import models.vo.module.DailyTaskVo;
import models.vo.module.ItemVoManager;
import models.vo.module.RewardVo;
import modules.basic.BasicView;
import modules.utils.IconLoad;
import modules.utils.time.TimeAbstract;
import modules.utils.time.TimeFactory;
import org.moon.event.MoonEvent;
import org.moon.sun.McMoreButton;

class Item extends BasicView
{
   
   private var mcBtn:McMoreButton;
   
   private var configVo:DailyTaskVo;
   
   private var taskVo:TaskDataVo;
   
   private var txtTitle:TextField;
   
   private var txtContent:TextField;
   
   private var txtProgress:TextField;
   
   private var count:int;
   
   private var timer:TimeAbstract;
   
   public function Item(param1:String)
   {
      this.moduleName = param1;
      super();
   }
   
   override protected function initialization() : void
   {
      mainPanel = addMovieClipAt("itemPanel");
      mcBtn = this.createMcMoreButton("btn",null,null,true);
      txtTitle = this.createTextField(87,10,202,32,"left",18);
      txtContent = this.createTextField(87,49,202,32,"left",18);
      txtProgress = this.createTextField(280,12,65,25,"center",18);
   }
   
   public function setConfig(param1:DailyTaskVo) : void
   {
      var _loc3_:RewardVo = null;
      this.configVo = param1;
      this.loadIcon();
      var _loc2_:String = "进度+num     玉珠+num";
      if(configVo.id == 970001)
      {
         txtTitle.text = configVo.describe.replace("num",DailyTaskManager.getIns().day);
         txtContent.text = ItemVoManager.getIns().getContentAndReplaces(_loc2_,DailyTaskManager.getIns().siginRewards);
         txtProgress.text = "1/1";
         if(DailyTaskManager.getIns().canSigin)
         {
            this.mcBtn.currentPage = 1;
         }
         else
         {
            this.setGetReward();
         }
      }
      else
      {
         txtTitle.text = configVo.describe;
         _loc3_ = ItemVoManager.getIns().getConfigVoById(configVo.rewardId,"Reward") as RewardVo;
         txtContent.text = ItemVoManager.getIns().getContentAndReplaces(_loc2_,_loc3_.count.split(","));
      }
   }
   
   public function setTask(param1:TaskDataVo) : void
   {
      this.taskVo = param1;
      switch(int(taskVo.status) - 1)
      {
         case 0:
            this.mcBtn.currentPage = 0;
            break;
         case 1:
            this.mcBtn.currentPage = 1;
            break;
         case 2:
            this.setGetReward();
      }
      count = this.taskVo.progress[configVo.targetId.split(";")[0]] || 0;
      var _loc2_:String = configVo.targetNum.split(";")[0];
      txtProgress.text = count + "/" + _loc2_;
      if(configVo.id == 970002)
      {
         count /= 60;
         txtProgress.text = count + "/" + int(Number(_loc2_) / 60);
      }
      this.setGetButton();
   }
   
   private function setGetButton() : void
   {
      if(taskVo.status == 1)
      {
         if(configVo.id == 970002)
         {
            this.mcBtn.currentPage = 1;
            timer = TimeFactory.getIns().getContentTime("onlineTime") as TimeAbstract;
            timer.addEventListener("change",onTime);
            this.onTime(null);
         }
         if(configVo.id == 970004)
         {
            this.mcBtn.currentPage = 1;
         }
      }
   }
   
   private function onTime(param1:Event) : void
   {
      var _loc3_:int = timer.timeData.value / 60;
      var _loc2_:int = int(configVo.targetNum) / 60;
      _loc3_ += count;
      txtProgress.text = _loc3_ + "/" + _loc2_;
      if(_loc3_ >= _loc2_)
      {
         count = _loc2_;
         txtProgress.text = count + "/" + _loc2_;
         taskVo.progress[0] = count;
         taskVo.status = 2;
         timer.removeEventListener("change",onTime);
      }
   }
   
   private function setGetReward() : void
   {
      this.mcBtn.removeEvent();
      this.mcBtn.isButtonModel = false;
      this.mcBtn.buttonmc.gotoAndStop(this.mcBtn.buttonmc.totalFrames);
   }
   
   private function loadIcon() : void
   {
      var _loc1_:IconLoad = new IconLoad();
      _loc1_.load(_loc1_.getIconUrlByType("dailyTask",configVo.iconId));
      _loc1_.x = 6;
      _loc1_.y = 10;
      this.addChild(_loc1_);
   }
   
   override protected function onMoonHandler(param1:MoonEvent) : void
   {
      if(configVo.id == 970002)
      {
         if(this.mcBtn.currentPage == 1)
         {
            if(taskVo.status == 1)
            {
               alert(507,"时间未到");
               return;
            }
         }
      }
      else if(configVo.id == 970004)
      {
         if(taskVo.status == 1)
         {
            alert(508,"通关主线");
            return;
         }
      }
      this.newDispatchEvent("event-click",{
         "page":this.mcBtn.currentPage,
         "vo":configVo
      });
   }
   
   override public function dispose() : void
   {
      if(mcBtn)
      {
         mcBtn.dispose();
         mcBtn = null;
      }
      if(timer)
      {
         timer.removeEventListener("change",onTime);
         timer = null;
      }
      super.dispose();
   }
}
