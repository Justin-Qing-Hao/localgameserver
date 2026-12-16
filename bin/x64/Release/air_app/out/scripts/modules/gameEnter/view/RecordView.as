package modules.gameEnter.view
{
   import com.ywxgame.face.IClear;
   import com.ywxgame.face.IData;
   import com.ywxgame.models.manager.RecordUserManager;
   import com.ywxgame.models.vo.RecordUserVo;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import models.GameData;
   import modules.basic.BasicView;
   import org.moon.event.MoonEvent;
   
   public class RecordView extends BasicView
   {
      
      protected var items:Array = [];
      
      protected var total:int = 8;
      
      private var pageIndex:int = 0;
      
      private var pageLabel:TextField;
      
      private var recordTitles:Array = [];
      
      public function RecordView()
      {
         super();
      }
      
      override protected function initModuleName() : void
      {
         mainPanel = addMovieClip("recordPanel");
         createItem();
         createPageControls();
      }
      
      private function checkOnlyShowRecord() : void
      {
         if(GameData.onlyShowRecord)
         {
            this.hide("btn_close");
         }
      }
      
      private function createItem() : void
      {
         var _loc3_:int = 0;
         var _loc1_:MovieClip = null;
         var _loc2_:Item = null;
         _loc3_ = 1;
         while(_loc3_ <= total)
         {
            _loc1_ = mainPanel["record_" + _loc3_];
            if(_loc1_)
            {
               _loc2_ = new Item(_loc1_,this.moduleName);
               _loc2_.newAddEventListener("event-click",onClick);
               items.push(_loc2_);
            }
            _loc3_++;
         }
      }
      
      private function onClick(param1:MoonEvent) : void
      {
         this.newDispatchEvent(param1.type,int(param1.data) + pageIndex * total,param1.dataType);
      }
      
      public function setRecordPanel() : void
      {
         var _loc4_:int = 0;
         var _loc1_:RecordUserVo = null;
         var _loc2_:int = int(items.length);
         _loc4_ = 0;
         while(_loc4_ < items.length)
         {
            IClear(items[_loc4_]).clearData();
            Item(items[_loc4_]).setDisplayNumber(pageIndex * total + _loc4_ + 1);
            _loc4_++;
         }
         var _loc3_:int = int(RecordUserManager.getIns().data.length);
         _loc4_ = 0;
         while(_loc4_ < _loc2_)
         {
            if(_loc4_ + pageIndex * total < _loc3_)
            {
               _loc1_ = RecordUserManager.getIns().data[_loc4_ + pageIndex * total];
               IData(items[_loc4_]).setData(_loc1_);
            }
            _loc4_++;
         }
      }
      
      private function createPageControls() : void
      {
         var prev:TextField = makePageButton("上一页",340);
         var next:TextField = makePageButton("下一页",520);
         pageLabel = makePageButton("1 / 2",435);
         pageLabel.mouseEnabled = false;
         prev.addEventListener(MouseEvent.CLICK,previousPage);
         next.addEventListener(MouseEvent.CLICK,nextPage);
      }
      
      private function makePageButton(label:String, xpos:int) : TextField
      {
         var t:TextField = new TextField();
         t.defaultTextFormat = new TextFormat("Microsoft YaHei",16,16777215,true,null,null,null,null,"center");
         t.text = label;
         t.x = xpos;
         t.y = 470;
         t.width = 90;
         t.height = 26;
         t.background = true;
         t.backgroundColor = 6439711;
         t.border = true;
         t.borderColor = 16765571;
         t.selectable = false;
         mainPanel.addChild(t);
         return t;
      }
      
      private function previousPage(event:MouseEvent) : void
      {
         changePage(0);
      }
      
      private function nextPage(event:MouseEvent) : void
      {
         changePage(1);
      }
      
      private function changePage(value:int) : void
      {
         pageIndex = value;
         pageLabel.text = String(pageIndex + 1) + " / 2";
         setRecordPanel();
      }
      
      public function get recordCount() : int
      {
         return RecordUserManager.getIns().recordCount;
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

import com.ywxgame.face.IClear;
import com.ywxgame.face.IData;
import com.ywxgame.models.vo.RecordPlayerVo;
import com.ywxgame.models.vo.RecordUserVo;
import flash.display.MovieClip;
import flash.display.SimpleButton;
import flash.events.MouseEvent;
import flash.text.TextField;
import flash.text.TextFormat;
import models.managers.DateModelManager;
import models.vo.module.ItemVoManager;
import modules.basic.BasicView;
import modules.utils.RoleLoad;
import modules.utils.Unify;
import org.moon.TextManager;
import org.moon.TipsManager;
import org.moon.event.MoonEvent;
import org.moon.sun.McButton;

class Item extends BasicView implements IData, IClear
{
   
   private var btnmc:McButton;
   
   private var btnClose:SimpleButton;
   
   private var container:MovieClip;
   
   private var newRecordIcon:MovieClip;
   
   private var recordVo:RecordUserVo;
   
   private var txtDate:TextField;
   
   private var txtTime:TextField;
   
   private var recordId:int;
   
   private var icon:RoleLoad;
   
   private var slotTitle:TextField;
   
   public function Item(param1:MovieClip, param2:String)
   {
      this.mainPanel = param1;
      this.moduleName = param2;
      super();
   }
   
   override protected function initialization() : void
   {
      recordId = int(mainPanel.name.split("_")[1]);
      this.mainPanel.title.gotoAndStop(recordId);
      recordId = Number(recordId) - 1;
      btnmc = createMcButton("btnmc");
      btnClose = mainPanel["btnClose"];
      container = mainPanel["container"];
      newRecordIcon = mainPanel["newRecordIcon"];
      txtDate = createTextField(32,257,34,15,"left",12);
      txtTime = createTextField(32,272,64,15,"center",12);
      setTextFormat(txtDate);
      setTextFormat(txtTime);
      mainPanel.addChild(txtDate);
      mainPanel.addChild(txtTime);
      btnClose.addEventListener("click",onClick);
   }
   
   public function setDisplayNumber(value:int) : void
   {
      if(value <= 8)
      {
         mainPanel.title.visible = true;
         if(slotTitle)
         {
            slotTitle.visible = false;
         }
         return;
      }
      if(!slotTitle)
      {
         slotTitle = new TextField();
         slotTitle.defaultTextFormat = new TextFormat("Microsoft YaHei",15,8472864,true,null,null,null,null,"center");
         slotTitle.x = mainPanel.title.x;
         slotTitle.y = mainPanel.title.y;
         slotTitle.width = mainPanel.title.width;
         slotTitle.height = mainPanel.title.height;
         slotTitle.background = true;
         slotTitle.backgroundColor = 16042138;
         slotTitle.selectable = false;
         slotTitle.mouseEnabled = false;
         mainPanel.addChild(slotTitle);
      }
      mainPanel.title.visible = false;
      slotTitle.visible = true;
      slotTitle.text = "存档" + value;
   }
   
   private function setTextFormat(param1:TextField) : void
   {
      var _loc2_:TextFormat = new TextFormat();
      _loc2_.letterSpacing = 0;
      param1.defaultTextFormat = _loc2_;
   }
   
   public function setData(param1:Object) : void
   {
      recordVo = param1 as RecordUserVo;
      if(recordVo.p1 == null)
      {
         return;
      }
      Unify.show(btnClose);
      Unify.hide(newRecordIcon);
      var _loc2_:Number = Number(recordVo.lastLoginTime);
      var _loc7_:RecordPlayerVo = recordVo.p1;
      var _loc3_:int = int(String(_loc7_.charId).substr(3,1));
      var _loc6_:Boolean = false;
      if(recordVo.p2 != null)
      {
         _loc6_ = true;
      }
      createRole(_loc3_,8,_loc7_.level,_loc6_);
      if(_loc6_)
      {
         _loc7_ = recordVo.p2;
         _loc3_ = int(String(_loc7_.charId).substr(3,1));
         createRole(_loc3_,115,_loc7_.level,_loc6_);
      }
      var _loc5_:String = DateModelManager.getIns().getFullDatetime(_loc2_);
      var _loc4_:Array = _loc5_.split(" ");
      txtDate.text = _loc4_[0];
      txtTime.text = _loc4_[1];
      if(recordVo.status == 3)
      {
         addMovieClip("seal",0,12,container);
         btnClose.removeEventListener("click",onClick);
         btnmc.removeEvent();
         btnmc.isButtonModel = false;
         mainPanel.addEventListener("mouseOver",onOver);
      }
   }
   
   private function onOver(param1:MouseEvent) : void
   {
      var _loc2_:String = ItemVoManager.getIns().getTipsContentById(205);
      _loc2_ += DateModelManager.getIns().getFullDatetime(recordVo.blockTime,"-");
      TipsManager.getIns().showSimple(_loc2_,mainPanel);
   }
   
   private function createRole(param1:int, param2:int, param3:int, param4:Boolean = false) : void
   {
      var _loc6_:MovieClip = null;
      var _loc7_:MovieClip = getMovieClip("roleItem");
      var _loc5_:int = 2000 + param1;
      icon = new RoleLoad();
      icon.setIdAndName(_loc5_,"record");
      _loc7_.addChild(icon);
      _loc7_.x = 0;
      _loc7_.y = param2;
      var _loc8_:TextField = TextManager.createTextField(2,49,24,21,"center",13,16777215);
      _loc7_.addChild(_loc8_);
      _loc8_.text = String(param3);
      if(param4)
      {
         _loc6_ = getMovieClip("mask");
         _loc6_.y = param2;
         _loc7_.mask = _loc6_;
         container.addChild(_loc6_);
      }
      else
      {
         _loc7_.y = 30;
      }
      container.addChild(_loc7_);
   }
   
   public function clearData() : void
   {
      Unify.hide(btnClose);
      Unify.show(newRecordIcon);
      container.removeChildren();
      txtDate.text = txtTime.text = "";
   }
   
   override protected function onMoonHandler(param1:MoonEvent) : void
   {
      this.newDispatchEvent("event-click",recordId,"RECORD_ENTER");
   }
   
   protected function onClick(param1:MouseEvent) : void
   {
      this.newDispatchEvent("event-click",recordId,"RECORD_REMOVE");
   }
}
