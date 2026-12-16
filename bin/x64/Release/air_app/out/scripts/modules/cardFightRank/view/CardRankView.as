package modules.cardFightRank.view
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import models.vo.module.ItemVoManager;
   import modules.basic.BasicViewNumPageNextPrev;
   import modules.utils.Unify;
   import org.moon.TipsManager;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McTabBar;
   
   public class CardRankView extends BasicViewNumPageNextPrev
   {
      
      private var mcTabBar:McTabBar;
      
      private var title:MovieClip;
      
      private var types:Array = ["rank_defensive","rank_failCount","rank_enterCount"];
      
      protected var items:Array = [];
      
      protected var datas:Object = {};
      
      protected var page:int;
      
      protected var type:*;
      
      protected var btnHelp:SimpleButton;
      
      protected var myItem:MyItem;
      
      protected var txtBottom:TextField;
      
      public function CardRankView()
      {
         super();
      }
      
      override protected function render() : void
      {
         var _loc2_:int = 0;
         var _loc1_:MovieClip = null;
         mainPanel = addMovieClipAt("rankPanel");
         super.render();
         title = mainPanel["title"];
         txtBottom = this.createTextField(387,515,317,23,"center",16,0);
         this.createItem();
         myItem = new MyItem(mainPanel["myItem"]);
         btnHelp = getBtn("btnHelp");
         btnHelp.addEventListener("mouseOver",onOver);
         mcTabBar = getMcTabBar(["btn1","btn2","btn3"]);
         mcTabBar.tabbarIndex = 0;
         _loc2_ = 0;
         while(_loc2_ < mcTabBar.buttonmcs.length)
         {
            _loc1_ = mcTabBar.buttonmcs[_loc2_].icon;
            _loc1_.gotoAndStop(int(_loc2_ + 1));
            _loc2_++;
         }
      }
      
      protected function onOver(param1:MouseEvent) : void
      {
         TipsManager.getIns().showSimple(ItemVoManager.getIns().getTipsContentById(309 + mcTabBar.tabbarIndex),btnHelp);
      }
      
      protected function createItem() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Item = null;
         listNum = 8;
         _loc2_ = 0;
         while(_loc2_ < listNum)
         {
            _loc1_ = new Item(mainPanel,moduleName);
            _loc1_.newAddEventListener("event-click",onClick);
            items.push(_loc1_);
            _loc2_++;
         }
         Unify.displayRank(items,1,0,2,282,150);
         Unify.hide(items);
      }
      
      protected function onClick(param1:MoonEvent) : void
      {
         this.newDispatchEvent(param1.type,param1.data);
      }
      
      override protected function onTabbarChange(param1:MoonEvent) : void
      {
         title.gotoAndStop(mcTabBar.tabbarIndex + 1);
         type = types[mcTabBar.tabbarIndex];
         page = 0;
         current = page;
         removeMcPageBar();
         var _loc2_:Array = datas[type] == null ? null : datas[type][page];
         if(_loc2_)
         {
            showList();
         }
         else
         {
            requestData();
         }
         myItem.setType(type);
         txtBottom.text = ItemVoManager.getIns().getTipsContentById(313 + mcTabBar.tabbarIndex);
      }
      
      protected function requestData() : void
      {
         var _loc1_:int = mcPageBar != null ? mcPageBar.currentPage : current;
         this.newDispatchEvent("change",{
            "type":type,
            "page":_loc1_
         });
      }
      
      public function setMyData(param1:Object) : void
      {
         myItem.setData(param1);
      }
      
      public function setData(param1:Object) : void
      {
         if(!datas.hasOwnProperty(type))
         {
            datas[type] = {};
         }
         type = param1.type;
         page = param1.page;
         datas[type]["total"] = param1.maxCount;
         datas[type][page] = param1.rows;
         showList();
      }
      
      protected function showList() : void
      {
         total = datas[type]["total"];
         total = Math.ceil(total / listNum);
         if(mcPageBar == null)
         {
            if(total > 1)
            {
               mcPageBar = createPageBar(540,474);
            }
         }
         updateNextPage();
      }
      
      override protected function updateNextPage() : void
      {
         if(mcPageBar)
         {
            current = mcPageBar.currentPage;
            super.updateNextPage();
         }
         updateViewer(current);
      }
      
      override protected function updateViewer(param1:int) : void
      {
         var _loc6_:int = 0;
         var _loc5_:int = 0;
         var _loc4_:Object = null;
         var _loc3_:Item = null;
         Unify.hide(items);
         var _loc7_:Array = datas[type][param1];
         var _loc2_:int = param1 - 1;
         if(_loc7_)
         {
            _loc6_ = 0;
            while(_loc6_ < _loc7_.length)
            {
               _loc5_ = _loc6_ + _loc2_ * listNum;
               _loc4_ = JSON.parse(String(_loc7_[_loc6_]));
               _loc4_["rank"] = _loc5_;
               _loc3_ = items[_loc6_];
               _loc3_.visible = true;
               _loc3_.setType(type);
               _loc3_.setData(_loc4_);
               _loc6_++;
            }
         }
         else
         {
            requestData();
         }
      }
      
      override public function dispose() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Item = null;
         if(btnHelp)
         {
            btnHelp.removeEventListener("mouseOver",onOver);
            btnHelp = null;
            _loc2_ = 0;
            while(_loc2_ < listNum)
            {
               _loc1_ = items[_loc2_];
               _loc1_.newRemoveEventListener("event-click",onClick);
               _loc1_.removeFromParent(true);
               _loc1_ = null;
               _loc2_++;
            }
            items = null;
            datas = null;
         }
         super.dispose();
      }
   }
}

import flash.display.DisplayObjectContainer;
import flash.display.MovieClip;
import flash.display.SimpleButton;
import flash.display.Sprite;
import flash.events.MouseEvent;
import flash.text.TextField;
import modules.basic.BasicListItem;
import modules.basic.BasicView;
import modules.utils.CreateComponent;
import modules.utils.RoleLoad;
import modules.utils.Unify;
import org.moon.TipsManager;

class Item extends BasicListItem
{
   
   private var rankIcon:MovieClip;
   
   private var rankText:TextField;
   
   private var head:MovieClip;
   
   protected var colors:Array = ["#FF0000","#FF6600","#CC6633","#5F1E05"];
   
   private var btnFight:SimpleButton;
   
   private var data:Object;
   
   private var type:String;
   
   public function Item(param1:Sprite, param2:String)
   {
      super(param1,0,0,param2);
   }
   
   override protected function initialization() : void
   {
      mainPanel = addMovieClip("rankItem");
      rankIcon = mainPanel["rankIcon"];
      head = mainPanel["head"];
      rankIcon.gotoAndStop(1);
      txtName = createTextField(115,8,138,25,"left",18);
      txtFight = createTextField(265,8,117,25,"center",18);
      rankText = createTextField(9,8,50,25,"center",18);
      btnFight = mainPanel["btnFight"];
      btnFight.addEventListener("click",onClick);
   }
   
   private function onClick(param1:MouseEvent) : void
   {
      this.newDispatchEvent("event-click",{"id":data.entityId});
   }
   
   public function setType(param1:String) : void
   {
      this.type = param1;
   }
   
   override public function setData(param1:Object) : void
   {
      var _loc3_:String = null;
      var _loc5_:String = null;
      this.data = param1;
      var _loc2_:int = int(param1.rank);
      rankIcon.visible = false;
      rankText.visible = false;
      if(_loc2_ < 3)
      {
         _loc3_ = colors[_loc2_];
         rankIcon.gotoAndStop(_loc2_ + 1);
         rankIcon.visible = true;
      }
      else
      {
         _loc3_ = colors[3];
         rankText.text = String(_loc2_ + 1);
         rankText.visible = true;
      }
      var _loc4_:String = param1.name || Unify.defaultName;
      txtName.htmlText = TipsManager.selectColor(Unify.getSimpleString(_loc4_),_loc3_);
      head.head.removeChildren();
      getRoleHead(head.head,param1.charId || 2001);
      head.head.scaleX = head.head.scaleY = 0.53;
      if(type == "rank_failCount")
      {
         _loc5_ = Unify.getDividePercent(param1.score);
         txtFight.htmlText = TipsManager.selectColor(_loc5_,_loc3_);
      }
      else
      {
         txtFight.htmlText = TipsManager.selectColor(param1.score,_loc3_);
      }
   }
   
   override public function dispose() : void
   {
      if(btnFight)
      {
         btnFight.removeEventListener("click",onClick);
         btnFight = null;
         data = null;
      }
      super.dispose();
   }
}

class MyItem extends BasicView
{
   
   private var txtName:TextField;
   
   private var txtRank:TextField;
   
   private var txtFight:TextField;
   
   private var head:MovieClip;
   
   private var data:Object;
   
   private var type:String;
   
   private var types:Object = {
      "rank_defensive":"守备强度",
      "rank_failCount":"击退比率",
      "rank_enterCount":"热度"
   };
   
   public function MyItem(param1:MovieClip)
   {
      this.mainPanel = param1;
      super();
   }
   
   override protected function initialization() : void
   {
      head = mainPanel["head"];
      txtName = createTextField(38,6,144,25,"left",18,0);
      txtRank = createTextField(216,6,116,25,"left",18,0);
      txtFight = createTextField(337,6,150,25,"left",18,0);
      head.addChild(txtName);
      head.addChild(txtRank);
      head.addChild(txtFight);
   }
   
   public function setData(param1:Object) : void
   {
      this.data = param1;
      this.setText();
      head.head.removeChildren();
      getRoleHead(head.head,userVo.charId);
      head.head.scaleX = head.head.scaleY = 0.53;
   }
   
   private function setText() : void
   {
      var _loc2_:Object = null;
      var _loc1_:int = 0;
      var _loc3_:int = 0;
      var _loc4_:String = null;
      if(data)
      {
         _loc2_ = data[type];
         _loc1_ = int(_loc2_.rank);
         _loc3_ = int(_loc2_.score < 0 ? 0 : _loc2_.score);
         txtRank.text = _loc1_ == -1 ? "未上榜" : "排名：" + (String(_loc1_ + 1));
         txtName.text = Unify.getSimpleString(Unify.getUseName());
         if(type == "rank_failCount")
         {
            _loc4_ = Unify.getDividePercent(_loc3_);
            txtFight.text = types[type] + "：" + _loc4_;
         }
         else
         {
            txtFight.text = types[type] + "：" + _loc3_;
         }
      }
   }
   
   public function getRoleHead(param1:DisplayObjectContainer, param2:int) : RoleLoad
   {
      return CreateComponent.getRoleHead(param1,param2);
   }
   
   override public function dispose() : void
   {
      data = null;
      super.dispose();
   }
   
   public function setType(param1:String) : void
   {
      this.type = param1;
      this.setText();
   }
}
