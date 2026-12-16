package modules.recharge.view
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import models.vo.module.ItemVoManager;
   import models.vo.module.RechargeActivityVo;
   import models.vo.module.RewardVo;
   import modules.basic.BasicView;
   import modules.recharge.iface.IRecharge;
   
   public class RechargeBasic extends BasicView implements IRecharge
   {
      
      protected var onePageNum:int;
      
      protected var datas:Array;
      
      protected var _data:Object;
      
      protected var btnClose:SimpleButton;
      
      protected var btnGetReward:SimpleButton;
      
      protected var btnRecharge:SimpleButton;
      
      protected var light:MovieClip;
      
      protected var rechargeVo:RechargeActivityVo;
      
      protected var rewardVo:RewardVo;
      
      protected var rechargeId:int;
      
      protected var txtTips:TextField;
      
      protected var txtTime:TextField;
      
      protected var ylqIcon:MovieClip;
      
      public var closeHandler:Function;
      
      public var getRewardHandler:Function;
      
      public var goRechargeHandler:Function;
      
      public var goShopHandler:Function;
      
      public function RechargeBasic()
      {
         this.moduleName = "recharge";
         super();
      }
      
      protected function setConfigVo() : void
      {
         rechargeVo = ItemVoManager.getIns().getConfigVoById(rechargeId,"RechargeActivity") as RechargeActivityVo;
         rewardVo = ItemVoManager.getIns().getConfigVoById(rechargeVo.rewardId,"Reward") as RewardVo;
      }
      
      protected function initView() : void
      {
         btnClose = mainPanel["btn_close"];
         btnGetReward = mainPanel["btn_getReward"];
         btnRecharge = mainPanel["btn_recharge"];
         ylqIcon = mainPanel["ylqIcon"];
         btnClose.addEventListener("click",onClick);
         btnGetReward.addEventListener("click",onClick);
         btnRecharge.addEventListener("click",onClick);
      }
      
      protected function onClick(param1:MouseEvent) : void
      {
         if(param1.currentTarget == btnClose)
         {
            callClose();
         }
         else if(param1.currentTarget == btnGetReward)
         {
            if(rechargeVo)
            {
               _data = {"activeId":rechargeVo.id};
            }
            callGetReward();
         }
         else if(param1.currentTarget == btnRecharge)
         {
            callGoRecharge();
         }
      }
      
      public function callClose() : void
      {
         if(Boolean(closeHandler))
         {
            closeHandler();
         }
      }
      
      public function callGetReward() : void
      {
         if(Boolean(getRewardHandler))
         {
            getRewardHandler(data);
         }
      }
      
      public function callGoRecharge() : void
      {
         if(Boolean(goRechargeHandler))
         {
            goRechargeHandler();
         }
      }
      
      public function update() : void
      {
      }
      
      public function updateData(param1:Object) : void
      {
      }
      
      public function get data() : Object
      {
         return _data;
      }
      
      override public function dispose() : void
      {
         if(btnGetReward)
         {
            btnGetReward.removeEventListener("click",onClick);
         }
         if(btnClose)
         {
            btnClose.removeEventListener("click",onClick);
         }
         if(btnGetReward)
         {
            btnRecharge.removeEventListener("click",onClick);
         }
         if(propMessage)
         {
            removePropBodyAll(propMessage);
            propMessage = null;
         }
         super.dispose();
      }
   }
}

