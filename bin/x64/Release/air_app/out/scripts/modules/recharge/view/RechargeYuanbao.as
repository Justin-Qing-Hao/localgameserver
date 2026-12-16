package modules.recharge.view
{
   import com.ywxgame.models.manager.RechargeManager;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import models.GameData;
   import models.configs.CommonConfig;
   import models.managers.DateModelManager;
   import models.proxys.RequestProxy;
   import modules.recharge.iface.IRecharge;
   import modules.utils.IconLoad;
   import modules.utils.Unify;
   
   public class RechargeYuanbao extends RechargeBasic implements IRecharge
   {
      
      protected var getId:String;
      
      protected var txtMoney:TextField;
      
      protected var txtNum:TextField;
      
      protected var iconLoad:IconLoad;
      
      public function RechargeYuanbao()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClip("yuanbao");
         super.render();
         initView();
      }
      
      override protected function initView() : void
      {
         super.initView();
         rechargeVo = Unify.vo(CommonConfig.dayRecharge,"RechargeActivity");
         txtNum = this.createTextField(460,184,200,25,"center",20,16773845,true,9191168);
         txtMoney = this.createTextField(374,453,205,27,"center",20,16773845,true,9191168);
         this.createTitleText(405,520,245,Unify.getEndTime(rechargeVo),0,"center",18,16773845,true,9191168);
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
         var _loc7_:int = 0;
         var _loc5_:Object = null;
         var _loc4_:Array = RechargeManager.getIns().getDataByActivityId(CommonConfig.dayRecharge);
         var _loc2_:int = rechargeVo.receiveNum;
         var _loc6_:int = 0;
         var _loc8_:int = 0;
         _loc7_ = 0;
         while(_loc7_ < _loc4_.length)
         {
            _loc5_ = _loc4_[_loc7_];
            if(_loc5_.status == 1)
            {
               _loc6_++;
               getId = _loc5_.id;
            }
            else if(_loc5_.status == 2)
            {
               _loc8_++;
            }
            _loc7_++;
         }
         if(_loc6_ == 0)
         {
            this.buttonIsGray(btnGetReward,true);
         }
         else
         {
            this.buttonIsGray(btnGetReward,_loc8_ >= _loc2_);
         }
         var _loc1_:String = CommonConfig.dayRecharge + DateModelManager.getIns().getYearMonthDate(GameData.serverTime);
         var _loc3_:int = 0;
         _loc5_ = RechargeManager.getIns().getDataById(_loc1_);
         if(_loc5_)
         {
            _loc3_ = int(_loc5_.ticket);
         }
         txtMoney.text = Unify.tip(787,_loc3_);
         txtNum.text = Unify.tip(786,_loc8_);
         ylqIcon.visible = false;
      }
      
      override public function get data() : Object
      {
         return {"activeId":getId};
      }
      
      override public function dispose() : void
      {
         this.removeBtnEventByName("btnMallYB");
         super.dispose();
      }
   }
}

