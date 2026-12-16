package modules.starSeal
{
   import com.wdcgame.engine.managers.LevelModelManager;
   import com.wdcgame.engine.model.LevelConfigVO;
   import com.wdcgame.engine.model.LevelRecordVO;
   import com.ywxgame.face.IData;
   import com.ywxgame.models.manager.BagModelManager;
   import flash.display.DisplayObject;
   import flash.text.TextField;
   import models.vo.module.ActivityVo;
   import models.vo.module.ItemVoManager;
   import modules.BasicModule;
   import modules.basic.BasicHelp;
   import modules.starSeal.view.PropEnterView;
   import modules.utils.IconLoad;
   import modules.utils.Unify;
   import org.moon.TextManager;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McButton;
   import org.moon.sun.McNumberBar;
   
   public class StarSealModule extends BasicModule
   {
      
      private var items:Array;
      
      private var btnPrev:McButton;
      
      private var btnNext:McButton;
      
      private var txtTotal:TextField;
      
      private var txtInputNum:TextField;
      
      private var vos:Array = [];
      
      private var currPage:int = 0;
      
      private var totalPage:int = 0;
      
      private var selectItem:Item;
      
      private var iconLoad:IconLoad;
      
      private var propEnter:PropEnterView;
      
      private var levConfig:LevelConfigVO;
      
      private var levRecord:LevelRecordVO;
      
      private var mcNumberBar:McNumberBar;
      
      public function StarSealModule()
      {
         super();
      }
      
      override protected function render() : void
      {
         onePageNum = 5;
         mainPanel = addMovieClip("mainPanel");
         this.addChildAt(mainPanel,0);
         super.render();
         propEnter = new PropEnterView(this.moduleName);
         iconLoad = new IconLoad();
         mainPanel["container"].addChild(iconLoad);
         txtTotal = createTextField(157,353,103,25,"left",18,16777011,true);
         txtInputNum = createTextField(334,229,50,25,"left",18,16777011,true);
         txtTotal.text = "" + LevelModelManager.getIns().getAllLevelTotalStar();
         mainPanel.addChild(txtTotal);
         help = new BasicHelp(mainPanel);
         help.tip.addDisplayEvent(txtTotal.name,1097);
         createItem();
         setData();
         createMcNumberBar();
      }
      
      private function createItem() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Item = null;
         items = [];
         _loc2_ = 0;
         while(_loc2_ < onePageNum)
         {
            _loc1_ = new Item(moduleName);
            _loc1_.setStarTotal(int(txtTotal.text));
            _loc1_.newAddEventListener("event-click",onClick);
            items.push(_loc1_);
            this.addChild(_loc1_);
            _loc2_++;
         }
         Unify.displayRank(items,onePageNum,2,0,172,386);
      }
      
      private function onClick(param1:MoonEvent) : void
      {
         var _loc3_:int = 0;
         var _loc2_:Item = null;
         selectItem = param1.currentTarget as Item;
         _loc3_ = 0;
         while(_loc3_ < onePageNum)
         {
            _loc2_ = items[_loc3_];
            if(_loc2_ == selectItem)
            {
               _loc2_.select(true);
               setSelect();
            }
            else
            {
               _loc2_.select(false);
            }
            _loc3_++;
         }
      }
      
      private function setSelect() : void
      {
         iconLoad.load(selectItem.maxPicUrl);
         buttonIsGray(mainPanel["btn_go"],!selectItem.canGoBattle);
         levConfig = ItemVoManager.getIns().getLevelConfigVo(selectItem.selectId);
         levRecord = ItemVoManager.getIns().getLevelRecordById(selectItem.selectId);
         var _loc1_:int = levRecord == null ? 0 : levRecord.dailyCount;
         this.propEnter.removeFromParent();
         if(levConfig.dailyCountMax > 0)
         {
            _loc1_ = levConfig.dailyCountMax - _loc1_;
            _loc1_ = _loc1_ < 0 ? 0 : _loc1_;
            txtInputNum.text = String(_loc1_);
            if(_loc1_ == 0)
            {
               mainPanel["btn_go"].visible = false;
            }
         }
         else if(levConfig.dailyCountMax == -1)
         {
            txtInputNum.text = "";
         }
         else if(levConfig.dailyCountMax == 0)
         {
            this.addChild(this.propEnter);
            this.propEnter.setData(levConfig,selectItem.vo);
         }
         this.checkButton(levConfig.dailyCountMax);
      }
      
      protected function checkButton(param1:int) : void
      {
         var _loc7_:int = 0;
         var _loc5_:Object = null;
         var _loc6_:DisplayObject = null;
         var _loc2_:int = param1 != 0 ? 0 : 1;
         var _loc4_:Array = [[{
            "n":"btn_set",
            "x":170
         },{
            "n":"btn_go",
            "x":280
         }],[{
            "n":"btn_set",
            "x":-500
         },{
            "n":"btn_go",
            "x":170
         }]];
         var _loc3_:Array = _loc4_[_loc2_];
         _loc7_ = 0;
         while(_loc7_ < _loc3_.length)
         {
            _loc5_ = _loc3_[_loc7_];
            _loc6_ = mainPanel[_loc5_.n];
            _loc6_.x = _loc5_.x;
            _loc7_++;
         }
      }
      
      private function createMcNumberBar() : void
      {
         var _loc1_:TextField = TextManager.createInputTextField(80,1,44,23,"none",16,6233605);
         mcNumberBar = new McNumberBar();
         mcNumberBar.setTotalPageUpdate(vos.length,onePageNum);
         mcNumberBar.addMcItem(createMcButton("btnPrev",mainPanel),"remove");
         mcNumberBar.addMcItem(createMcButton("btnNext",mainPanel),"add");
         mcNumberBar.addTextItem(_loc1_);
         mcNumberBar.newAddEventListener("change",onChange);
         mcNumberBar.reset();
      }
      
      private function onChange(param1:MoonEvent) : void
      {
         currPage = int(param1.data) - 1;
         this.updateItem();
      }
      
      private function updateItem() : void
      {
         var _loc2_:int = 0;
         var _loc1_:int = 0;
         Unify.clearData(items);
         _loc2_ = 0;
         while(_loc2_ < onePageNum)
         {
            _loc1_ = _loc2_ + currPage * onePageNum;
            if(_loc1_ < vos.length)
            {
               IData(items[_loc2_]).setData(vos[_loc1_]);
            }
            _loc2_++;
         }
         Item(items[0]).onSelect();
      }
      
      private function setData() : void
      {
         var _loc3_:int = 0;
         var _loc1_:int = 0;
         var _loc2_:ActivityVo = null;
         _loc3_ = 1;
         while(_loc3_ <= 20)
         {
            _loc1_ = 100 + _loc3_;
            if(ItemVoManager.getIns().hasConfigVoById(_loc1_,"Activity"))
            {
               _loc2_ = ItemVoManager.getIns().getConfigVoById(_loc1_,"Activity") as ActivityVo;
               vos.push(_loc2_);
            }
            _loc3_++;
         }
         Unify.arraySortByParam(vos,"order");
         updateItem();
      }
      
      public function get selectId() : int
      {
         if(selectItem)
         {
            return selectItem.selectId;
         }
         return -1;
      }
      
      public function get checkHasProp() : Boolean
      {
         var _loc2_:int = 0;
         var _loc1_:int = 0;
         if(levConfig.dailyCountMax == 0)
         {
            _loc2_ = BagModelManager.getIns().getUseItemNumById(int(levConfig.consume_subType));
            _loc1_ = int(levConfig.consume_count);
            return _loc2_ >= _loc1_;
         }
         return true;
      }
      
      override public function dispose() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Item = null;
         if(items)
         {
            _loc2_ = 0;
            while(_loc2_ < items.length)
            {
               _loc1_ = items[_loc2_];
               _loc1_.newRemoveEventListener("event-click",onClick);
               _loc1_.removeFromParent(true);
               _loc1_ = null;
               _loc2_++;
            }
            items.length = 0;
            _loc1_ = null;
            levConfig = null;
            levRecord = null;
            if(propEnter)
            {
               propEnter.removeFromParent(true);
               propEnter = null;
            }
         }
         super.dispose();
      }
   }
}

import com.ywxgame.face.IClear;
import com.ywxgame.face.IData;
import flash.display.MovieClip;
import flash.text.TextField;
import models.vo.module.ActivityVo;
import modules.basic.BasicView;
import modules.utils.IconLoad;
import modules.utils.Unify;
import org.moon.event.MoonEvent;
import org.moon.sun.McButton;

class Item extends BasicView implements IData, IClear
{
   
   private var starBg:MovieClip;
   
   private var lock:MovieClip;
   
   private var container:MovieClip;
   
   private var btn:McButton;
   
   private var txt:TextField;
   
   public var vo:ActivityVo;
   
   private var starTotal:int;
   
   private var iconLoad:IconLoad;
   
   private var _isOpen:Boolean;
   
   public function Item(param1:String)
   {
      this.moduleName = param1;
      super();
   }
   
   override protected function initialization() : void
   {
      mainPanel = addMovieClip("item");
      btn = createMcButton("mcbtn");
      txt = createTextField(77,3,47,25,"left",18,16777011,true);
      starBg = mainPanel["starBg"];
      lock = mainPanel["lock"];
      container = mainPanel["container"];
      iconLoad = new IconLoad();
      container.addChild(iconLoad);
      starBg.addChild(txt);
   }
   
   public function setData(param1:Object) : void
   {
      btn.addEvent();
      btn.isButtonModel = true;
      vo = param1 as ActivityVo;
      Unify.show(starBg,txt,btn.buttonmc);
      txt.text = "" + vo.star;
      if(starTotal >= vo.star)
      {
         Unify.hide(lock,starBg);
         _isOpen = true;
      }
      else
      {
         Unify.show(lock,starBg);
         _isOpen = false;
      }
      var _loc2_:String = iconLoad.getIconUrlByType("activity",vo.icon);
      iconLoad.load(_loc2_,30,10);
   }
   
   public function setStarTotal(param1:int) : void
   {
      starTotal = param1;
   }
   
   public function clearData() : void
   {
      Unify.hide(starBg,lock,txt,btn.buttonmc);
      btn.buttonmc.gotoAndStop(1);
      btn.removeEvent();
      btn.isButtonModel = false;
      iconLoad.removeChildren();
      _isOpen = false;
   }
   
   public function select(param1:Boolean) : void
   {
      if(param1 == true)
      {
         btn.buttonmc.gotoAndStop(3);
         btn.removeEvent();
         btn.isButtonModel = false;
      }
      else
      {
         btn.buttonmc.gotoAndStop(1);
         btn.addEvent();
         btn.isButtonModel = true;
      }
   }
   
   public function get isOpen() : Boolean
   {
      return _isOpen;
   }
   
   public function get canGoBattle() : Boolean
   {
      return lock.visible == false;
   }
   
   public function get selectId() : int
   {
      return int(vo.dungeonId);
   }
   
   public function get maxPicUrl() : String
   {
      return iconLoad.getIconUrlByType("activity",vo.picture);
   }
   
   override protected function onMoonHandler(param1:MoonEvent) : void
   {
      this.onSelect();
   }
   
   public function onSelect() : void
   {
      this.newDispatchEvent("event-click");
   }
   
   override public function dispose() : void
   {
      if(btn)
      {
         btn.removeEvent();
         btn.newRemoveEventListener("event-down",onMoonHandler);
         btn.removeFromParent(true);
         btn = null;
      }
      super.dispose();
   }
}
