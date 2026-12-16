package modules.rechargeThank3.view
{
   import com.ywxgame.models.manager.RechargeManager;
   import flash.text.TextField;
   import models.configs.CommonConfig;
   import models.vo.module.RewardVo;
   import models.vo.players.ItemVo;
   import modules.basic.BasicView;
   import modules.utils.Unify;
   import modules.utils.prop.PropBody;
   import org.moon.TipsManager;
   
   public class RTSuperView extends BasicView
   {
      
      protected var txtTicket1:TextField;
      
      protected var txtTicket2:TextField;
      
      protected var txtTip:TextField;
      
      public function RTSuperView()
      {
         super();
      }
      
      override protected function render() : void
      {
         var _loc4_:int = 0;
         var _loc2_:PropBody = null;
         mainPanel = addMovieClip("superPanel");
         super.render();
         propMessage = this.createPropBodyMessage(499,319,3,3,91);
         var _loc1_:Number = Number(CommonConfig.showTotalRecharge.split(";")[0]);
         _loc1_ = Number(Unify.vo(_loc1_,"RechargeActivity").rewardId);
         var _loc3_:RewardVo = Unify.vo(_loc1_,"Reward");
         _loc4_ = 0;
         while(_loc4_ < _loc3_.itemIds.length)
         {
            _loc2_ = propMessage.propBodys[_loc4_];
            _loc2_.addPropByItemVo(new ItemVo(_loc3_.itemIds[_loc4_],_loc3_.itemNums[_loc4_]));
            _loc4_++;
         }
         this.addPropBodyEvent(propMessage);
         txtTicket1 = this.createTextField(517,97,165,22,"left",16,16775105);
         txtTicket2 = this.createTextField(733,97,165,22,"left",16,16775105);
         txtTip = this.createtTitleTextMultiline(520,422,338,80,"",0,20);
      }
      
      public function update() : void
      {
         var _loc7_:int = 0;
         var _loc5_:Object = null;
         var _loc4_:Array = CommonConfig.showTotalRecharge.split(";");
         var _loc3_:int = 0;
         var _loc6_:int = 0;
         _loc7_ = 0;
         while(_loc7_ < _loc4_.length)
         {
            _loc5_ = RechargeManager.getIns().getDataById(_loc4_[_loc7_]);
            if(_loc5_)
            {
               if(_loc5_.status == 1)
               {
                  _loc3_++;
               }
               if(_loc5_.status == 2)
               {
                  _loc6_++;
               }
            }
            _loc7_++;
         }
         txtTip.htmlText = TipsManager.align(Unify.tip(1100,[_loc3_,_loc6_]));
         this.buttonIsGray(this.getBtn("btn"),_loc3_ == 0);
         var _loc2_:Number = Number(_loc5_ ? _loc5_.ticket : 0);
         var _loc1_:Number = _loc2_ - 40000;
         _loc1_ = _loc1_ > 0 ? _loc1_ : 0;
         txtTicket1.text = "当前充值点券：" + _loc2_;
         txtTicket2.text = "额外充值点券：" + _loc1_;
      }
   }
}

