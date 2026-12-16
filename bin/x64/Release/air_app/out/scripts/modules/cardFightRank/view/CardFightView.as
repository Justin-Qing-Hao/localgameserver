package modules.cardFightRank.view
{
   import com.ywxgame.models.manager.EveryDaySetting;
   import flash.text.TextField;
   import models.configs.CommonConfig;
   import modules.basic.BasicView;
   import modules.utils.Unify;
   import org.moon.InputText;
   import org.moon.event.MoonEvent;
   
   public class CardFightView extends BasicView
   {
      
      private var items:Array = [];
      
      private var remain:int;
      
      private var inputText:InputText;
      
      public function CardFightView()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("fightPanel");
         super.render();
         remain = CommonConfig.cardChallengeMaxNum - EveryDaySetting.getIns().landformChallengeCnt;
         var _loc1_:TextField = this.createTextField(159,159,223,25,"center",18,16777113);
         _loc1_.text = "今日剩余挑战次数：" + remain;
         createItem();
         inputText = new InputText(478,161,202,23,"none",16,16777215);
         inputText.setOrigin("请输入挑战码挑战指定关卡",8861238);
         this.addChild(inputText);
      }
      
      private function createItem() : void
      {
         var _loc3_:int = 0;
         var _loc1_:Item = null;
         var _loc2_:int = 3;
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            _loc1_ = new Item(this.moduleName);
            _loc1_.setMcButton(remain);
            _loc1_.newAddEventListener("event-click",onClick);
            this.addChild(_loc1_);
            items.push(_loc1_);
            _loc3_++;
         }
         Unify.displayRank(items,_loc2_,2,0,161,204);
      }
      
      public function setData(param1:Object) : void
      {
         var _loc4_:int = 0;
         var _loc2_:Item = null;
         var _loc5_:Array = param1 as Array;
         var _loc3_:int = int(_loc5_.length);
         Unify.hide(items);
         _loc4_ = 0;
         while(_loc4_ < _loc3_)
         {
            _loc2_ = items[_loc4_];
            if(_loc2_)
            {
               _loc2_.setData(_loc5_[_loc4_]);
               _loc2_.visible = true;
            }
            _loc4_++;
         }
      }
      
      protected function onClick(param1:MoonEvent) : void
      {
         var e:MoonEvent = param1;
         var sendMessage:* = function():void
         {
            newDispatchEvent(e.type,e.data);
         };
         addCover(2);
         if(remain > 0)
         {
            sendMessage();
         }
         else
         {
            againSure(0,"你确定花费" + CommonConfig.cardChallengeTicket + "点券再次挑战藏宝洞吗？").backFunction = sendMessage;
         }
      }
      
      public function get remainCount() : int
      {
         return remain;
      }
      
      public function get inputTextValue() : String
      {
         return inputText.value;
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

import models.vo.module.ItemVoManager;
import modules.cardHouse.view.BasicBattle;
import modules.utils.Unify;
import org.moon.TipsManager;
import org.moon.event.MoonEvent;
import org.moon.sun.McMoreButton;

class Item extends BasicBattle
{
   
   private var data:Object;
   
   private var btnFight:McMoreButton;
   
   public function Item(param1:String)
   {
      this.moduleName = param1;
      super();
   }
   
   override protected function initialization() : void
   {
      this.mainPanel = this.addMovieClip("fightItem");
      btnFight = createMcMoreButton("btnFight");
      this.star = mainPanel["star"];
      this.iconContainer = mainPanel["iconContainer"];
      this.createText();
      this.txtName = this.createTextField(54,6,96,23,"center",18,16763904);
      this.txtNumber.y = 132;
      this.initIconLoad();
   }
   
   public function setMcButton(param1:int) : void
   {
      btnFight.currentPage = param1 == 0 ? 1 : 0;
   }
   
   override protected function onMoonHandler(param1:MoonEvent) : void
   {
      this.newDispatchEvent("event-click",data);
   }
   
   public function setData(param1:Object) : void
   {
      this.data = param1;
      var _loc4_:Object = param1.userdata;
      var _loc6_:int = int(param1.enterCount || 0);
      this.txtName.text = _loc4_.name;
      var _loc3_:String = _loc4_.username || Unify.defaultName;
      var _loc5_:Array = ["#FF9933","#FFFFFF","#FFFFFF"];
      var _loc2_:Array = ["洞主:" + Unify.getSimpleString(_loc3_),"守备强度:" + _loc4_.defensive,"挑战热度:" + _loc6_];
      this.txtNumber.htmlText = TipsManager.align(TipsManager.selectColors(_loc2_,_loc5_,true),"center");
      if(_loc4_.defensiveLevel > 5)
      {
         this.star.gotoAndStop(1);
         this.txtStart.text = "x" + _loc4_.defensiveLevel;
      }
      else
      {
         this.star.gotoAndStop(_loc4_.defensiveLevel);
         this.txtStart.text = "";
      }
      loadIcon(getMapResourceId(),"icon1");
   }
   
   public function getMapResourceId() : int
   {
      var _loc1_:int = int(data.userdata.landformId);
      return ItemVoManager.getIns().getConfigVoById(_loc1_,"Landform").resourcesId;
   }
}
