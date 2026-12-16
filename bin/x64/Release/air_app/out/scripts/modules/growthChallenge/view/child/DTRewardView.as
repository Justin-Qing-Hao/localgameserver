package modules.growthChallenge.view.child
{
   import com.ywxgame.models.manager.DailyTaskManager;
   import flash.text.TextField;
   import models.vo.module.DailyTaskRewardVo;
   import models.vo.module.ItemVoManager;
   import models.vo.module.RewardVo;
   import models.vo.players.ItemVo;
   import modules.basic.BasicView;
   import org.moon.TipsManager;
   
   public class DTRewardView extends BasicView
   {
      
      private var txtTip:TextField;
      
      private var vo:DailyTaskRewardVo;
      
      public function DTRewardView()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         this.createTitleText(347,169,244,"可选择其中一项奖励进行领取");
         this.createTitleText(418,386,102,"领取条件",0,"center",24,0);
         this.txtTip = this.createTextField(355,427,229,25,"center",18);
         this.propMessage = this.createPropBodyMessage(355,235,2,2,108);
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("rewardPanel2");
         super.render();
      }
      
      public function setData(param1:Object) : void
      {
         var _loc10_:int = 0;
         var _loc9_:RewardVo = null;
         var _loc6_:ItemVo = null;
         vo = param1 as DailyTaskRewardVo;
         var _loc8_:Array = vo.rewardId.split(";");
         var _loc3_:Array = [];
         var _loc7_:Array = [];
         _loc10_ = 0;
         while(_loc10_ < _loc8_.length)
         {
            _loc9_ = ItemVoManager.getIns().getConfigVoById(_loc8_[_loc10_],"Reward") as RewardVo;
            if(_loc9_.itemIds.length > 0)
            {
               _loc3_ = _loc3_.concat(_loc9_.itemIds);
               _loc7_ = _loc7_.concat(_loc9_.itemNums);
            }
            else
            {
               _loc3_ = _loc3_.concat(101000008);
               _loc7_ = _loc7_.concat(_loc9_.count);
            }
            _loc10_++;
         }
         this.removePropBodyAll(propMessage);
         _loc10_ = 0;
         while(_loc10_ < _loc3_.length)
         {
            _loc6_ = new ItemVo(_loc3_[_loc10_],_loc7_[_loc10_]);
            this.propMessage.propBodys[_loc10_].addPropByItemVo(_loc6_);
            _loc10_++;
         }
         this.addPropBodyEvent(propMessage);
         var _loc2_:int = DailyTaskManager.getIns().exp;
         var _loc4_:String = _loc2_ >= vo.id ? "已完成" : "未完成";
         var _loc5_:String = _loc2_ >= vo.id ? "#009900" : "#FF0000";
         this.txtTip.htmlText = "进度达到" + vo.id + "（" + TipsManager.selectColor(_loc4_,_loc5_) + "）";
      }
      
      public function get id() : int
      {
         return vo.id;
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

