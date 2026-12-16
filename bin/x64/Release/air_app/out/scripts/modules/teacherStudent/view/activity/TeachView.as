package modules.teacherStudent.view.activity
{
   import com.ywxgame.models.manager.TSManager;
   import flash.text.TextField;
   import models.vo.module.RewardVo;
   import models.vo.players.ItemVo;
   import modules.basic.BasicView;
   import modules.utils.Unify;
   import org.moon.TextManager;
   import org.moon.TipsManager;
   
   public class TeachView extends BasicView
   {
      
      private var txtTips:TextField;
      
      public function TeachView()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("teachPanel");
         super.render();
         txtTips = TextManager.createTextMultiline(194,355,540,130,18);
         this.addChild(txtTips);
         this.update();
         this.updateProp();
      }
      
      private function updateProp() : void
      {
         var _loc2_:int = 0;
         propMessage = this.createPropBodyMessage(442,440,1,1,1);
         var _loc1_:RewardVo = Unify.vo(TSManager.getIns().helpVo.giveLessonReward,"Reward");
         _loc2_ = 0;
         while(_loc2_ < _loc1_.itemIds.length)
         {
            propMessage.propBodys[_loc2_].addPropByItemVo(new ItemVo(_loc1_.itemIds[_loc2_],_loc1_.itemNums[_loc2_]));
            _loc2_++;
         }
         this.addPropBodyEvent(propMessage);
      }
      
      public function update() : void
      {
         var _loc2_:int = 0;
         var _loc1_:String = null;
         if(txtTips)
         {
            _loc2_ = TSManager.getIns().myStudentLiking;
            _loc1_ = Unify.tip(720,[_loc2_]);
            txtTips.htmlText = TipsManager.align(_loc1_);
            this.updateStatus();
         }
      }
      
      private function updateStatus() : void
      {
         var _loc1_:int = TSManager.getIns().helpVo.remainTeachingNum;
         if(_loc1_ > 0)
         {
            this.show("btnSure");
            this.hide("iconYsk");
         }
         else
         {
            this.hide("btnSure");
            this.show("iconYsk");
         }
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

