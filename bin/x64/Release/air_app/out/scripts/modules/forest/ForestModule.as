package modules.forest
{
   import com.greensock.TweenMax;
   import com.greensock.easing.Quint;
   import com.wdcgame.engine.model.LevelConfigVO;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import localfix.LocalDailyUI;
   import models.vo.module.ActivityVo;
   import models.vo.module.ItemVoManager;
   import modules.BasicModule;
   import modules.basic.BasicHelp;
   import modules.utils.Unify;
   import org.moon.TextManager;
   import org.moon.TipsManager;
   import org.moon.basic.BasicUI;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McNumberBar;
   
   public class ForestModule extends BasicModule
   {
      
      private var vo:ActivityVo;
      
      private var tipView:TipView;
      
      private var mcNumberBar:McNumberBar;
      
      private var txtTips:TextField;
      
      private var btnContent:MovieClip;
      
      private var moves:Array = [-40,-330,-610];
      
      private var remain:int;
      
      private var num:int = 1;
      
      public var money:int = 0;
      
      public function ForestModule()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClip("mainPanel");
         this.addChildAt(mainPanel,0);
         super.render();
         onePageNum = 3;
         btnContent = this.getMc("content").btnContent;
         Unify.setMouseEnabled(this.getMc("maskMc"),false);
         this.getMc("content").addChild(BasicUI.getRect(940,110,0,0,0,0));
         this.getMc("content").addChild(BasicUI.getRect(940,100,0,0,380,0));
         if(Unify.isPassLevel(300105))
         {
            num = 2;
         }
         if(Unify.isPassLevel(300109))
         {
            num = 3;
         }
         btnContent.y = moves[onePageNum - num];
         this.initBtn();
         txtTips = createTextField(448,508,188,25,"left",18,16776960);
         setData();
         help = new BasicHelp(mainPanel);
         help.setHelpTipId(1224);
         tipView = new TipView(this.moduleName);
         LocalDailyUI.decorateNative(this,"forest");
      }
      
      private function setData() : void
      {
         vo = ItemVoManager.getIns().getConfigVoById(123,"Activity") as ActivityVo;
         createMcNumberBar();
         updateCount();
      }
      
      public function updateCount() : void
      {
         var _loc1_:LevelConfigVO = ItemVoManager.getIns().getLevelConfigVo(int(vo.dungeonId));
         remain = ItemVoManager.getIns().getDungeonHelperNumRemain(25);
         money = Number(_loc1_.consume_count);
         txtTips.text = "今日剩余挑战次数：" + remain;
      }
      
      private function initBtn() : void
      {
         var _loc2_:int = 0;
         var _loc1_:SimpleButton = null;
         _loc2_ = 1;
         while(_loc2_ <= 12)
         {
            _loc1_ = btnContent["btn" + _loc2_];
            _loc1_.addEventListener("click",onBtnClick);
            _loc1_.addEventListener("mouseOver",onBtnClick);
            _loc2_++;
         }
      }
      
      private function createMcNumberBar() : void
      {
         var _loc1_:TextField = TextManager.createInputTextField(80,1,44,23,"none",16,6233605);
         mcNumberBar = new McNumberBar();
         mcNumberBar.setTotalPageUpdate(onePageNum,1);
         mcNumberBar.addMcItem(createMcButton("btn_remove",mainPanel),"remove");
         mcNumberBar.addMcItem(createMcButton("btn_add",mainPanel),"add");
         mcNumberBar.addTextItem(_loc1_);
         mcNumberBar.newAddEventListener("change",onChange);
         mcNumberBar.setCurrentPageAndUpdatePage(onePageNum - num + 1);
      }
      
      private function onChange(param1:MoonEvent) : void
      {
         var _loc2_:Number = 0.5;
         this.addCover(_loc2_);
         var _loc3_:int = int(param1.data) - 1;
         var _loc4_:int = int(moves[_loc3_]);
         TweenMax.to(btnContent,_loc2_,{
            "y":_loc4_,
            "ease":Quint.easeOut
         });
      }
      
      override protected function onBtnClick(param1:MouseEvent) : void
      {
         var _loc4_:SimpleButton = param1.currentTarget as SimpleButton;
         var _loc3_:int = int(_loc4_.name.split("btn")[1]);
         var _loc2_:int = 300100 + _loc3_;
         var _loc6_:LevelConfigVO = ItemVoManager.getIns().getLevelConfigVo(_loc2_);
         var _loc5_:Boolean = Unify.playerLevel >= _loc6_.needLevel;
         if(param1.type == "click")
         {
            if(_loc5_)
            {
               this.newDispatchEvent("event-click",{"id":_loc2_},remain > 0);
            }
            TipsManager.getIns().removeTips();
         }
         else if(_loc5_)
         {
            tipView.setData(_loc2_);
            TipsManager.getIns().showSimpleCustom(tipView,_loc4_);
         }
         else
         {
            TipsManager.getIns().showSimple(tipView.getOpen(_loc6_),_loc4_);
         }
      }
      
      public function get dungeonId() : int
      {
         return int(vo.dungeonId);
      }
      
      override public function dispose() : void
      {
         var _loc2_:int = 0;
         var _loc1_:SimpleButton = null;
         super.dispose();
         _loc2_ = 1;
         while(_loc2_ <= 12)
         {
            _loc1_ = btnContent["btn" + _loc2_];
            _loc1_.removeEventListener("click",onBtnClick);
            _loc1_.removeEventListener("mouseOver",onBtnClick);
            _loc2_++;
         }
      }
   }
}

import com.wdcgame.engine.model.LevelConfigVO;
import com.ywxgame.utils.ColorConst;
import flash.text.TextField;
import models.vo.module.DungeonHelperVo;
import modules.basic.BasicView;
import modules.utils.Unify;
import org.moon.TipsManager;

class TipView extends BasicView
{
   
   private var txt0:TextField;
   
   private var txt1:TextField;
   
   private var txt2:TextField;
   
   private var txt3:TextField;
   
   private var txt4:TextField;
   
   private var txts:Array = [];
   
   public function TipView(param1:String)
   {
      this.moduleName = param1;
      super();
   }
   
   override protected function initialization() : void
   {
      mainPanel = this.addMovieClip("tipView");
      txt0 = this.createTextField(21,21,135,22,"left",15,16758532);
      txt1 = this.createTextField(21,46,135,22,"left",15,43263);
      txt2 = this.createTextField(21,71,135,22,"left",15,16740608);
      txt3 = this.createTextField(21,96,135,22,"left",15,5819239);
      txt4 = this.createtTitleTextMultiline(21,116,166,90,"",0,15,16777215);
      txts = [txt0,txt1,txt2,txt3,txt4];
   }
   
   public function setData(param1:int) : void
   {
      var _loc2_:int = 0;
      var _loc4_:DungeonHelperVo = Unify.vo(param1,"DungeonHelper");
      var _loc3_:Array = _loc4_.describe.split("n");
      _loc3_[4] += "\n" + _loc3_[5];
      _loc3_[4] += "\n" + _loc3_[6];
      if(_loc3_[7])
      {
         var _loc5_:int = 4;
         var _loc6_:String = _loc3_[_loc5_] + ("\n" + _loc3_[7]);
         _loc3_[_loc5_] = _loc6_;
      }
      _loc2_ = 0;
      while(_loc2_ < _loc3_.length)
      {
         if(txts[_loc2_])
         {
            txts[_loc2_].text = _loc3_[_loc2_];
         }
         _loc2_++;
      }
   }
   
   public function getOpen(param1:LevelConfigVO) : String
   {
      var _loc2_:Array = [];
      _loc2_.push("开启条件：");
      _loc2_.push("1、角色达到" + Unify.getLevelFormat(param1.needLevel));
      var _loc3_:Array = ColorConst.strings(_loc2_.length);
      return TipsManager.selectColors(_loc2_,_loc3_,true);
   }
   
   override public function dispose() : void
   {
      super.dispose();
   }
}
