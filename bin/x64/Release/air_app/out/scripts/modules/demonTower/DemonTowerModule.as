package modules.demonTower
{
   import com.ywxgame.models.manager.DTManager;
   import com.ywxgame.models.manager.FightPowerManager;
   import flash.display.SimpleButton;
   import flash.display.Sprite;
   import flash.text.TextField;
   import models.configs.CommonConfig;
   import models.managers.VipModelManager;
   import models.vo.module.DemonTowerChallengeVo;
   import models.vo.players.ItemVo;
   import modules.BasicModule;
   import modules.basic.BasicHelp;
   import modules.utils.NumberCom;
   import modules.utils.Unify;
   import modules.utils.prop.PropBody;
   import org.moon.TextManager;
   import org.moon.TipsManager;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McNumberBar;
   import org.moon.sun.McTabBar;
   
   public class DemonTowerModule extends BasicModule
   {
      
      protected var levelCurr:NumberCom;
      
      protected var levelMax:NumberCom;
      
      protected var txtFightNeed:TextField;
      
      protected var txtFightCurr:TextField;
      
      protected var txtRemain:TextField;
      
      protected var mcNumberBar:McNumberBar;
      
      protected var currLayer:int;
      
      protected var itemIds:Array;
      
      protected var vo:DemonTowerChallengeVo;
      
      protected var tabbar:McTabBar;
      
      protected var txtRewardNum:TextField;
      
      public function DemonTowerModule()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("mainPanel");
         super.render();
         DTManager.getIns().addCnt = 0;
         help = new BasicHelp(mainPanel);
         help.setHelpTipId(649);
         this.createText();
         onePageNum = 3;
         this.propMessage = this.createPropBodyMessage(669,370,onePageNum,4,5);
         this.createMcNumberBar();
         levelCurr = getFightNumber(708,137,this,"number1");
         levelMax = getFightNumber(836,144,this,"number2");
         levelCurr.isCenter = true;
         levelMax.isCenter = true;
         tabbar = this.getMcTabBar(["btn_1","btn_2"]);
         tabbar.tabbarIndex = 0;
         tabbar.setVisible(false);
      }
      
      override protected function onTabbarChange(param1:MoonEvent) : void
      {
         updateTxt();
      }
      
      private function updateTxt() : void
      {
         var _loc2_:int = 0;
         var _loc1_:int = 0;
         this.buttonIsGray(this.getBtn("btnReward"),tabbar.tabbarIndex == 1);
         if(tabbar.tabbarIndex == 1)
         {
            txtRewardNum.text = "+0";
         }
         if(tabbar.tabbarIndex == 0)
         {
            updateRemain();
         }
         else
         {
            _loc2_ = CommonConfig.demonTowerChallengeTicket_VIP;
            _loc1_ = 862;
            txtRemain.text = Unify.tip(_loc1_,_loc2_);
            this.getBtn("btnAdd").visible = false;
            DTManager.getIns().addCnt = 0;
         }
      }
      
      protected function updateRemain() : void
      {
         var _loc2_:int = DTManager.getIns().count;
         var _loc1_:int = CommonConfig.demonTowerChallengeNumMax;
         txtRemain.text = "剩余挑战次数：" + _loc2_ + "/" + _loc1_;
         this.getBtn("btnAdd").visible = true;
      }
      
      public function setData() : void
      {
         var _loc3_:int = DTManager.getIns().currId;
         vo = Unify.vo(_loc3_,"DemonTowerChallenge") as DemonTowerChallengeVo;
         itemIds = vo.showItem;
         var _loc2_:int = Math.ceil(itemIds.length / onePageNum);
         mcNumberBar.setTotalPageUpdate(_loc2_,1);
         mcNumberBar.reset();
         txtFightNeed.text = String(vo.needPower);
         var _loc4_:int = FightPowerManager.getIns().currentFightPrower;
         var _loc5_:String = _loc4_ > vo.needPower ? "#009900" : "#ff0000";
         txtFightCurr.htmlText = TipsManager.selectColor(String(_loc4_),_loc5_);
         levelCurr.number = DTManager.getIns().currLayer;
         levelMax.number = DTManager.getIns().maxLayer;
         updateRemain();
         var _loc1_:SimpleButton = this.getBtn("btnRefight");
         _loc1_.visible = false;
         var _loc6_:SimpleButton = this.getBtn("btnFight");
         if(VipModelManager.getIns().vipVo.isDemonTowerChallenge == 1)
         {
            tabbar.setVisible(true);
         }
         this.updateTxtRewardNum();
      }
      
      private function createText() : void
      {
         this.createTitleText(249,69,450,"",651,"center",16,16777215);
         this.createTitleText(685,530,157,"",650,"center",14,2572399);
         txtFightNeed = this.createTextField(714,277,68,23,"left",16,2572399);
         txtFightCurr = this.createTextField(714,301,68,23,"left",16,16711680);
         txtRemain = this.createTextField(694,499,141,23,"center",15,2572399);
         txtRewardNum = this.createTextField(852,307,26,25,"left",18,16724736,true);
      }
      
      public function updateTxtRewardNum() : void
      {
         txtRewardNum.text = "+" + DTManager.getIns().addCnt;
         updateTxt();
      }
      
      public function getFightNumber(param1:Number, param2:Number, param3:Sprite, param4:String) : NumberCom
      {
         var _loc5_:NumberCom = new NumberCom();
         _loc5_.x = param1;
         _loc5_.y = param2;
         param3.addChild(_loc5_);
         _loc5_.setTextures(this.getClass(param4));
         _loc5_.intervel = 1;
         return _loc5_;
      }
      
      protected function createMcNumberBar() : void
      {
         var _loc1_:TextField = TextManager.createInputTextField(80,1,44,23,"none",16,6233605);
         mcNumberBar = new McNumberBar();
         mcNumberBar.addMcItem(createMcButton("btnPrev",mainPanel),"remove");
         mcNumberBar.addMcItem(createMcButton("btnNext",mainPanel),"add");
         mcNumberBar.addTextItem(_loc1_);
         mcNumberBar.newAddEventListener("change",onChange);
         mcNumberBar.setTotalPageUpdate(3,1);
         mcNumberBar.reset();
      }
      
      private function onChange(param1:MoonEvent) : void
      {
         var _loc2_:int = int(param1.data) - 1;
         updateItem(_loc2_);
      }
      
      public function get type() : int
      {
         return tabbar.tabbarIndex;
      }
      
      private function updateItem(param1:int) : void
      {
         var _loc4_:int = 0;
         var _loc2_:PropBody = null;
         var _loc3_:int = 0;
         if(itemIds != null)
         {
            this.removePropBodyAll(propMessage);
            _loc4_ = 0;
            while(_loc4_ < onePageNum)
            {
               _loc2_ = this.propMessage.propBodys[_loc4_];
               _loc3_ = param1 * onePageNum + _loc4_;
               if(_loc3_ < itemIds.length)
               {
                  _loc2_.addPropByItemVo(new ItemVo(itemIds[_loc3_],0));
               }
               _loc4_++;
            }
            this.addPropBodyEvent(propMessage);
         }
      }
      
      public function get hasFight() : Boolean
      {
         var _loc2_:int = vo.needPower;
         var _loc1_:int = FightPowerManager.getIns().currentFightPrower;
         return _loc1_ > _loc2_;
      }
      
      public function get hasCount() : Boolean
      {
         return DTManager.getIns().count > 0;
      }
      
      public function get againTips() : String
      {
         var _loc1_:int = tabbar.tabbarIndex == 0 ? 655 : 863;
         var _loc2_:int = tabbar.tabbarIndex == 0 ? CommonConfig.demonTowerChallengeTicket : CommonConfig.demonTowerChallengeTicket_VIP;
         return Unify.tip(_loc1_,_loc2_);
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

