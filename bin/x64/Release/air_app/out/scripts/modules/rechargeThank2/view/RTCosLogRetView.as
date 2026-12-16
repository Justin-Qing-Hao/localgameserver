package modules.rechargeThank2.view
{
   import com.ywxgame.models.manager.RechargeManager;
   import flash.text.TextField;
   import models.GameData;
   import models.configs.CommonConfig;
   import models.managers.DateModelManager;
   import models.vo.players.ItemVo;
   import modules.basic.BasicView;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McButton;
   
   public class RTCosLogRetView extends BasicView
   {
      
      private var txtTicket:TextField;
      
      private var txtBaoquan:TextField;
      
      private var txtTicket2:TextField;
      
      private var txtBaoquan2:TextField;
      
      private var vos:Array;
      
      private var btnGet:McButton;
      
      private var txtNum:TextField;
      
      public function RTCosLogRetView()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("costLoginRewardPanel");
         super.render();
         txtTicket = this.createTextField(388,310,167,28,"center",20);
         txtBaoquan = this.createTextField(388,366,167,28,"center",20);
         txtTicket2 = this.createTextField(659,310,167,28,"center",20);
         txtBaoquan2 = this.createTextField(659,366,167,28,"center",20);
         vos = Unify.vos("RechargeLandingRewardUser");
         propMessage = this.createPropBodyMessage(173,326,1);
         btnGet = this.createMcButton("btn_get");
         txtNum = this.createTextField(154,490,101,23,"center",16);
         this.update();
      }
      
      public function update() : void
      {
         var _loc5_:int = 0;
         var _loc4_:Object = null;
         var _loc3_:Object = null;
         var _loc2_:Array = CommonConfig.totalRecharge.split(";");
         _loc2_.shift();
         var _loc1_:int = 0;
         _loc5_ = 0;
         while(_loc5_ < _loc2_.length)
         {
            _loc4_ = Unify.vo(_loc2_[_loc5_],"RechargeActivity");
            _loc3_ = RechargeManager.getIns().getDataById(_loc4_.id);
            if(_loc3_)
            {
               _loc1_ = int(_loc3_.ticket);
            }
            _loc5_++;
         }
         txtTicket.text = "已充值点券：" + _loc1_;
         txtBaoquan.text = "已获得宝券：" + RechargeManager.getIns().rechargeTicket;
         txtTicket2.text = "已消费点券：" + RechargeManager.getIns().consumeTicket;
         txtBaoquan2.text = "已获得宝券：" + RechargeManager.getIns().exchangeTicket;
         this.update2();
      }
      
      override protected function onMoonHandler(param1:MoonEvent) : void
      {
         this.newDispatchEvent("event-click");
      }
      
      public function update2() : void
      {
         var _loc11_:int = 0;
         var _loc9_:int = 0;
         var _loc10_:Object = null;
         var _loc6_:Number = Number(RechargeManager.getIns().landingReward.lastGetTime || 0);
         var _loc4_:Number = GameData.serverTime;
         var _loc8_:String = DateModelManager.getIns().getFullDateTime(_loc6_);
         var _loc2_:String = DateModelManager.getIns().getFullDateTime(_loc4_);
         var _loc5_:int = int(RechargeManager.getIns().landingReward.day || 0);
         if(_loc8_ == _loc2_ || _loc5_ == vos.length)
         {
            btnGet.gotoStop(4,true);
            _loc5_--;
         }
         var _loc3_:int = vos.length - 1;
         var _loc1_:Boolean = _loc5_ >= _loc3_;
         var _loc7_:int = 1;
         this.removePropBodyAll(propMessage);
         _loc11_ = 0;
         while(_loc11_ < _loc7_)
         {
            _loc9_ = _loc11_ + _loc5_;
            _loc9_ = _loc1_ ? _loc3_ : _loc9_;
            _loc10_ = vos[_loc9_];
            propMessage.propBodys[_loc11_].addPropByItemVo(new ItemVo(101000026,_loc10_.count));
            _loc11_++;
         }
         this.addPropBodyEvent(propMessage);
         _loc5_ = int(RechargeManager.getIns().landingReward.day || 0);
         txtNum.text = "已领取次数：" + _loc5_;
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

