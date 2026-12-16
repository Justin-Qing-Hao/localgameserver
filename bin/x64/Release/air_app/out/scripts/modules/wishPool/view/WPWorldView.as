package modules.wishPool.view
{
   import flash.geom.Rectangle;
   import flash.text.TextField;
   import models.managers.DateModelManager;
   import models.vo.module.ItemVoManager;
   import modules.basic.BasicHelp;
   import modules.basic.BasicView;
   import modules.utils.TextRoll;
   import modules.utils.Unify;
   import modules.wishPool.model.WishPoolProxy;
   import org.moon.TipsManager;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McTabBar;
   
   public class WPWorldView extends BasicView
   {
      
      protected var items:Array = [];
      
      protected var tabbar:McTabBar;
      
      protected var rewardList:WPRewardList;
      
      protected var rewardMyself:WPRewardMyself;
      
      protected var roll:TextRoll;
      
      protected var txtTitle:TextField;
      
      protected var txtMoney:TextField;
      
      public function WPWorldView()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("worldPanel");
         super.render();
         txtTitle = this.createTitleText(232,65,477,"",0,"center",16,16777215,true);
         txtMoney = this.createTextField(107,17,100,25,"left",18,16777164);
         this.createTitleText(304,523,308,"",545,"center",16,16777215,true);
         var _loc1_:TextField = this.createTitleText(591,563,54,"查看全部》",0,"left",16,16764006);
         this.createItem();
         rewardList = new WPRewardList(this.moduleName);
         rewardMyself = new WPRewardMyself(this.moduleName);
         tabbar = this.getMcTabBar(["btn1","btn2"]);
         tabbar.tabbarIndex = 0;
         help = new BasicHelp(mainPanel);
         help.setHelpTipId(538);
         help.rectEvent("reward",_loc1_,542);
         help.tip.addClickEvent("reward",openReward);
         help.rectEvent("spirit",txtMoney,0,"灵魂");
         if(WishPoolProxy.currCamp.length == 0)
         {
            this.mainPanel["btn2"].visible = false;
         }
         this.createRoll();
      }
      
      private function createRoll() : void
      {
         if(WishPoolProxy.hasPrevRewardList)
         {
            roll = new TextRoll();
            this.addChild(roll);
            roll.setText(18,16750848);
            roll.setRect(new Rectangle(198,555,383,25));
            roll.setArray(WishPoolProxy.bestRewardList);
            roll.showTime = WishPoolProxy.commonVo.rollTime;
            roll.start();
         }
      }
      
      protected function createItem() : void
      {
         var _loc2_:int = 0;
         var _loc1_:WPItem = null;
         _loc2_ = 0;
         while(_loc2_ < 4)
         {
            _loc1_ = new WPItem(this.moduleName);
            _loc1_.newAddEventListener("event-click",onClick);
            this.addChild(_loc1_);
            this.items.push(_loc1_);
            _loc2_++;
         }
         Unify.displayRank(items,4,0,0,75,95);
      }
      
      protected function onClick(param1:MoonEvent) : void
      {
         this.newDispatchEvent(param1.type,param1.data);
      }
      
      override protected function onTabbarChange(param1:MoonEvent) : void
      {
         this.update();
      }
      
      public function update() : void
      {
         var _loc3_:int = 0;
         var _loc2_:WPItem = null;
         var _loc1_:Array = tabbar.tabbarIndex == 0 ? WishPoolProxy.currWorld : WishPoolProxy.currCamp;
         _loc3_ = 0;
         while(_loc3_ < items.length)
         {
            _loc2_ = items[_loc3_];
            _loc2_.setData(_loc1_[_loc3_]);
            _loc3_++;
         }
         this.updateText();
      }
      
      protected function updateText() : void
      {
         this.txtMoney.text = "" + Unify.spirit;
         var _loc4_:int = DateModelManager.getIns().week;
         var _loc3_:String = DateModelManager.getIns().getWeekName(_loc4_);
         var _loc1_:String = DateModelManager.getIns().getWeekName(_loc4_ + 1);
         var _loc2_:int = WishPoolProxy.wishCount;
         this.txtTitle.text = ItemVoManager.getIns().getTipReplaces(540,[_loc2_]);
      }
      
      protected function openReward() : void
      {
         TipsManager.getIns().removeTips();
         this.openRewardList();
      }
      
      protected function openRewardList() : void
      {
         if(WishPoolProxy.hasPrevRewardList)
         {
            this.addChild(rewardList);
         }
         else
         {
            this.alert(543);
         }
      }
      
      public function openMyReward() : void
      {
         if(WishPoolProxy.myRewardLog.length > 0)
         {
            this.addChild(rewardMyself);
         }
         else
         {
            this.alert(548);
         }
      }
      
      public function updateMyReward() : void
      {
         rewardMyself.update();
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

