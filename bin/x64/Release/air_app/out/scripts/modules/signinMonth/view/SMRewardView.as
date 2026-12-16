package modules.signinMonth.view
{
   import com.ywxgame.models.manager.SigninMonthManager;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.text.TextField;
   import models.vo.module.SigninMonthTotalVo;
   import models.vo.players.ItemVo;
   import modules.basic.BasicView;
   import modules.utils.Unify;
   
   public class SMRewardView extends BasicView
   {
      
      private var activeExalt:MovieClip;
      
      private var lock:MovieClip;
      
      private var btnExalt:SimpleButton;
      
      private var btnGet:SimpleButton;
      
      private var vos:Array;
      
      private var txtTitle:TextField;
      
      private var vo:SigninMonthTotalVo;
      
      private var lingqu:MovieClip;
      
      public function SMRewardView()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("rewardPanel");
         super.render();
         activeExalt = mainPanel["activeExalt"];
         btnExalt = mainPanel["btnExalt"];
         btnGet = mainPanel["btnGet"];
         lock = mainPanel["lock"];
         lingqu = this.getMc("lingqu");
         vos = Unify.vos("SigninMonthTotal");
         Unify.arraySortByParam(vos,"id");
         propMessage = this.createPropBodyMessage(0,0,4,4);
         var _loc1_:Array = propMessage.array.slice(0,2);
         Unify.displayRank(_loc1_,2,23,0,293,264);
         _loc1_ = propMessage.array.slice(2,4);
         Unify.displayRank(_loc1_,2,23,0,509,264);
         this.addChild(lock);
         txtTitle = this.createTextField(347,151,258,34,"center",25,16775622,true,10510374);
      }
      
      public function update(param1:Object) : void
      {
         var _loc6_:int = 0;
         var _loc3_:Array = SigninMonthManager.getIns().helpVo.totalDayNum.split(";");
         var _loc2_:String = SigninMonthManager.getIns().getSigninId() + "_" + _loc3_[param1];
         vo = Unify.vo(_loc2_,"SigninMonthTotal");
         var _loc4_:Array = vo.subType.split(",");
         _loc4_ = _loc4_.concat(vo.subType_zhizun.split(","));
         var _loc5_:Array = vo.count.split(",");
         _loc5_ = _loc5_.concat(vo.count_zhizun.split(","));
         this.removePropBodyAll(propMessage);
         _loc6_ = 0;
         while(_loc6_ < 4)
         {
            propMessage.propBodys[_loc6_].addPropByItemVo(new ItemVo(_loc4_[_loc6_],_loc5_[_loc6_]));
            _loc6_++;
         }
         this.addPropBodyEvent(propMessage);
         txtTitle.text = "累计" + vo.totalNum + "天奖励";
         this.vo = vo;
         this.updateBtn();
      }
      
      public function updateBtn() : void
      {
         var _loc1_:Boolean = SigninMonthManager.getIns().isExalt;
         activeExalt.visible = _loc1_;
         lock.visible = btnExalt.visible = !_loc1_;
         var _loc2_:Boolean = SigninMonthManager.getIns().isGetReward(vo.id);
         btnGet.visible = !_loc2_;
         lingqu.visible = _loc2_;
         lingqu.x = _loc1_ ? 433 : 319;
         this.btnExalt.visible = false;
      }
      
      public function get param() : Object
      {
         return {"id":vo.id};
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

