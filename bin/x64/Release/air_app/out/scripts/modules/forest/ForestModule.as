package modules.forest
{
   import com.ywxgame.models.manager.FunctionOpenManager;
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
      
      
      private var mcNumberBar:McNumberBar;
      
      private var txtTips:TextField;
      
      private var btnContent:MovieClip;
      
      private var normal:MovieClip;
      private var branch:MovieClip;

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
         normal = addMovieClip("view1",0,0,mainPanel.viewContent);
         branch = addMovieClip("view2",0,0,mainPanel.viewContent);
         mainPanel.btn1.addEventListener("click",selectTab);
         mainPanel.btn2.visible = FunctionOpenManager.getIns().isOpenById(129);
         mainPanel.btn2.addEventListener("click",selectTab);
         branch.btn_add.visible = branch.btn_remove.visible = false;
         branch.maskMc.mouseEnabled = false;
         branch.content.btnContent.btn1.addEventListener("click",onBranch);
         branch.content.btnContent.btn1.addEventListener("mouseOver",onBranch);
         branch.content.btnContent.btnSweep1.addEventListener("click",onBranch);
         onePageNum = 3;
         btnContent = normal.content.btnContent;
         Unify.setMouseEnabled(normal.maskMc,false);
         normal.content.addChild(BasicUI.getRect(940,110,0,0,0,0));
         normal.content.addChild(BasicUI.getRect(940,100,0,0,380,0));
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
         txtTips = createTextField(380,508,210,25,"left",18,16776960);
         setData();
         selectTab(null);
         help = new BasicHelp(mainPanel);
         help.setHelpTipId(1224);

         LocalDailyUI.decorateNative(this,"forest");
      }
      
      private function selectTab(e:MouseEvent) : void
      {
         branch.visible = mainPanel.btn2.visible && e != null && e.currentTarget == mainPanel.btn2;
         normal.visible = !branch.visible;
         mainPanel.btn1.gotoAndStop(normal.visible ? 2 : 1);
         mainPanel.btn2.gotoAndStop(branch.visible ? 2 : 1);
         mainPanel.btn_sweep.visible = normal.visible;
         updateCount();
      }

      private function onBranch(e:MouseEvent) : void
      {
         if(e.type == "mouseOver")
         {
            showStageTip(300113,e.currentTarget);
            return;
         }
         e.stopPropagation();
         if(e.currentTarget == branch.content.btnContent.btnSweep1)
         {
            this.newDispatchEvent("event-click",{"id":300113,"sweep":true},true);
            return;
         }
         LocalDailyUI.nativeStageClick(300113);
      }

      private function setData() : void
      {
         vo = ItemVoManager.getIns().getConfigVoById(123,"Activity") as ActivityVo;
         createMcNumberBar();
         updateCount();
      }
      
      public function updateCount() : void
      {
         var _loc1_:LevelConfigVO = ItemVoManager.getIns().getLevelConfigVo(dungeonId);
         remain = ItemVoManager.getIns().getDungeonHelperNumRemain(25);
         if(branch.visible)
         {
            remain = Math.max(0,2 - ItemVoManager.getIns().getLevelRecordById(300113).dailyCount);
         }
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
         mcNumberBar.addMcItem(createMcButton("btn_remove",normal),"remove");
         mcNumberBar.addMcItem(createMcButton("btn_add",normal),"add");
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
         else
         {
            showStageTip(_loc2_,_loc4_);
         }
      }
      
      private function showStageTip(id:int, target:Object) : void
      {
         var helper:Object = Unify.vo(id,"DungeonHelper");
         TipsManager.getIns().showSimple(String(helper.describe).split("n").join("\n"),target);
      }

      public function get dungeonId() : int
      {
         return branch.visible ? 300113 : 300101;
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
