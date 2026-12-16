package modules.hallowmas
{
   import com.ywxgame.models.manager.ActivityManager;
   import com.ywxgame.models.manager.BagModelManager;
   import com.ywxgame.models.manager.EveryDaySetting;
   import com.ywxgame.models.manager.ShopMallManager;
   import flash.text.TextField;
   import models.configs.CommonConfig;
   import models.proxys.RequestProxy;
   import models.vo.module.ActivityCommon;
   import models.vo.module.ActivityVo;
   import models.vo.module.ItemVoManager;
   import models.vo.module.ShopVo;
   import models.vo.players.ItemVo;
   import modules.BasicModule;
   import modules.utils.TipEvent;
   import modules.utils.Unify;
   import modules.utils.prop.PropBody;
   import org.moon.TextManager;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McMoreButton;
   
   public class HallowmasModule extends BasicModule
   {
      
      private var vo:ActivityVo;
      
      private var txtMoney:TextField;
      
      private var txtRemain1:TextField;
      
      private var txtProp1:TextField;
      
      private var txtRemain2:TextField;
      
      private var txtProp2:TextField;
      
      private var txtProp3:TextField;
      
      private var txtTitle:TextField;
      
      private var tipEvent:TipEvent;
      
      protected var mcBtn:McMoreButton;
      
      public function HallowmasModule()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClip("mainPanel");
         this.addChildAt(mainPanel,0);
         super.render();
         vo = Unify.vo(ActivityCommon.hallowmasId,"Activity") as ActivityVo;
         this.createProp();
         this.createText();
         tipEvent = new TipEvent(mainPanel);
         tipEvent.addDisplayEvent("btn_help",517);
         this.hide("btn_help");
         mcBtn = this.createMcMoreButton("btn_gx");
         if(ActivityManager.getIns().getDataOtherState(vo.id))
         {
            mcBtn.currentPage = 1;
         }
      }
      
      override protected function onMoonHandler(param1:MoonEvent) : void
      {
         mcBtn.currentPage = 1 - mcBtn.currentPage;
         var _loc2_:int = vo.id;
         var _loc4_:int = mcBtn.currentPage;
         var _loc3_:RequestProxy = new RequestProxy();
         _loc3_.sendMessage("scene.activityHandler.setActivityClose",null,{
            "id":_loc2_,
            "state":_loc4_
         });
         ActivityManager.getIns().updateDataOtherState(_loc2_,_loc4_);
      }
      
      private function createProp() : void
      {
         var _loc3_:int = 0;
         var _loc1_:PropBody = null;
         var _loc2_:Array = vo.itemIds;
         propMessage = this.createPropBodyMessage(351,384,3,3,121);
         _loc3_ = 1;
         while(_loc3_ < _loc2_.length)
         {
            _loc1_ = propMessage.propBodys[_loc3_ - 1];
            _loc1_.addPropByItemVo(new ItemVo(_loc2_[_loc3_],0));
            _loc1_.getPropBg().visible = false;
            _loc3_++;
         }
         this.addPropBodyEvent(propMessage);
      }
      
      private function createText() : void
      {
         this.createTitleText(474,49,188,"",514,"center",16,16754688,true);
         var _loc3_:TextField = TextManager.createTextMultiline(245,79,450,80,18,16777215,true);
         var _loc2_:TextField = TextManager.createTextMultiline(655,139,250,50,16,16777215,true);
         this.addChild(_loc3_);
         this.addChild(_loc2_);
         _loc3_.htmlText = ItemVoManager.getIns().getTipsContentById(512);
         _loc2_.htmlText = ItemVoManager.getIns().getTipsContentById(513);
         this.txtTitle = _loc3_;
         var _loc4_:Array = ItemVoManager.getIns().getTipsContentById(515).split(";");
         this.createTitleText(136,382,132,_loc4_[0],0,"center",18,16763955,true);
         var _loc1_:TextField = TextManager.createTextMultiline(155,390,180,190,16,16750848,true);
         this.addChild(_loc1_);
         _loc1_.htmlText = _loc4_[1];
         txtMoney = this.createTextField(245,154,278,25,"left",18,16776960,true);
         txtRemain1 = this.createTextField(318,456,129,23,"center",16,16763904,true);
         txtRemain2 = this.createTextField(499,456,129,23,"center",16,16763904,true);
         txtProp1 = this.createTextField(308,478,148,23,"center",16,16763904,true);
         txtProp2 = this.createTextField(488,477,148,23,"center",16,16763904,true);
         txtProp3 = this.createTextField(692,477,96,23,"center",16,16763904,true);
         this.createTitleText(311,560,285,"",1133,"left",16,16777215);
         this.update();
      }
      
      public function update() : void
      {
         var _loc6_:Array = vo.childIds;
         var _loc4_:ShopVo = Unify.vo(_loc6_[1],"Shop") as ShopVo;
         var _loc3_:ShopVo = Unify.vo(_loc6_[2],"Shop") as ShopVo;
         var _loc9_:ShopVo = Unify.vo(_loc6_[3],"Shop") as ShopVo;
         var _loc5_:int = int(_loc4_.consume_subType);
         var _loc8_:int = int(_loc3_.consume_subType);
         var _loc7_:int = int(_loc9_.consume_subType);
         var _loc17_:String = Unify.vo(_loc5_).name;
         var _loc12_:String = Unify.vo(_loc8_).name;
         var _loc13_:String = Unify.vo(_loc7_).name;
         var _loc1_:int = BagModelManager.getIns().getUseItemNumById(_loc5_);
         var _loc2_:int = BagModelManager.getIns().getUseItemNumById(_loc8_);
         var _loc14_:int = BagModelManager.getIns().getUseItemNumById(_loc7_);
         var _loc16_:int = _loc4_.purchaseMaxNum - ShopMallManager.getIns().getShopLimitNumById(_loc4_.id);
         var _loc15_:int = _loc3_.purchaseMaxNum - ShopMallManager.getIns().getShopLimitNumById(_loc3_.id);
         txtMoney.text = _loc17_ + "：" + _loc1_ + "     " + _loc13_ + "：" + _loc14_;
         txtRemain1.text = "剩余兑换次数：" + _loc16_;
         txtRemain2.text = "剩余兑换次数：" + _loc15_;
         txtProp1.text = "消耗" + _loc17_ + "：" + _loc4_.consume_count;
         txtProp2.text = "消耗" + _loc12_ + "：" + _loc3_.consume_count;
         txtProp3.text = "消耗" + _loc13_ + "：" + _loc9_.consume_count;
         var _loc11_:int = EveryDaySetting.getIns().dungeonActivityCnt;
         var _loc10_:String = _loc11_ + "/" + CommonConfig.dungeonActivityMax;
         this.txtTitle.htmlText = ItemVoManager.getIns().getTipReplace(512,_loc10_);
      }
      
      public function getParamByIndex(param1:int) : String
      {
         return vo.childIds[param1];
      }
      
      override public function dispose() : void
      {
         if(tipEvent)
         {
            tipEvent.dispose();
            tipEvent = null;
         }
         super.dispose();
      }
   }
}

