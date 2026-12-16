package modules.yuanXiao
{
   import com.ywxgame.models.manager.BagModelManager;
   import com.ywxgame.models.manager.EveryDaySetting;
   import flash.text.TextField;
   import models.vo.module.ItemVoManager;
   import models.vo.module.YuanXiaoVo;
   import models.vo.players.ItemVo;
   import modules.BasicModule;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McButton;
   
   public class YuanXiaoModule extends BasicModule
   {
      
      private var select:int;
      
      private var vo:YuanXiaoVo;
      
      private var txtJifen:TextField;
      
      private var txtRemain:TextField;
      
      private var txtProp:TextField;
      
      private var txtTicket:TextField;
      
      private var txtAnswer:TextField;
      
      private var btnGet:McButton;
      
      public function YuanXiaoModule()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClip("mainPanel");
         this.addChildAt(mainPanel,0);
         super.render();
         btnGet = this.createMcButton("btnGet");
         vo = ItemVoManager.getIns().getConfigVoById(1,"YuanXiao") as YuanXiaoVo;
         createProp();
         createText();
         update();
      }
      
      private function createProp() : void
      {
         propMessage = this.createPropBodyMessage(433,383);
         var _loc1_:ItemVo = new ItemVo(vo.subType,vo.count);
         propMessage.propBodys[0].addPropByItemVo(_loc1_);
         this.addPropBodyEvent(propMessage);
      }
      
      private function createText() : void
      {
         createTitleText(256,521,430,"",335,"center",16,0);
         createTitleText(673,564,265,"",336,"center",16,16763267,true);
         txtJifen = createTextField(282,142,158,25,"left",18,0);
         txtRemain = createTextField(458,142,158,25,"left",18,0);
         txtProp = createTextField(307,478,120,25,"left",18,16777113);
         txtTicket = createTextField(478,478,158,25,"left",18,16777113);
         txtAnswer = this.createTextField(350,443,284,27,"left",16,16777215,true);
      }
      
      override protected function onMoonHandler(param1:MoonEvent) : void
      {
         this.newDispatchEvent("complete");
      }
      
      public function update() : void
      {
         var _loc3_:String = null;
         var _loc5_:int = vo.guessNum - EveryDaySetting.getIns().guessNum;
         var _loc1_:int = BagModelManager.getIns().getUseItemNumById(101022007);
         var _loc9_:Array = ["今日剩余免费次数：","消耗" + vo.yuanxiaoPropNum + "个灯笼猜谜1次","消耗" + vo.yuanxiaoPointTicket + "点券猜谜1次"];
         if(_loc5_ > 0)
         {
            select = 0;
            _loc3_ = _loc9_[select] + _loc5_;
         }
         else
         {
            if(_loc1_ > 0)
            {
               select = 1;
            }
            else
            {
               select = 2;
            }
            _loc3_ = _loc9_[select];
         }
         txtJifen.text = Unify.getMoneyName("yuanxiaoMoney") + Unify.yuanxiaoMoney;
         txtRemain.text = _loc3_;
         txtProp.text = "灯笼：" + _loc1_;
         txtTicket.text = "点券：" + Unify.ticket;
         var _loc8_:int = EveryDaySetting.getIns().guessRight;
         var _loc4_:int = vo.rightNumberDaily;
         var _loc6_:Boolean = EveryDaySetting.getIns().guessRewardTime > 0;
         var _loc2_:Boolean = _loc8_ >= _loc4_;
         var _loc7_:String = _loc2_ ? "" : "（已答对：" + _loc8_ + "）";
         txtAnswer.text = "每日答对 " + _loc4_ + " 题可领取" + _loc7_;
         btnGet.buttonmc.visible = _loc2_;
         if(_loc6_)
         {
            removeMcBtnEvent(btnGet);
            btnGet.buttonmc.gotoAndStop(4);
         }
      }
      
      public function get isUseTicket() : Boolean
      {
         return select == 2;
      }
      
      public function getSelect() : int
      {
         return select;
      }
      
      public function get yxVo() : YuanXiaoVo
      {
         return vo;
      }
      
      override public function dispose() : void
      {
         super.dispose();
         if(btnGet)
         {
            removeMcBtnEvent(btnGet);
            btnGet.dispose();
            btnGet = null;
         }
      }
   }
}

