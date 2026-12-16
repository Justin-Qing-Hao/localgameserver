package modules.recharge.view
{
   import com.ywxgame.models.manager.RechargeManager;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import models.configs.CommonConfig;
   import models.vo.module.ItemVoManager;
   import models.vo.module.RechargeActivityVo;
   import modules.recharge.iface.IRecharge;
   
   public class RechargeIntegral extends RechargeBasic implements IRecharge
   {
      
      protected var btnShop:SimpleButton;
      
      protected var txtTicket:TextField;
      
      protected var txtIntegral:TextField;
      
      public function RechargeIntegral()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClip("integral");
         super.render();
         initView();
      }
      
      override protected function initView() : void
      {
         btnClose = mainPanel["btn_close"];
         btnRecharge = mainPanel["btn_recharge"];
         btnShop = mainPanel["btn_shop"];
         btnClose.addEventListener("click",onClick);
         btnRecharge.addEventListener("click",onClick);
         btnShop.addEventListener("click",onClick);
         this.createTitleText(513,266,218,"",359,"center",16,16702100,true);
         txtTicket = this.createTextField(559,396,90,25,"left",18,16768512,true);
         txtIntegral = this.createTextField(559,450,90,25,"left",18,16768512,true);
         txtTicket.text = txtIntegral.text = "0";
         update();
      }
      
      override protected function onClick(param1:MouseEvent) : void
      {
         super.onClick(param1);
         if(param1.currentTarget == btnShop)
         {
            this.goShopHandler(11);
         }
      }
      
      override public function update() : void
      {
         var _loc1_:int = int(CommonConfig.giveRechargeMoney);
         var _loc3_:RechargeActivityVo = ItemVoManager.getIns().getConfigVoById(_loc1_,"RechargeActivity") as RechargeActivityVo;
         var _loc2_:Object = RechargeManager.getIns().getDataById(_loc1_);
         if(_loc2_)
         {
            txtTicket.text = _loc2_.ticket;
            txtIntegral.text = String(_loc2_.ticket * _loc3_.onceRechargeNum);
         }
      }
      
      override public function dispose() : void
      {
         btnShop.removeEventListener("click",onClick);
         super.dispose();
      }
   }
}

