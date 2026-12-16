package modules.starMaze
{
   import com.wdcgame.frame.ApplicationFacade;
   import com.wdcgame.net.AssetsURL;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.geom.Rectangle;
   import flash.text.TextField;
   import localfix.LocalStarMazeUI;
   import models.vo.module.ItemVoManager;
   import modules.BasicModule;
   import modules.starMaze.view.StarMazeHelp;
   import modules.starMaze.view.StarMazeMapMove;
   import modules.utils.CircleEffect;
   import modules.utils.IconLoad;
   import modules.utils.TipEvent;
   import modules.utils.TipView;
   import modules.utils.Unify;
   import modules.utils.time.ITime;
   import modules.utils.time.TimeFactory;
   import xingdou.MazeDungeonManager;
   import xingdou.MazePropVO;
   
   public class StarMazeModule extends BasicModule
   {
      
      private var map:StarMazeMapMove;
      
      private var iconContainer:MovieClip;
      
      private var txtMoney:TextField;
      
      private var txtStrength:TextField;
      
      private var txtBox:TextField;
      
      private var txtTime:TextField;
      
      private var txtName:TextField;
      
      private var btnReset:SimpleButton;
      
      private var timeName:String = "starMaze";
      
      private var help:StarMazeHelp;
      
      private var effect:CircleEffect;
      
      private var tipEvent:TipEvent;
      
      private var buffIcons:Array = [];
      
      private var btnNextChapter:SimpleButton;
      
      public function StarMazeModule()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("mainPanel");
         super.render();
         btnReset = this.getBtn("btn_reset");
         btnNextChapter = this.getBtn("btn_nextChapter");
         if(btnNextChapter)
         {
            btnNextChapter.visible = false;
         }
         map = new StarMazeMapMove(mainPanel["map"]);
         help = new StarMazeHelp(this.moduleName);
         effect = new CircleEffect(0.8);
         iconContainer = mainPanel.map.container;
         this.createText();
         this.checkTime();
         this.createTips();
         LocalStarMazeUI.bind(this);
      }
      
      private function createTips() : void
      {
         tipEvent = new TipEvent(mainPanel);
         tipEvent.addRectEvent("monkey",new Rectangle(565,9,130,36),449,"这是你现在携带的金币，在星斗大阵中的通行货币。");
         tipEvent.addRectEvent("strength",new Rectangle(703,9,80,36),450,"这是你当前的体力值，探险星斗大阵将消耗体力，体力为0时无法继续探险。");
         tipEvent.addDisplayEvent("btn_box",451,"击败关底BOSS可领取【高额奖励】，每周可领取3次");
         tipEvent.addDisplayEvent("btn_reset",465);
      }
      
      private function createText() : void
      {
         this.txtMoney = this.createTextField(620,14,88,27,"left",20,16777215);
         this.txtStrength = this.createTextField(741,14,88,27,"left",20,16777215);
         this.txtBox = this.createTextField(744,548,162,23,"center",16,16777215);
         this.txtTime = this.createTextField(444,525,48,23,"center",16,16777215);
         this.txtName = this.createTextField(444,9,89,32,"center",24,14524672);
      }
      
      public function updateTxt() : void
      {
         var _loc6_:IconLoad = null;
         var _loc11_:Array = null;
         var _loc5_:TipView = null;
         var _loc10_:int = 0;
         var _loc9_:MazePropVO = null;
         var _loc3_:int = 0;
         var _loc8_:String = null;
         txtMoney.text = "" + MazeDungeonManager.getIns().coinCount;
         txtStrength.text = "" + MazeDungeonManager.getIns().strength;
         txtBox.text = "本周剩余免费开启次数：" + MazeDungeonManager.getIns().rewardNum;
         txtName.text = "第" + MazeDungeonManager.getIns().chapter + "层";
         var _loc2_:int = txtStrength.text == "" ? 460 : 450;
         tipEvent.updateTip("2",ItemVoManager.getIns().getTipsContentById(_loc2_));
         var _loc1_:Vector.<MazePropVO> = MazeDungeonManager.getIns().GetStateProp();
         var _loc7_:int = int(_loc1_.length);
         while(buffIcons && buffIcons.length > 0)
         {
            _loc6_ = buffIcons.shift();
            tipEvent.removeEvent(_loc6_.name);
            _loc6_.removeFromParent(true);
         }
         buffIcons.length = 0;
         var _loc4_:String = "";
         if(_loc7_ > 0)
         {
            _loc11_ = [];
            _loc5_ = new TipView();
            _loc10_ = 0;
            while(_loc10_ < _loc1_.length)
            {
               _loc9_ = _loc1_[_loc10_];
               _loc3_ = _loc9_.totalCount;
               _loc4_ = Unify.getReplaces(_loc9_.config.text,[_loc3_]) + "\n";
               _loc8_ = ItemVoManager.getIns().getResourceVo(_loc9_.config.resourceId).icon3;
               _loc8_ = AssetsURL.getIconUrl(_loc8_);
               _loc6_ = new IconLoad();
               _loc6_.y = 9;
               _loc6_.x = 87 + _loc10_ * 30;
               _loc6_.load(_loc8_);
               mainPanel.addChild(_loc6_);
               _loc6_.name = TipEvent.tipName;
               tipEvent.addDisplayEvent(_loc6_.name,0,_loc4_);
               buffIcons.push(_loc6_);
               _loc10_++;
            }
         }
         else
         {
            _loc4_ = ItemVoManager.getIns().getTipsContentById(459);
            tipEvent.updateTip("0",_loc4_);
         }
         if(MazeDungeonManager.getIns().hasRewardBox)
         {
            this.addChild(effect);
            effect.x = this.getBtn("btn_box").x + 4;
            effect.y = this.getBtn("btn_box").y;
         }
         else
         {
            effect.removeFromParent();
         }
      }
      
      public function OnGetMapData(param1:Object) : void
      {
         this.iconContainer.x = 0;
         var _loc2_:MazeDungeonMapView = new MazeDungeonMapView(param1);
         this.iconContainer.addChild(_loc2_);
         this.updateTxt();
         this.setTime();
         if(this.btnNextChapter)
         {
            this.btnNextChapter.visible = MazeDungeonManager.getIns().CanGotoNextChapter();
         }
      }
      
      public function openHelp() : void
      {
         this.addChild(help);
      }
      
      public function synchPos(param1:Object) : void
      {
         map.synchPos(param1);
      }
      
      public function setBtnReset() : void
      {
         this.buttonIsGray(btnReset,true);
      }
      
      public function setTime() : void
      {
         var _loc1_:ITime = null;
         if(TimeFactory.getIns().getContentTime(timeName) == null)
         {
            if(MazeDungeonManager.getIns().resetTime > 0)
            {
               _loc1_ = TimeFactory.getIns().createTime(timeName);
               _loc1_.setBackFunction(timeBack);
               _loc1_.showNum = 2;
               _loc1_.setTimeStart(MazeDungeonManager.getIns().resetTime);
               this.buttonIsGray(btnReset,true);
            }
         }
      }
      
      public function checkTime() : void
      {
         var _loc1_:ITime = TimeFactory.getIns().getContentTime(timeName);
         if(_loc1_)
         {
            _loc1_.setBackFunction(timeBack);
            _loc1_.showNum = 2;
            _loc1_.start();
            this.buttonIsGray(btnReset,true);
         }
      }
      
      protected function timeBack(param1:Object) : void
      {
         txtTime.text = param1.show;
         if(param1.value == 0)
         {
            this.buttonIsGray(btnReset,false);
            txtTime.text = "";
         }
      }
      
      override public function dispose() : void
      {
         LocalStarMazeUI.unbind(this);
         if(tipEvent)
         {
            TimeFactory.getIns().removeTime(timeName);
            tipEvent.dispose();
            tipEvent = null;
            map.dispose();
            map = null;
            ApplicationFacade.getInstance().removeMediator("MazeDungeonMapViewMediator");
            super.dispose();
         }
      }
   }
}

