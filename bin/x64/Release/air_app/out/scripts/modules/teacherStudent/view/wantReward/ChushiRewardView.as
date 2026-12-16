package modules.teacherStudent.view.wantReward
{
   import flash.text.TextField;
   import models.vo.module.RewardVo;
   import models.vo.module.TeacherRewardVo;
   import models.vo.players.ItemVo;
   import modules.basic.BasicView;
   import modules.teacherStudent.model.UserDataVo;
   import modules.utils.Unify;
   import org.moon.TextManager;
   
   public class ChushiRewardView extends BasicView
   {
      
      private var vo:UserDataVo;
      
      private var giftId:int = 20001;
      
      private var txtTips:TextField;
      
      private var tvo:TeacherRewardVo;
      
      public function ChushiRewardView()
      {
         super();
      }
      
      override protected function render() : void
      {
         var _loc2_:int = 0;
         mainPanel = addMovieClipAt("chushiRewardPanel");
         super.render();
         this.propMessage = this.createPropBodyMessage(341,326,3,3,32);
         tvo = Unify.vo(giftId,"TeacherReward") as TeacherRewardVo;
         var _loc1_:RewardVo = Unify.vo(tvo.rewardId,"Reward") as RewardVo;
         _loc2_ = 0;
         while(_loc2_ < _loc1_.itemIds.length)
         {
            this.propMessage.propBodys[_loc2_].addPropByItemVo(new ItemVo(_loc1_.itemIds[_loc2_],_loc1_.itemNums[_loc2_]));
            _loc2_++;
         }
         this.addPropBodyEvent(propMessage);
         txtTips = TextManager.createTextMultiline(256,162,418,180,18);
         this.addChild(txtTips);
         this.update();
      }
      
      public function setData(param1:Object) : void
      {
         this.vo = param1 as UserDataVo;
         this.update();
      }
      
      public function update() : void
      {
         var _loc1_:String = null;
         if(mainPanel && vo)
         {
            _loc1_ = Unify.tip(721,[tvo.level,tvo.powerMin,tvo.liking,vo.name]);
            txtTips.htmlText = _loc1_;
         }
      }
      
      public function get param() : Object
      {
         return {
            "targetId":vo.uid,
            "giftId":giftId
         };
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

