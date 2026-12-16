package modules.nationalDay
{
   import flash.text.TextField;
   import models.GameData;
   import models.managers.DateModelManager;
   import models.vo.module.ItemVoManager;
   import models.vo.module.NationalDayVo;
   import models.vo.module.RewardVo;
   import models.vo.players.ItemVo;
   import modules.BasicModule;
   import modules.utils.Unify;
   import org.moon.TextManager;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McButton;
   import org.moon.sun.McTabBar;
   
   public class NationalDayModule extends BasicModule
   {
      
      protected var tabbar:McTabBar;
      
      protected var btnGet:McButton;
      
      protected var items:Array = [];
      
      protected var configVos:Array;
      
      protected var txtCount:TextField;
      
      protected var txtTips:TextField;
      
      protected var data:Object;
      
      protected var nationalDayVo:NationalDayVo;
      
      protected var rewardVo:RewardVo;
      
      public function NationalDayModule()
      {
         super();
      }
      
      override protected function render() : void
      {
         var _loc4_:int = 0;
         var _loc2_:String = null;
         var _loc3_:ItemVo = null;
         mainPanel = addMovieClip("mainPanel");
         this.addChildAt(mainPanel,0);
         super.render();
         nationalDayVo = ItemVoManager.getIns().getConfigVoById(1,"NationalDay") as NationalDayVo;
         configVos = ItemVoManager.getIns().getConfigVosByKey("NationalDayReward");
         this.createItem();
         this.createText();
         Unify.arraySortByParam(configVos,"id");
         var _loc1_:Array = [];
         _loc4_ = 0;
         while(_loc4_ < 7)
         {
            _loc2_ = "btn" + (int(_loc4_ + 1));
            mainPanel[_loc2_].addChild(this.createTitleText(11,7,66,configVos[_loc4_].btnTitle,0,"center",16,16777113));
            _loc1_.push(_loc2_);
            _loc4_++;
         }
         tabbar = this.getMcTabBar(_loc1_);
         this.setTabbarIndex();
         btnGet = this.createMcButton("btnGet");
         propMessage = this.createPropBodyMessage(237,426,4,4,5,5);
         rewardVo = ItemVoManager.getIns().getConfigVoById(nationalDayVo.rewardId,"Reward") as RewardVo;
         _loc4_ = 0;
         while(_loc4_ < rewardVo.itemIds.length)
         {
            _loc3_ = new ItemVo(rewardVo.itemIds[_loc4_],rewardVo.itemNums[_loc4_]);
            propMessage.propBodys[_loc4_].addPropByItemVo(_loc3_);
            _loc4_++;
         }
         addPropBodyEvent(propMessage);
      }
      
      private function setTabbarIndex() : void
      {
         tabbar.tabbarIndex = 0;
         var _loc1_:String = DateModelManager.getIns().getYearMonthDate(GameData.serverTime);
         var _loc2_:Object = ItemVoManager.getIns().getConfigVoById(_loc1_,"NationalDayReward");
         if(_loc2_)
         {
            tabbar.tabbarIndex = _loc2_.tabbarIndex;
         }
      }
      
      private function createText() : void
      {
         var _loc1_:Number = 16750848;
         this.createTitleText(167,562,213,"",494,"left",18,_loc1_);
         this.txtCount = TextManager.createTextMultiline(494,426,265,70,16,_loc1_);
         this.txtTips = TextManager.createTextMultiline(167,502,617,48,16,_loc1_);
         this.addChild(txtCount);
         this.addChild(txtTips);
         txtTips.text = ItemVoManager.getIns().getTipsContentById(493);
      }
      
      protected function createItem() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Item = null;
         _loc2_ = 0;
         while(_loc2_ < 3)
         {
            _loc1_ = new Item(mainPanel["item" + _loc2_]);
            _loc1_.newAddEventListener("event-click",onClick);
            _loc1_.nationalDayVo = nationalDayVo;
            this.items.push(_loc1_);
            _loc2_++;
         }
      }
      
      public function setData(param1:Object) : void
      {
         var _loc6_:int = 0;
         var _loc4_:Item = null;
         this.data = param1;
         var _loc2_:String = param1.wish.total + "/" + nationalDayVo.wishAllNum;
         var _loc5_:* = 0;
         if(param1.data)
         {
            _loc5_ += param1.data["wishCnt"] || 0;
         }
         _loc5_ = _loc5_ + "/" + nationalDayVo.wishPersonalNum;
         this.txtCount.htmlText = ItemVoManager.getIns().getTipReplaces(495,[_loc2_,_loc5_]);
         _loc6_ = 0;
         while(_loc6_ < items.length)
         {
            _loc4_ = items[_loc6_];
            _loc4_.update(param1);
            _loc6_++;
         }
         var _loc3_:Object = param1.data.reward || {};
         if(_loc3_[nationalDayVo.rewardId])
         {
            btnGet.removeEvent();
            btnGet.isButtonModel = false;
            btnGet.buttonmc.gotoAndStop(4);
         }
      }
      
      protected function onClick(param1:MoonEvent) : void
      {
         this.newDispatchEvent(param1.type,param1.data);
      }
      
      override protected function onTabbarChange(param1:MoonEvent) : void
      {
         var _loc3_:int = 0;
         var _loc2_:Item = null;
         _loc3_ = 0;
         while(_loc3_ < items.length)
         {
            _loc2_ = items[_loc3_];
            _loc2_.setData(configVos[tabbar.tabbarIndex]);
            _loc3_++;
         }
      }
      
      override protected function onMoonHandler(param1:MoonEvent) : void
      {
         if(this.getHasEmptyBag(rewardVo.itemIds))
         {
            this.newDispatchEvent("event-click",{"type":3});
         }
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

import flash.display.MovieClip;
import flash.text.TextField;
import models.GameData;
import models.managers.DateModelManager;
import models.vo.module.ItemVoManager;
import models.vo.module.NationalDayRewardVo;
import models.vo.module.NationalDayVo;
import models.vo.module.RewardVo;
import models.vo.players.ItemVo;
import modules.basic.BasicView;
import org.moon.event.MoonEvent;
import org.moon.sun.McMoreButton;

class Item extends BasicView
{
   
   protected var btn:McMoreButton;
   
   private var txtName:TextField;
   
   private var txtMoney:TextField;
   
   private var vo:NationalDayRewardVo;
   
   private var rewardVo:RewardVo;
   
   private var rewardId:int;
   
   private var index:int;
   
   private var data:Object;
   
   private var ticket:int = 0;
   
   public var nationalDayVo:NationalDayVo;
   
   public function Item(param1:MovieClip)
   {
      super();
      this.mainPanel = param1;
      btn = this.createMcMoreButton("btn");
      index = int(param1.name.substr(4));
      this.txtName = this.createTextField(23,0,78,25,"center",18,16763955);
      this.txtMoney = this.createTextField(5,176,116,23,"center",16,16777113,true);
      this.propMessage = this.createPropBodyMessage(0,32,2,2,7);
      this.mainPanel.addChild(txtName);
      this.mainPanel.addChild(txtMoney);
      this.mainPanel.addChild(propMessage);
   }
   
   public function setData(param1:NationalDayRewardVo) : void
   {
      var _loc3_:int = 0;
      var _loc2_:ItemVo = null;
      this.vo = param1;
      txtName.text = param1.title[index];
      rewardId = param1.rewardIds[index];
      rewardVo = ItemVoManager.getIns().getConfigVoById(rewardId,"Reward") as RewardVo;
      removePropBodyAll(propMessage);
      _loc3_ = 0;
      while(_loc3_ < rewardVo.itemIds.length)
      {
         _loc2_ = new ItemVo(rewardVo.itemIds[_loc3_],rewardVo.itemNums[_loc3_]);
         propMessage.propBodys[_loc3_].addPropByItemVo(_loc2_);
         _loc3_++;
      }
      addPropBodyEvent(propMessage);
      this.setBtn();
   }
   
   public function update(param1:Object) : void
   {
      this.data = param1;
      this.setBtn();
   }
   
   private function setBtn() : void
   {
      var _loc1_:String = null;
      var _loc2_:Object = null;
      btn.buttonIsEnabled(true);
      btn.currentPage = 0;
      this.txtMoney.text = "";
      if(data)
      {
         if(data.data["day"] == null)
         {
            data.data["day"] = {};
         }
         _loc1_ = DateModelManager.getIns().getYearMonthDate(GameData.serverTime);
         _loc2_ = data.data.day[vo.id];
         if(_loc2_)
         {
            if(_loc2_[rewardId])
            {
               btn.currentPage = 3;
               btn.buttonIsEnabled(false);
            }
            else
            {
               btn.currentPage = 2;
               ticket = vo.buyPointTicket;
               this.txtMoney.text = "消耗点券：" + ticket;
            }
         }
         else if(int(_loc1_) > vo.id)
         {
            btn.currentPage = 1;
            ticket = vo.signinPointTicket;
            this.txtMoney.text = "";
         }
         else if(int(_loc1_) < vo.id)
         {
            btn.buttonIsEnabled(false);
         }
      }
   }
   
   override protected function onMoonHandler(param1:MoonEvent) : void
   {
      this.newDispatchEvent("event-click",{
         "type":btn.currentPage,
         "vo":vo,
         "rewardId":rewardId,
         "ticket":ticket
      });
   }
}
