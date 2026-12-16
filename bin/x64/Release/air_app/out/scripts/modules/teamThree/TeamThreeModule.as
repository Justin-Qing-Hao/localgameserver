package modules.teamThree
{
   import com.wdcgame.engine.managers.LevelModelManager;
   import com.wdcgame.engine.model.LevelConfigVO;
   import com.wdcgame.engine.model.LevelRecordVO;
   import com.ywxgame.models.manager.DTManager;
   import com.ywxgame.models.manager.FightPowerManager;
   import com.ywxgame.models.manager.LocalDataManager;
   import com.ywxgame.models.manager.ShareCountManager;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.media.SoundChannel;
   import flash.text.TextField;
   import models.managers.UserModelManager;
   import models.vo.module.DungeonTreasureShareVo;
   import models.vo.module.ItemVoManager;
   import modules.BasicSweepModule;
   import modules.basic.BasicHelp;
   import modules.utils.Unify;
   import org.moon.TipsManager;
   import viewers.component.LevelTip;
   import viewers.component.MovieClipButton;
   
   public class TeamThreeModule extends BasicSweepModule
   {
      
      private var _mc:MovieClip;
      
      private var _btns:Vector.<MovieClipButton> = new Vector.<MovieClipButton>();
      
      private var numRemain:int;
      
      private var soundChannel:SoundChannel;
      
      private var txtNum:TextField;
      
      private var txtTips:TextField;
      
      private var vo:DungeonTreasureShareVo;
      
      protected var txtRewardNum:TextField;
      
      public function TeamThreeModule()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClip("mainPanel");
         mainPanel.gotoAndStop(1);
         this.addChildAt(mainPanel,0);
         super.render();
         DTManager.getIns().addCnt = 0;
         vo = Unify.vo(1400100,"DungeonTreasureShare");
         battleIds = vo.shareDailyDungeonId;
         drawUI();
         updateBtn();
         updateText();
         help = new BasicHelp(mainPanel);
         help.setHelpTipId(798);
         checkNextBtn();
         LocalDataManager.getIns().initData(Unify.nameAddRid("TeamThree"));
         var _loc1_:Object = LocalDataManager.getIns().readData;
         if(_loc1_ && _loc1_.frame == 2)
         {
            gotoAndStop(2);
         }
      }
      
      private function checkNextBtn() : void
      {
         getBtn("btnNext").visible = ItemVoManager.getIns().isPassLevel(1400108);
      }
      
      private function onPrevNext(param1:MouseEvent) : void
      {
         var _loc2_:int = 1;
         if(param1.currentTarget.name == "btnNext")
         {
            _loc2_ = 2;
         }
         gotoAndStop(_loc2_);
      }
      
      public function gotoAndStop(param1:int) : void
      {
         mainPanel.gotoAndStop(param1);
         LocalDataManager.getIns().writeData("frame",param1);
         if(mainPanel.currentFrame == 1)
         {
            getBtn("btnNext").removeEventListener("click",onPrevNext);
            getBtn("btnNext").addEventListener("click",onPrevNext);
            checkNextBtn();
         }
         else if(mainPanel.currentFrame == 2)
         {
            getBtn("btnPrev").removeEventListener("click",onPrevNext);
            getBtn("btnPrev").addEventListener("click",onPrevNext);
         }
         drawUI();
         updateBtn();
      }
      
      private function updateText() : void
      {
         txtNum = createTextField(365,549,189,27,"right",20,16777215,true,14923);
         txtTips = createTextField(175,59,614,23,"center",16,12844798,true,14923);
         txtRewardNum = this.createTextField(622,540,26,25,"left",18,16724736,true);
         txtTips.text = Unify.tip(797);
         this.update();
      }
      
      public function update() : void
      {
         numRemain = ShareCountManager.box1;
         txtNum.text = Unify.tip(801,numRemain);
         this.updateTxtRewardNum();
      }
      
      public function updateTxtRewardNum() : void
      {
         txtRewardNum.text = "+" + DTManager.getIns().addCnt;
      }
      
      protected function drawUI() : void
      {
         var _loc3_:int = 0;
         var _loc1_:MovieClipButton = null;
         var _loc2_:MovieClip = null;
         _mc = mainPanel;
         _loc3_ = 0;
         while(_loc3_ < _btns.length)
         {
            _loc1_ = _btns[_loc3_];
            _loc1_.removeEventListener("click",onBtnClick);
            _loc1_.removeEventListener("mouseOver",onBtnOverClick);
            if(_loc1_.display.parent)
            {
               _loc1_.display.parent.removeChild(_loc1_.display);
            }
            _loc1_.destroy();
            _loc3_++;
         }
         _btns.length = 0;
         _loc3_ = 0;
         while(_loc3_ < _mc.numChildren)
         {
            _loc2_ = _mc.getChildAt(_loc3_) as MovieClip;
            if(_loc2_ && _loc2_.name.substr(0,1) == "b")
            {
               _loc1_ = new MovieClipButton(_loc2_);
               _loc1_.addEventListener("click",onBtnClick);
               _loc1_.addEventListener("mouseOver",onBtnOverClick);
               _btns.push(_loc1_);
            }
            _loc3_++;
         }
      }
      
      override protected function onBtnClick(param1:MouseEvent) : void
      {
         var _loc4_:int = 0;
         var _loc2_:int = 0;
         var _loc5_:LevelConfigVO = null;
         var _loc3_:MovieClipButton = param1.currentTarget as MovieClipButton;
         if(_loc3_.display.currentFrame != 1)
         {
            _loc4_ = _loc3_.getBattleID();
            _loc2_ = battleIds[_loc4_ - 1];
            TipsManager.getIns().removeTips();
            _loc5_ = ItemVoManager.getIns().getLevelConfigVo(_loc2_);
            if(FightPowerManager.getIns().checkFight(_loc5_.powerMin2))
            {
               this.newDispatchEvent("event-click",_loc2_);
            }
         }
      }
      
      protected function onBtnOverClick(param1:MouseEvent) : void
      {
         var _loc3_:MovieClipButton = param1.currentTarget as MovieClipButton;
         var _loc4_:int = _loc3_.getBattleID();
         var _loc2_:int = battleIds[_loc4_ - 1];
         if(_loc3_.display.currentFrame != 1)
         {
            LevelTip.ShowTip(_loc2_,_loc3_.display);
         }
         this.sweepBtnTop();
      }
      
      private function sweepBtnTop() : void
      {
         var _loc2_:int = 0;
         var _loc1_:SimpleButton = null;
         _loc2_ = 0;
         while(_loc2_ < sweepBtns.length)
         {
            _loc1_ = sweepBtns[_loc2_];
            mainPanel.setChildIndex(_loc1_,mainPanel.numChildren - 1);
            _loc2_++;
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
      
      public function get param() : Object
      {
         return {
            "id":vo.id,
            "money":vo.purchaseTicket
         };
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
         }
         super.dispose();
      }
   }
}

