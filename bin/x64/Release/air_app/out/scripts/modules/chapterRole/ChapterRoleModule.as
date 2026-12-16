package modules.chapterRole
{
   import flash.display.Sprite;
   import flash.text.TextField;
   import flash.utils.setTimeout;
   import models.managers.ChapterRoleManager;
   import models.vo.module.ItemVoManager;
   import modules.BasicModule;
   import modules.basic.BasicHelp;
   import modules.utils.Unify;
   import modules.utils.prop.PropItem;
   import org.moon.TextManager;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McNumberBar;
   import org.moon.sun.McTabBar;
   
   public class ChapterRoleModule extends BasicModule
   {
      
      private var topTabbar:McTabBar;
      
      private var bottomTabbar:McTabBar;
      
      private var mcNumberBar:McNumberBar;
      
      private var bossItems:Array = [];
      
      private var bossDatas:Array = [];
      
      private var dungeonTypes:Array;
      
      private var dungeons:Array;
      
      private var txtNum:TextField;
      
      private var propPanel:PropItem;
      
      private var containers:Array = [];
      
      public function ChapterRoleModule()
      {
         super();
      }
      
      override protected function render() : void
      {
         var names:Array;
         var i:int;
         var dCnt:int;
         mainPanel = addMovieClipAt("mainPanel");
         super.render();
         dungeonTypes = ChapterRoleManager.getIns().helperVo.dungeonType.split(";");
         dungeons = ChapterRoleManager.getIns().helperVo.dungeon.split(";");
         txtNum = this.createTextField(793,70,90,25,"center",18);
         this.createTitleText(28,538,211,"",1048);
         this.initBossItem();
         this.createMcNumberBar();
         names = [];
         i = 0;
         while(i < 5)
         {
            names.push("btn_top_" + i);
            i = i + 1;
         }
         topTabbar = this.getMcTabBar(names,mainPanel);
         topTabbar.tabbarIndex = 0;
         names.length = 0;
         i = 0;
         while(i < 4)
         {
            names.push("btn_bottom_" + i);
            i = i + 1;
         }
         bottomTabbar = this.getMcTabBar(names,mainPanel);
         bottomTabbar.tabbarIndex = 0;
         propPanel = new PropItem(1049,1054);
         propPanel.newAddEventListener("event-click",onPropClick);
         help = new BasicHelp(mainPanel);
         help.setHelpTipId(1051);
         this.updateText();
         this.updateRed();
         dCnt = ChapterRoleManager.getIns().dungeonCount;
         dCnt = dCnt > 59 ? 59 : dCnt;
         topTabbar.tabbarIndex = Math.floor(dCnt / 12);
         setTimeout((function():*
         {
            var delay:Function;
            return delay = function():void
            {
               dCnt -= topTabbar.tabbarIndex * 12;
               mcNumberBar.setCurrentPageAndUpdatePage(Math.floor(dCnt / 5) + 1);
            };
         })(),200);
      }
      
      private function onPropClick(param1:MoonEvent) : void
      {
         this.newDispatchEvent("event-click",param1.data);
      }
      
      public function updateRed() : void
      {
         var _loc6_:int = 0;
         var _loc2_:Sprite = null;
         var _loc5_:Boolean = false;
         var _loc1_:Array = bottomTabbar.buttonmcs;
         var _loc3_:Array = ChapterRoleManager.getIns().getRed().arr;
         _loc6_ = 0;
         while(_loc6_ < containers.length)
         {
            _loc2_ = containers[_loc6_];
            if(_loc2_ && _loc2_.parent)
            {
               _loc2_.parent.removeChild(_loc2_);
            }
            _loc6_++;
         }
         containers.length = 0;
         _loc6_ = 0;
         while(_loc6_ < _loc3_.length)
         {
            _loc5_ = !!_loc3_[_loc6_];
            if(_loc5_)
            {
               _loc2_ = Unify.redSprite;
               _loc1_[_loc6_].addChild(_loc2_);
               containers[_loc6_] = _loc2_;
            }
            _loc6_++;
         }
         var _loc4_:Object = ChapterRoleManager.getIns().getFabaoRed();
         if(_loc4_.red1 || _loc4_.red2)
         {
            _loc2_ = Unify.redSprite2;
            this.addChild(_loc2_);
            _loc2_.x = mainPanel["btn_fabao"].x + 13;
            _loc2_.y = mainPanel["btn_fabao"].y + 13;
            containers.push(_loc2_);
         }
      }
      
      public function updatePropPanel() : void
      {
         this.updateText();
         propPanel.update();
      }
      
      public function addPropPanel() : void
      {
         this.addChild(propPanel);
         propPanel.update();
      }
      
      private function createMcNumberBar() : void
      {
         onePageNum = 5;
         var _loc1_:TextField = TextManager.createInputTextField(0,0,0,0);
         mcNumberBar = new McNumberBar();
         mcNumberBar.setTotalPageUpdate(bossDatas.length,onePageNum);
         mcNumberBar.addMcItem(createMcButton("btn_remove",mainPanel),"remove");
         mcNumberBar.addMcItem(createMcButton("btn_add",mainPanel),"add");
         mcNumberBar.addTextItem(_loc1_);
         mcNumberBar.newAddEventListener("change",onChange);
         mcNumberBar.reset();
      }
      
      private function initBossItem() : void
      {
         var _loc2_:int = 0;
         var _loc1_:BossItem = null;
         _loc2_ = 0;
         while(_loc2_ < 5)
         {
            _loc1_ = new BossItem(this.getMc("boss_" + _loc2_));
            _loc1_.newAddEventListener("event-click",onClick);
            bossItems.push(_loc1_);
            _loc2_++;
         }
      }
      
      private function onClick(param1:MoonEvent) : void
      {
         this.newDispatchEvent("event-click",param1.data);
      }
      
      private function setBoss() : void
      {
         var _loc4_:int = 0;
         var _loc1_:int = 0;
         var _loc2_:int = topTabbar.tabbarIndex;
         var _loc3_:Array = String(dungeonTypes[_loc2_]).split(",");
         bossDatas.length = 0;
         _loc4_ = 0;
         while(_loc4_ < dungeons.length)
         {
            _loc1_ = int(dungeons[_loc4_]);
            if(_loc1_ >= _loc3_[0] && _loc1_ <= _loc3_[1])
            {
               bossDatas.push(ItemVoManager.getIns().getLevelConfigVo(_loc1_));
            }
            _loc4_++;
         }
         mcNumberBar.setTotalPageUpdate(bossDatas.length,onePageNum);
         mcNumberBar.reset();
      }
      
      private function onChange(param1:MoonEvent) : void
      {
         var _loc6_:int = 0;
         var _loc4_:int = 0;
         var _loc3_:BossItem = null;
         var _loc5_:Object = null;
         var _loc2_:int = int(param1.data) - 1;
         _loc6_ = 0;
         while(_loc6_ < onePageNum)
         {
            _loc4_ = _loc6_ + _loc2_ * onePageNum;
            _loc3_ = bossItems[_loc6_];
            _loc3_.hideShow(false);
            if(_loc4_ < bossDatas.length)
            {
               _loc3_.hideShow(true);
               _loc5_ = bossDatas[_loc4_];
               _loc3_.setData(_loc5_);
            }
            _loc6_++;
         }
      }
      
      override protected function onTabbarChange(param1:MoonEvent) : void
      {
         switch(param1.currentTarget)
         {
            case topTabbar:
               this.setBoss();
               break;
            case bottomTabbar:
               this.newDispatchEvent("change",bottomTabbar.tabbarIndex);
         }
      }
      
      public function updateText() : void
      {
         this.mainPanel["txt_lv"].text = ChapterRoleManager.getIns().getMaxPlayerLevel();
         var _loc2_:Number = ChapterRoleManager.getIns().energy;
         var _loc1_:Number = ChapterRoleManager.getIns().helperVo.energyMaxNum;
         txtNum.text = _loc2_ + "/" + _loc1_;
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

import com.wdcgame.engine.model.LevelConfigVO;
import com.wdcgame.engine.model.LevelRecordVO;
import flash.display.MovieClip;
import flash.display.SimpleButton;
import flash.events.MouseEvent;
import flash.text.TextField;
import models.managers.ChapterRoleManager;
import models.vo.module.ItemVoManager;
import modules.basic.BasicView;
import modules.chapterRole.view.CRLevelTip;
import modules.utils.IconLoad;
import modules.utils.Unify;
import org.moon.event.MoonEvent;
import org.moon.sun.McButton;

class BossItem extends BasicView
{
   
   private var txtBoss:TextField;
   
   private var vo:LevelConfigVO;
   
   private var btn:McButton;
   
   private var star:MovieClip;
   
   private var btnSweep:SimpleButton;
   
   private var iconLoad:IconLoad;
   
   public function BossItem(param1:MovieClip)
   {
      super();
      this.moduleName = "chapterRole";
      mainPanel = param1;
      btn = new McButton();
      btn.buttonmc = mainPanel;
      addMcBtnEvent(btn);
      txtBoss = this.createTextField(30,143,94,25,"center",18,16763904,true);
      btnSweep = this.getSimpleButton("btnSweep");
      mainPanel.addChild(txtBoss);
      mainPanel.addEventListener("mouseOver",onBtnOverClick);
      btnSweep.addEventListener("click",onSweep);
      mainPanel.parent.addChild(btnSweep);
      btnSweep.x += mainPanel.x + 95;
      btnSweep.y += mainPanel.y + 107;
      iconLoad = new IconLoad();
      this.getMc("container").addChild(iconLoad);
      star = this.getMc("star");
   }
   
   private function onSweep(param1:MouseEvent) : void
   {
      this.addCover(1);
      Unify.sendNotification("CMD_CREATE_MODULE",{"id":vo.id},"sweep");
   }
   
   protected function onBtnOverClick(param1:MouseEvent) : void
   {
      var _loc2_:int = int(vo.id);
      CRLevelTip.ShowTip(_loc2_,mainPanel);
   }
   
   public function setData(param1:Object) : void
   {
      var _loc4_:Array = null;
      var _loc3_:int = 0;
      var _loc2_:int = 0;
      vo = param1 as LevelConfigVO;
      txtBoss.text = vo.name;
      iconLoad.load(iconLoad.getIconUrlByType("chapter",vo.icon));
      var _loc5_:LevelRecordVO = ItemVoManager.getIns().getLevelRecordById(vo.id);
      star.gotoAndStop(_loc5_.star + 1);
      var _loc6_:Boolean = true;
      if(_loc5_.star == 0)
      {
         _loc4_ = ChapterRoleManager.getIns().helperVo.dungeon.split(";");
         _loc3_ = _loc4_.indexOf(String(vo.id));
         if(_loc3_ > 0)
         {
            _loc2_ = int(_loc4_[_loc3_ - 1]);
            _loc6_ = Boolean(ChapterRoleManager.getIns().getDungeonById(_loc2_));
         }
      }
      this.imageIsGray(mainPanel,!_loc6_);
      mainPanel.useHandCursor = _loc6_;
      mainPanel.buttonMode = _loc6_;
      mainPanel.mouseEnabled = _loc6_;
      mainPanel.mouseChildren = _loc6_;
      btnSweep.visible = false;
      if(_loc6_ && star.currentFrame == 4)
      {
         btnSweep.visible = true;
      }
   }
   
   public function hideShow(param1:Boolean) : void
   {
      mainPanel.visible = param1;
      btnSweep.visible = param1;
   }
   
   override protected function onMoonHandler(param1:MoonEvent) : void
   {
      this.newDispatchEvent("event-click",{"dungeonId":vo.id});
   }
}
