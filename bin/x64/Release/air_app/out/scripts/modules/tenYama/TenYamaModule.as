package modules.tenYama
{
   import com.wdcgame.engine.managers.LevelModelManager;
   import com.wdcgame.engine.managers.ResourceManager;
   import com.wdcgame.engine.model.LevelConfigVO;
   import com.wdcgame.engine.model.LevelRecordVO;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.media.SoundChannel;
   import flash.text.TextField;
   import localfix.LocalDailyUI;
   import models.managers.CommandModelManager;
   import models.managers.MusicManager;
   import models.managers.UserModelManager;
   import models.vo.module.ItemVoManager;
   import modules.BasicSweepModule;
   import modules.basic.BasicHelp;
   import modules.tenYama.view.TenYamaTip;
   import org.moon.TipsManager;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McTabBar;
   import viewers.component.MovieClipButton;
   
   public class TenYamaModule extends BasicSweepModule
   {
      
      private var _mc:MovieClip;
      
      private var _btns:Vector.<MovieClipButton>;
      
      private var tipView:TenYamaTip;
      
      private var numRemain:int;
      
      private var soundChannel:SoundChannel;
      
      private var txtNum:TextField;
      
      private var txtTips:TextField;
      
      private var tabbar:McTabBar;
      
      private var secondFloor:MovieClip;
      
      public function TenYamaModule()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClip("mainPanel");
         this.addChildAt(mainPanel,0);
         super.render();
         secondFloor = this.getMovieClip("secondFloor");
         this.addChild(secondFloor);
         secondFloor.visible = false;
         tipView = new TenYamaTip(this.moduleName);
         setBattleIds(400101);
         drawUI();
         updateBtn();
         updateText();
         createSound();
         this.initSweepBtn();
         tabbar = this.getMcTabBar(["btn1","btn2"]);
         tabbar.tabbarIndex = 0;
         this.getMc("btn2").visible = ItemVoManager.getIns().isPassLevel(401001);
         help = new BasicHelp(mainPanel);
         help.setHelpTipId(831);
         LocalDailyUI.decorateNative(this,"tenYama");
      }
      
      override protected function onTabbarChange(param1:MoonEvent) : void
      {
         secondFloor.visible = tabbar.tabbarIndex == 1;
      }
      
      override protected function initSweepBtn() : void
      {
         var _loc2_:int = 0;
         var _loc1_:SimpleButton = null;
         _loc2_ = 1;
         while(_loc2_ <= 15)
         {
            _loc1_ = mainPanel.getChildByName("s" + _loc2_) as SimpleButton;
            if(_loc1_)
            {
               this.sweepBtns.push(_loc1_);
               _loc1_.addEventListener("click",onSweep);
            }
            _loc2_++;
         }
         _loc2_ = 11;
         while(_loc2_ <= 15)
         {
            _loc1_ = secondFloor.getChildByName("s" + _loc2_) as SimpleButton;
            if(_loc1_)
            {
               this.sweepBtns.push(_loc1_);
               _loc1_.addEventListener("click",onSweep);
            }
            _loc2_++;
         }
         this.checkSweepOpen();
      }
      
      private function createSound() : void
      {
         var _loc1_:String = ResourceManager.getIns().getAssetURLByName("tenYama");
         MusicManager.getIns().loadBgByFullUrl(_loc1_);
      }
      
      private function updateText() : void
      {
         txtNum = createTextField(147,534,181,25,"left",18,16750848);
         txtTips = createTextField(368,534,181,25,"left",18,16750848);
         this.update();
      }
      
      public function update() : void
      {
         numRemain = ItemVoManager.getIns().getDungeonHelperNumRemain(3);
         txtNum.text = "今日剩余挑战次数：" + numRemain;
         if(numRemain <= 0)
         {
            txtTips.text = ItemVoManager.getIns().getTipsContentById(272);
         }
      }
      
      protected function drawUI() : void
      {
         var _loc5_:int = 0;
         var _loc2_:MovieClip = null;
         var _loc4_:MovieClip = null;
         var _loc1_:MovieClipButton = null;
         _mc = mainPanel;
         _btns = new Vector.<MovieClipButton>();
         var _loc3_:Array = [];
         _loc5_ = 1;
         while(_loc5_ <= 15)
         {
            if(_loc5_ <= 10)
            {
               _loc2_ = mainPanel["b" + _loc5_];
               if(_loc2_)
               {
                  _loc3_.push(_loc2_);
               }
            }
            else
            {
               _loc2_ = secondFloor["b" + _loc5_];
               if(_loc2_)
               {
                  _loc3_.push(_loc2_);
               }
            }
            _loc5_++;
         }
         _loc5_ = 0;
         while(_loc5_ < _loc3_.length)
         {
            _loc4_ = _loc3_[_loc5_];
            _loc1_ = new MovieClipButton(_loc4_);
            _loc1_.addEventListener("click",onBtnClick);
            _loc1_.addEventListener("mouseOver",onBtnOverClick);
            _btns.push(_loc1_);
            _loc5_++;
         }
      }
      
      override protected function onBtnClick(param1:MouseEvent) : void
      {
         var _loc4_:int = 0;
         var _loc2_:int = 0;
         var _loc5_:Object = null;
         var _loc3_:MovieClipButton = param1.currentTarget as MovieClipButton;
         if(_loc3_.display.currentFrame != 1)
         {
            _loc4_ = _loc3_.getBattleID();
            _loc2_ = battleIds[_loc4_ - 1];
            TipsManager.getIns().removeTips();
            _loc5_ = {
               "id":_loc2_,
               "num":numRemain,
               "type":1
            };
            if(numRemain > 0)
            {
               CommandModelManager.goToBattle(_loc2_,UserModelManager.getIns().getCurretPlayerInfo().pMode,false,1,null);
            }
            this.newDispatchEvent("event-click",_loc5_);
         }
      }
      
      protected function onBtnOverClick(param1:MouseEvent) : void
      {
         var _loc3_:MovieClipButton = param1.currentTarget as MovieClipButton;
         var _loc4_:int = _loc3_.getBattleID();
         var _loc2_:int = battleIds[_loc4_ - 1];
         if(_loc3_.display.currentFrame == 1)
         {
            TipsManager.getIns().showSimple(tipView.getOpen(_loc2_),_loc3_.display);
         }
         else
         {
            tipView.setData(_loc2_);
            TipsManager.getIns().showSimpleCustom(tipView,_loc3_.display);
         }
         this.sweepBtnTop();
      }
      
      private function sweepBtnTop() : void
      {
         var _loc3_:int = 0;
         var _loc1_:SimpleButton = null;
         var _loc2_:DisplayObjectContainer = null;
         _loc3_ = 0;
         while(_loc3_ < sweepBtns.length)
         {
            _loc1_ = sweepBtns[_loc3_];
            _loc2_ = _loc1_.parent;
            _loc2_.setChildIndex(_loc1_,_loc2_.numChildren - 1);
            _loc3_++;
         }
      }
      
      private function updateBtn() : void
      {
         var _loc8_:int = 0;
         var _loc3_:int = 0;
         var _loc1_:int = 0;
         var _loc5_:LevelRecordVO = null;
         var _loc6_:LevelConfigVO = null;
         var _loc2_:Boolean = false;
         var _loc4_:Vector.<MovieClipButton> = _btns;
         var _loc7_:int = 0;
         _loc8_ = 0;
         while(_loc8_ < _loc4_.length)
         {
            _loc3_ = _loc4_[_loc8_].getBattleID();
            _loc1_ = battleIds[_loc3_ - 1];
            _loc5_ = LevelModelManager.getIns().getRecordById(_loc1_);
            _loc6_ = LevelModelManager.getIns().getLevelByID(_loc1_);
            if(_loc6_)
            {
               _loc2_ = UserModelManager.getIns().getCanEnterLevel(_loc6_,true);
               if(_loc2_)
               {
                  if(!_loc5_ || _loc5_.passNum == 0)
                  {
                     _loc4_[_loc8_].setState(1);
                  }
                  else if(_loc5_ && _loc5_.passNum > 0)
                  {
                     _loc4_[_loc8_].setState(2);
                  }
                  if(_loc6_.id > _loc7_)
                  {
                     _loc7_ = _loc6_.id;
                  }
                  _loc4_[_loc8_].enabled(true);
               }
            }
            _loc8_++;
         }
      }
      
      override public function dispose() : void
      {
         var _loc2_:int = 0;
         var _loc1_:MovieClipButton = null;
         if(_btns)
         {
            _loc2_ = 0;
            while(_loc2_ < _btns.length)
            {
               _loc1_ = _btns[_loc2_];
               _loc1_.removeEventListener("click",onBtnClick);
               _loc1_.removeEventListener("mouseOver",onBtnOverClick);
               _loc1_.destroy();
               _loc1_ = null;
               _loc2_++;
            }
            _btns = null;
            MusicManager.getIns().backToPrev();
         }
         super.dispose();
      }
   }
}

