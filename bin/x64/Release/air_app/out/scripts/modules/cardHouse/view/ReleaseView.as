package modules.cardHouse.view
{
   import com.ywxgame.models.manager.CardHouseManager;
   import flash.display.MovieClip;
   import flash.text.TextField;
   import modules.basic.BasicViewNumPage;
   import modules.cardHouse.model.ReleaseItemVo;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   
   public class ReleaseView extends BasicViewNumPage
   {
      
      private var items:Array = [];
      
      private var itemVos:Array;
      
      private var logItems:Array = [];
      
      private var logCount:int = 10;
      
      private var noReleaseIcon:MovieClip;
      
      public function ReleaseView()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("releasePanel");
         super.render();
         this.createItem();
         var _loc1_:TextField = this.createTitleText(675,125,201,"本地发布，无联网挑战",0,"center",16,15848348);
         mainPanel.addChild(_loc1_);
         noReleaseIcon = mainPanel["noReleaseIcon"];
         mainPanel.setChildIndex(noReleaseIcon,mainPanel.numChildren - 1);
      }
      
      private function createItem() : void
      {
         var _loc3_:int = 0;
         var _loc2_:Item = null;
         var _loc1_:LogItem = null;
         onePageNum = 1;
         _loc3_ = 0;
         while(_loc3_ < onePageNum)
         {
            _loc2_ = new Item(this.moduleName);
            _loc2_.newAddEventListener("event-click",onClick);
            this.addChild(_loc2_);
            items.push(_loc2_);
            _loc3_++;
         }
         Unify.displayRank(items,4,5,0,55,115);
         _loc3_ = 0;
         while(_loc3_ < logCount)
         {
            _loc1_ = new LogItem(this.moduleName);
            this.addChild(_loc1_);
            logItems.push(_loc1_);
            _loc3_++;
         }
         Unify.displayRank(logItems,1,1,1,366,155);
         Unify.hide(logItems);
      }
      
      private function onClick(param1:MoonEvent) : void
      {
         this.newDispatchEvent("event-click",param1.data,param1.dataType);
      }
      
      public function setData() : void
      {
         var _loc1_:int = 0;
         itemVos = CardHouseManager.getIns().releases;
         _loc1_ = int(itemVos.length);
         this.createNumPageBar(_loc1_,830,556);
         noReleaseIcon.visible = _loc1_ == 0;
      }
      
      public function updateLog(param1:Object) : void
      {
         var _loc3_:int = 0;
         var _loc2_:LogItem = null;
         Unify.hide(logItems);
         var _loc4_:Array = param1 as Array;
         _loc3_ = 0;
         while(_loc3_ < _loc4_.length)
         {
            _loc2_ = logItems[_loc3_];
            _loc2_.setData(_loc4_[_loc3_]);
            _loc2_.visible = true;
            _loc3_++;
         }
      }
      
      public function updateReward() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Item = null;
         _loc2_ = 0;
         while(_loc2_ < items.length)
         {
            _loc1_ = items[_loc2_];
            if(_loc1_.visible == true)
            {
               _loc1_.updateReward();
            }
            _loc2_++;
         }
      }
      
      override protected function updateViewer(param1:int) : void
      {
         var _loc5_:int = 0;
         var _loc4_:int = 0;
         var _loc3_:ReleaseItemVo = null;
         var _loc2_:Item = null;
         Unify.hide(items);
         _loc5_ = 0;
         while(_loc5_ < onePageNum)
         {
            _loc4_ = _loc5_ + onePageNum * param1;
            _loc3_ = itemVos[_loc4_];
            if(_loc3_)
            {
               _loc2_ = items[_loc5_];
               _loc2_.setData(_loc3_);
               _loc2_.visible = true;
               this.newDispatchEvent("event-click",{"entityId":_loc3_.entityId},"log");
            }
            _loc5_++;
         }
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

import com.ywxgame.face.IData;
import flash.display.SimpleButton;
import flash.events.MouseEvent;
import flash.text.TextField;
import models.managers.DateModelManager;
import modules.basic.BasicView;
import modules.cardHouse.model.ReleaseItemVo;
import modules.cardHouse.view.BasicBattle;
import modules.utils.Unify;
import org.moon.TextManager;
import org.moon.TipsManager;

class Item extends BasicBattle implements IData
{
   
   protected var itemVo:ReleaseItemVo;
   
   protected var txtUname:TextField;
   
   protected var txtCurr:TextField;
   
   protected var txtTotal:TextField;
   
   protected var txtReward:TextField;
   
   protected var txtCode:TextField;
   
   protected var txtTime:TextField;
   
   protected var btnGet:SimpleButton;
   
   protected var btnCopy:SimpleButton;
   
   private var tipReward:String;
   
   public function Item(param1:String)
   {
      this.moduleName = param1;
      super();
   }
   
   override protected function initialization() : void
   {
      this.mainPanel = this.addMovieClip("releaseItem");
      this.createText();
      this.star = mainPanel["star"];
      this.iconContainer = mainPanel["iconContainer"];
      this.star.stop();
      this.initIconLoad();
      btnGet = getBtn("btnGet");
      btnCopy = getBtn("btnCopy");
      btnGet.addEventListener("click",onClick);
      btnCopy.addEventListener("click",onClick);
   }
   
   protected function onClick(param1:MouseEvent) : void
   {
      if(param1.currentTarget == btnGet)
      {
         this.newDispatchEvent("event-click",{"entityId":itemVo.entityId},"reward");
      }
      else if(param1.currentTarget == btnCopy)
      {
         Unify.copyString(txtCode.text);
      }
   }
   
   override protected function createText() : void
   {
      this.txtName = this.createTextField(103,7,96,23,"center",16,16763904);
      this.txtUname = this.createTextField(13,142,274,25,"center",18,16750899);
      this.txtNumber = this.createTextField(13,170,274,25,"center",18,16777215);
      this.txtReward = this.createTextField(20,314,186,25,"left",18,16763904);
      this.txtCode = this.createTextField(74,355,137,21,"left",14,16777215);
      this.txtTime = this.createTextField(11,391,276,23,"center",16,16777215);
      this.txtStart = this.createTextField(160,31,50,23,"left",16,16763904);
      this.txtCurr = TextManager.createTextMultiline(19,210,180,78,14,16777215);
      this.txtTotal = TextManager.createTextMultiline(180,210,120,78,14,16763955);
      this.addChild(txtCurr);
      this.addChild(txtTotal);
      txtReward.mouseEnabled = true;
      txtReward.addEventListener("mouseOver",onOver);
   }
   
   protected function onOver(param1:MouseEvent) : void
   {
      TipsManager.getIns().showSimple(tipReward,txtReward);
   }
   
   public function setData(param1:Object) : void
   {
      itemVo = param1 as ReleaseItemVo;
      this.star.visible = true;
      if(itemVo.defensiveLevel > 5)
      {
         this.star.gotoAndStop(1);
         this.txtStart.text = "x" + itemVo.defensiveLevel;
      }
      else
      {
         this.star.gotoAndStop(itemVo.defensiveLevel);
         this.txtStart.text = "";
      }
      this.txtName.text = itemVo.userdata.name;
      this.txtUname.text = "洞主：" + (itemVo.userdata.username || Unify.getUseName());
      loadIcon(itemVo.getMapResourceId(),"icon1");
      var _loc6_:int = itemVo.enterCount == 0 ? 0 : itemVo.successCount / itemVo.enterCount * 100;
      this.txtNumber.text = "守备强度:" + itemVo.defensive;
      var _loc5_:String = Unify.getDividePercent(itemVo.newFailCount / itemVo.newEnterCount * 100,1);
      var _loc3_:String = itemVo.newEnterCount == 0 ? "0%" : _loc5_;
      var _loc4_:Array = ["#ffffff","#ffffff","#ffffff"];
      var _loc2_:Array = ["挑战热度：当前 " + itemVo.newEnterCount,"击退人数：当前 " + itemVo.newFailCount,"击退比率：当前 " + _loc3_];
      this.txtCurr.htmlText = TipsManager.line(TipsManager.selectColors(_loc2_,_loc4_,true),12);
      _loc5_ = Unify.getDividePercent(itemVo.failCount / itemVo.enterCount * 100,1);
      _loc3_ = itemVo.enterCount == 0 ? "0%" : _loc5_;
      _loc4_ = ["#FFCC33","#FFCC33","#FFCC33"];
      _loc2_ = ["历史 " + itemVo.enterCount,"历史 " + itemVo.failCount,"历史 " + _loc3_];
      this.txtTotal.htmlText = TipsManager.line(TipsManager.selectColors(_loc2_,_loc4_,true),12);
      this.txtCode.text = itemVo.entityId;
      this.txtTime.text = "";
      if(itemVo.updateTime > 0)
      {
         this.txtTime.text = "发布时间：" + DateModelManager.getIns().getFullDateTimeHz(itemVo.updateTime);
      }
      setReward();
   }
   
   public function updateReward() : void
   {
      itemVo.setZero();
      setReward();
   }
   
   private function setReward() : void
   {
      this.txtReward.text = "本地发布记录";
      this.tipReward = "仅保存当前存档；不接入联网挑战与发布奖励。";
      this.btnGet.enabled = false;
      this.btnGet.mouseEnabled = false;
      this.star.visible = false;
      this.txtStart.text = "";
      this.txtCurr.text = "当前存档的本地关卡\n未接入全服挑战";
      this.txtTotal.text = "";
   }
   
   override public function dispose() : void
   {
      if(txtReward)
      {
         txtReward.removeEventListener("mouseOver",onOver);
      }
      super.dispose();
   }
}

class LogItem extends BasicView
{
   
   private var txt:TextField;
   
   public function LogItem(param1:String)
   {
      this.moduleName = param1;
      super();
   }
   
   override protected function initialization() : void
   {
      this.mainPanel = this.addMovieClip("logItem");
      this.txt = this.createTextField(37,8,470,23,"left",16,15848348);
   }
   
   public function setData(param1:Object) : void
   {
      var _loc3_:String = null;
      var _loc4_:Array = String(param1).split(" ");
      var _loc2_:String = DateModelManager.getIns().getFullDateTimeHz(_loc4_[0]);
      var _loc5_:String = _loc4_[1];
      var _loc6_:int = int(_loc4_[2]);
      _loc2_ = _loc2_.split("年")[1];
      _loc5_ = Unify.getSimpleString(_loc5_);
      if(_loc6_ == 1)
      {
         _loc3_ = _loc2_ + "  " + _loc5_ + "挑战你的关卡，轻松获胜。";
      }
      else
      {
         _loc3_ = _loc2_ + "  " + _loc5_ + "挑战你的关卡，一败涂地。";
      }
      this.txt.text = _loc3_;
   }
}
