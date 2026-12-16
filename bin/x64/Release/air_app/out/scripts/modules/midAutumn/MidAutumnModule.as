package modules.midAutumn
{
   import com.ywxgame.models.manager.BagModelManager;
   import com.ywxgame.models.manager.EveryDaySetting;
   import flash.text.TextField;
   import models.managers.DateModelManager;
   import models.vo.module.ActivityVo;
   import models.vo.module.ItemVoManager;
   import models.vo.players.ItemVo;
   import modules.BasicModule;
   import modules.midAutumn.utils.MidConfigConst;
   import modules.utils.DisplayObjectTips;
   import modules.utils.Unify;
   
   public class MidAutumnModule extends BasicModule
   {
      
      private var warnTxt:TextField;
      
      private var moneyTxt1:TextField;
      
      private var moneyTxt2:TextField;
      
      private var moneyTxt3:TextField;
      
      private var _data:Object = {"type":0};
      
      private var objTips:DisplayObjectTips;
      
      public function MidAutumnModule()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClip("mainPanel");
         this.addChildAt(mainPanel,0);
         super.render();
         initView();
      }
      
      private function initView() : void
      {
         warnTxt = createTextField(524,547,174,25,"center",18,0);
         mainPanel.addChild(warnTxt);
         var _loc1_:TextField = createTextField(702,561,236,25,"right",16,0);
         _loc1_.text = ItemVoManager.getIns().getTipsContentById(252);
         mainPanel.addChild(_loc1_);
         moneyTxt1 = createTextField(774,446,120,25,"left",18,16777113);
         moneyTxt2 = createTextField(774,484,120,25,"left",18,16777113);
         moneyTxt3 = createTextField(774,522,120,25,"left",18,16777113);
         mainPanel.addChild(moneyTxt1);
         mainPanel.addChild(moneyTxt2);
         mainPanel.addChild(moneyTxt3);
         update();
         objTips = new DisplayObjectTips();
         objTips.addEvent(mainPanel["btn_shop"],255);
         objTips.addEvent(mainPanel["btn_recharge"],254);
      }
      
      public function update() : void
      {
         var _loc4_:ItemVo = null;
         var _loc1_:* = null;
         var _loc3_:int = 0;
         var _loc2_:int = MidConfigConst.midAutumnDayNum - EveryDaySetting.getIns().boCakeCnt;
         if(_loc2_ > 0)
         {
            warnTxt.text = "今日还可免费" + _loc2_ + "次";
            _data.type = 0;
         }
         else
         {
            _loc4_ = BagModelManager.getIns().getUseItemVoById(MidConfigConst.midAutumnPropId);
            _loc3_ = MidConfigConst.midAutumnPropNum;
            if(_loc4_ && _loc4_.count >= _loc3_)
            {
               warnTxt.text = "可使用" + ItemVoManager.getIns().getPropName(_loc4_.id) + "x" + _loc3_ + "博饼一次";
               _data.type = 1;
            }
            else
            {
               warnTxt.text = "可花费" + MidConfigConst.midAutumnTicket + "点券博饼一次";
               _data.type = 2;
            }
         }
         var _loc5_:ActivityVo = ItemVoManager.getIns().getConfigVoById(MidConfigConst.activityId,"Activity") as ActivityVo;
         var _loc6_:Boolean = DateModelManager.getIns().isTimeWithin(_loc5_.shelfTime,_loc5_.underTime);
         if(!_loc6_)
         {
            warnTxt.text = "活动已结束，请及时兑换掉月饼";
            buttonIsGray(getBtn("btn_start"),true);
         }
         updateMoney();
      }
      
      public function updateMoney() : void
      {
         var _loc1_:int = BagModelManager.getIns().getUseItemNumById(101022002);
         moneyTxt1.text = "月饼：" + _loc1_;
         _loc1_ = BagModelManager.getIns().getUseItemNumById(MidConfigConst.midAutumnPropId);
         moneyTxt2.text = "骰子：" + _loc1_;
         _loc1_ = Unify.ticket;
         moneyTxt3.text = "点券：" + _loc1_;
      }
      
      public function playMusic() : void
      {
         this.mainPanel["music"].gotoAndPlay(2);
      }
      
      public function get data() : Object
      {
         return _data;
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

