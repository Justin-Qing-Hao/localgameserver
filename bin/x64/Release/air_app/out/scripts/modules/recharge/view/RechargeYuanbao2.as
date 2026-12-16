package modules.recharge.view
{
   import com.ywxgame.models.manager.RechargeManager;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import models.configs.CommonConfig;
   import models.proxys.RequestProxy;
   import models.vo.players.ItemVo;
   import modules.recharge.iface.IRecharge;
   import modules.utils.IconLoad;
   import modules.utils.Unify;
   
   public class RechargeYuanbao2 extends RechargeBasic implements IRecharge
   {
      
      protected var getId:String;
      
      protected var txtTicket:TextField;
      
      protected var txtYuanbao:TextField;
      
      protected var txtNum:TextField;
      
      protected var iconLoad:IconLoad;
      
      public function RechargeYuanbao2()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClip("rechargeYuanbao2");
         super.render();
         initView();
      }
      
      override protected function initView() : void
      {
         super.initView();
         txtNum = this.createTextField(408,294,145,25,"center",18,16773845,true,9191168);
         txtTicket = this.createTextField(142,503,205,27,"center",20,16773845,true,9191168);
         txtYuanbao = this.createTextField(434,503,205,27,"center",20,16773845,true,9191168);
         this.createTitleText(370,554,245,Unify.getEndTime(null,CommonConfig.rechargePointActivityId),0,"center",18,16773845,true,9191168);
         this.propMessage = this.createPropBodyMessage(452,321,1);
         this.propMessage.propBodys[0].addPropByItemVo(new ItemVo(101000007,0));
         this.addPropBodyEvent(propMessage);
         this.addBtnEventByName("btnMallYB");
         update();
      }
      
      override protected function onBtnClick(param1:MouseEvent) : void
      {
         var _loc2_:RequestProxy = new RequestProxy();
         _loc2_.openModule("mallYuanbao",null,true);
      }
      
      override public function update() : void
      {
         var _loc2_:Number = RechargeManager.getIns().getRechargeTicket(CommonConfig.rechargePointActivityId);
         var _loc3_:Object = RechargeManager.getIns().getActRechargePoint();
         txtTicket.text = "当前充值点券：" + _loc3_.point;
         txtYuanbao.text = "已经领取元宝：" + RechargeManager.getIns().yuanbao2;
         txtNum.text = "当前已聚元宝";
         var _loc1_:int = RechargeManager.getIns().canGetYuanbao2;
         this.propMessage.propBodys[0].prop.itemVo.count = _loc1_;
         this.propMessage.propBodys[0].addFenShu(String(_loc1_));
         this.buttonIsGray(this.getBtn("btn_getReward"),_loc1_ == 0);
         ylqIcon.visible = false;
      }
      
      override public function get data() : Object
      {
         return {"name":"rechargeYuanbao2"};
      }
      
      override public function dispose() : void
      {
         this.removeBtnEventByName("btnMallYB");
         super.dispose();
      }
   }
}

