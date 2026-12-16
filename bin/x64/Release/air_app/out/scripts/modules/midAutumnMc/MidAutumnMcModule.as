package modules.midAutumnMc
{
   import com.ywxgame.models.manager.BagModelManager;
   import com.ywxgame.models.manager.EveryDaySetting;
   import flash.text.TextField;
   import models.vo.module.ItemVoManager;
   import models.vo.players.ItemVo;
   import modules.BasicModule;
   import modules.basic.BasicHelp;
   import modules.midAutumn.utils.MidConfigConst;
   import modules.midAutumnMc.model.MidMcProxy;
   import modules.utils.Unify;
   
   public class MidAutumnMcModule extends BasicModule
   {
      
      private var txtTips:TextField;
      
      private var txtMoonCake:TextField;
      
      private var txtItem:TextField;
      
      private var txtTicket:TextField;
      
      private var _data:Object = {"type":0};
      
      public function MidAutumnMcModule()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("mainPanel");
         super.render();
         var _loc1_:TextField = this.createTextField(353,64,234,25,"center",18,16184541,true,6947890);
         _loc1_.text = ItemVoManager.getIns().getTipsContentById(971);
         txtTips = this.createTextField(385,504,288,25,"center",18,16763744,true);
         txtTicket = this.createTextField(770,249,91,25,"left",17,6185639);
         txtMoonCake = this.createTextField(770,277,91,25,"left",17,6185639);
         txtItem = this.createTextField(770,305,91,25,"left",17,6185639);
         update();
         help = new BasicHelp(mainPanel);
         help.setHelpTipId(972);
      }
      
      public function get data() : Object
      {
         return _data;
      }
      
      public function update() : void
      {
         var _loc4_:ItemVo = null;
         var _loc1_:* = null;
         var _loc3_:int = 0;
         var _loc2_:int = MidConfigConst.midAutumnDayNum - EveryDaySetting.getIns().boCakeCnt;
         if(_loc2_ > 0)
         {
            txtTips.text = "今日还可免费" + _loc2_ + "次";
            _data.type = 0;
         }
         else
         {
            _loc4_ = BagModelManager.getIns().getUseItemVoById(MidMcProxy.help.midAutumnPropId);
            _loc3_ = MidConfigConst.midAutumnPropNum;
            if(_loc4_ && _loc4_.count >= _loc3_)
            {
               txtTips.text = "可使用" + ItemVoManager.getIns().getPropName(_loc4_.id) + "x" + _loc3_ + "制作一次";
               _data.type = 1;
            }
            else
            {
               txtTips.text = "可花费" + MidConfigConst.midAutumnTicket + "点券制作一次";
               _data.type = 2;
            }
         }
         updateMoney();
      }
      
      public function updateMoney() : void
      {
         txtTicket.text = "点券：" + Unify.ticket;
         txtMoonCake.text = "月饼：" + BagModelManager.getIns().getUseItemNumById(MidMcProxy.help.propId);
         txtItem.text = ItemVoManager.getIns().getPropName(MidMcProxy.help.midAutumnPropId) + "：" + BagModelManager.getIns().getUseItemNumById(MidMcProxy.help.midAutumnPropId);
      }
      
      public function playMusic() : void
      {
         this.mainPanel["music"].gotoAndPlay(2);
      }
      
      public function get hasItem() : Boolean
      {
         return BagModelManager.getIns().getUseItemNumById(MidMcProxy.help.midAutumnPropId) >= MidMcProxy.help.midAutumnPropNum;
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

