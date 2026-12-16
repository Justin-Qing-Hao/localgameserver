package modules.minYearTogether.view
{
   import com.ywxgame.models.manager.EveryDayActivity;
   import com.ywxgame.models.vo.TaskDataVo;
   import flash.text.TextField;
   import models.configs.CommonConfig;
   import models.vo.module.RewardVo;
   import models.vo.module.TaskVo;
   import models.vo.module.YearMinLandingRewardVo;
   import models.vo.players.ItemVo;
   import modules.basic.BasicViewNumPageArrowNoText;
   import modules.minYearTogether.model.MYTProxy;
   import modules.utils.Unify;
   import modules.utils.prop.PropMessage;
   import org.moon.TextManager;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McMoreButton;
   
   public class MYTGiftView extends BasicViewNumPageArrowNoText
   {
      
      private var txtDay:TextField;
      
      private var txtNum:TextField;
      
      private var txtNum2:TextField;
      
      private var propMessage2:PropMessage;
      
      private var mcBtn:McMoreButton;
      
      private var mcBtn2:McMoreButton;
      
      private var leftDatas:Array;
      
      private var leftCg:YearMinLandingRewardVo;
      
      public function MYTGiftView()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("giftPanel");
         super.render();
         this.createText();
         propMessage = this.createPropBodyMessage(354,224,4,2,12,8);
         propMessage2 = this.createPropBodyMessage(580,224,4,2,12,8);
         mcBtn = this.createMcMoreButton("btnGet");
         mcBtn2 = this.createMcMoreButton("btnGet2");
         this.initLeft();
         this.initRight();
      }
      
      private function createText() : void
      {
         this.createtTitleTextMultiline(296,438,477,50,TextManager.align(Unify.tip(1210)),0,16,8989725,true,16776180);
         this.createTitleText(545,197,200,"今日累计消耗满1000点券",0,"center",16);
         this.txtDay = this.createTextField(388,196,63,23,"center");
         this.txtNum = this.createTextField(318,356,200,23,"center",15);
         this.txtNum2 = this.createTextField(546,356,200,23,"center",15);
      }
      
      private function initLeft() : void
      {
         var _loc1_:int = 0;
         var _loc3_:int = 0;
         leftDatas = Unify.vos("YearMinLandingReward");
         this.onePageNum = 1;
         this.total = leftDatas.length;
         this.createMcNumberBar();
         this.updateLeft();
         var _loc2_:Object = EveryDayActivity.getIns().yearGet;
         if(_loc2_ && _loc2_.day)
         {
            _loc1_ = this.total;
            _loc3_ = int(_loc2_.day >= _loc1_ ? _loc1_ : _loc2_.day);
            this.setCurrPage(_loc3_);
         }
      }
      
      private function initRight() : void
      {
         var _loc4_:int = 0;
         var _loc5_:TaskVo = Unify.vo(CommonConfig.yearMinTaskId,"TaskType");
         var _loc1_:RewardVo = Unify.vo(_loc5_.rewardId,"Reward");
         var _loc2_:Array = _loc1_.itemIds;
         var _loc3_:Array = _loc1_.itemNums;
         _loc4_ = 0;
         while(_loc4_ < _loc2_.length)
         {
            propMessage2.propBodys[_loc4_].addPropByItemVo(new ItemVo(_loc2_[_loc4_],_loc3_[_loc4_]));
            _loc4_++;
         }
         this.addPropBodyEvent(propMessage2);
         this.updateRight();
      }
      
      public function updateLeft() : void
      {
         var _loc4_:int = 0;
         var _loc2_:int = 0;
         var _loc1_:Boolean = false;
         var _loc3_:Boolean = false;
         var _loc5_:Object = EveryDayActivity.getIns().yearGet;
         Unify.log(_loc5_);
         if(_loc5_ && _loc5_.day)
         {
            _loc4_ = int(_loc5_.day);
            _loc2_ = recordPage + 1;
            _loc1_ = !!_loc5_.free[_loc2_];
            _loc3_ = !!_loc5_.pay[_loc2_];
            mcBtn.gotoBtn(0);
            if(_loc4_ >= _loc2_)
            {
               txtNum.text = "可领取";
               mcBtn.buttonIsEnabled(true);
               if(_loc1_ && !_loc3_)
               {
                  mcBtn.gotoBtn(1);
                  txtNum.text = "花费" + leftCg.ticket + "点券再次领取";
               }
               if(_loc3_)
               {
                  txtNum.text = "奖励已领取";
                  mcBtn.gotoGetRewardIcon();
               }
            }
            else
            {
               txtNum.text = "不可领取";
               mcBtn.buttonIsEnabled(false);
            }
         }
         else
         {
            mcBtn.buttonIsEnabled(recordPage == 0);
         }
      }
      
      public function updateRight() : void
      {
         var _loc1_:TaskVo = Unify.vo(CommonConfig.yearMinTaskId,"TaskType");
         var _loc2_:TaskDataVo = MYTProxy.taskDataVo;
         if(_loc2_)
         {
            if(_loc2_.id == _loc1_.id)
            {
               txtNum2.text = "已消费：" + (_loc2_.progress[_loc1_.targetId] || 0) + "/" + _loc1_.targetNum;
               if(_loc2_.isCanGetReward)
               {
                  mcBtn2.buttonIsEnabled(true);
               }
               else if(_loc2_.isCanGetComplete)
               {
                  mcBtn2.gotoGetRewardIcon();
               }
               else
               {
                  mcBtn2.buttonIsEnabled(false);
               }
            }
         }
         else
         {
            txtNum2.text = "未接到任务";
         }
      }
      
      override protected function updateViewer(param1:int) : void
      {
         var _loc4_:int = 0;
         this.txtDay.text = "第" + (param1 + 1) + "天";
         leftCg = this.leftDatas[param1];
         var _loc2_:Array = leftCg.subType.split(",");
         var _loc3_:Array = leftCg.count.split(",");
         this.removePropBodyAll(propMessage);
         _loc4_ = 0;
         while(_loc4_ < _loc2_.length)
         {
            propMessage.propBodys[_loc4_].addPropByItemVo(new ItemVo(_loc2_[_loc4_],_loc3_[_loc4_]));
            _loc4_++;
         }
         this.addPropBodyEvent(propMessage);
         this.updateLeft();
      }
      
      override protected function onMoonHandler(param1:MoonEvent) : void
      {
         var _loc4_:int = 0;
         var _loc2_:Boolean = false;
         super.onMoonHandler(param1);
         var _loc3_:McMoreButton = param1.currentTarget as McMoreButton;
         if(_loc3_ == mcBtn)
         {
            _loc4_ = recordPage + 1;
            _loc2_ = mcBtn.currentPage == 1;
            this.newDispatchEvent("getSignReward",{
               "day":_loc4_,
               "isPay":_loc2_
            });
         }
         else if(_loc3_ == mcBtn2)
         {
            this.newDispatchEvent("getTaskReward");
         }
      }
      
      public function get leftTip() : String
      {
         return "确定花费" + leftCg.ticket + "点券再次领取吗？";
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

