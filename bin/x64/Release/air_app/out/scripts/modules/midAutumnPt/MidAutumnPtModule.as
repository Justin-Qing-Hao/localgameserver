package modules.midAutumnPt
{
   import com.ywxgame.models.manager.BagModelManager;
   import com.ywxgame.models.manager.EveryDaySetting;
   import flash.text.TextField;
   import models.vo.module.ActivityVo;
   import modules.BasicModule;
   import modules.midAutumnPt.model.MidAutPtProxy;
   import modules.utils.IconLoad;
   import modules.utils.Unify;
   
   public class MidAutumnPtModule extends BasicModule
   {
      
      private var txtRemain:TextField;
      
      private var txtCake:TextField;
      
      private var txtCard:TextField;
      
      private var txtTicket:TextField;
      
      public function MidAutumnPtModule()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("mainPanel");
         super.render();
         txtRemain = this.createTextField(399,354,192,25,"center",18);
         txtCake = this.createTextField(404,409,42,25,"left",18,16777215,true,10040064);
         txtCard = this.createTextField(497,409,42,25,"left",18,16777215,true,10040064);
         txtTicket = this.createTextField(589,409,42,25,"left",18,16777215,true,10040064);
         this.createTitleText(369,457,252,"",855);
         this.update();
         this.loadIcon();
      }
      
      public function update() : void
      {
         txtCake.text = "" + BagModelManager.getIns().getUseItemNumById(101022002);
         txtCard.text = "" + BagModelManager.getIns().getUseItemNumById(MidAutPtProxy.help.midAutumnPropId);
         txtTicket.text = "" + Unify.ticket;
         var _loc2_:int = MidAutPtProxy.help.midAutumnDayNum - EveryDaySetting.getIns().puzzleCnt;
         var _loc1_:int = BagModelManager.getIns().commonItems.getItemNumById(MidAutPtProxy.help.midAutumnPropId);
         var _loc3_:int = MidAutPtProxy.help.midAutumnTicket;
         var _loc5_:Array = [854,859,859];
         var _loc4_:Array = [_loc2_,1,1];
         var _loc6_:int = startType;
         txtRemain.text = Unify.tip(_loc5_[_loc6_],_loc4_[_loc6_]);
      }
      
      public function get startType() : int
      {
         var _loc2_:int = MidAutPtProxy.help.midAutumnDayNum - EveryDaySetting.getIns().puzzleCnt;
         var _loc1_:int = BagModelManager.getIns().commonItems.getItemNumById(MidAutPtProxy.help.midAutumnPropId);
         return _loc2_ > 0 ? 0 : (_loc1_ > 0 ? 1 : 2);
      }
      
      private function loadIcon() : void
      {
         var _loc1_:IconLoad = new IconLoad();
         var _loc2_:ActivityVo = Unify.vo(MidAutPtProxy.help.activityId,"Activity");
         _loc1_.load(_loc1_.getIconUrlByType("activity",_loc2_.icon));
         _loc1_.x = 306;
         _loc1_.y = 156;
         this.addChild(_loc1_);
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

