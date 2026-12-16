package modules.whiteDragonTask.view
{
   import com.wdcgame.engine.managers.LevelModelManager;
   import com.ywxgame.models.manager.TaskManager;
   import com.ywxgame.models.vo.TaskDataVo;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.text.TextField;
   import modules.basic.BasicViewNumPage;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McTabBar;
   
   public class WDTRewardView extends BasicViewNumPage
   {
      
      private var tabbar:McTabBar;
      
      private var txtName:TextField;
      
      private var txtLevs:Array = [];
      
      private var itemPts:Array = [];
      
      private var itemZzs:Array = [];
      
      private var lockZz:MovieClip;
      
      private var taskDatas:Array = [];
      
      private var taskData2s:Array = [];
      
      private var currDatas:Array;
      
      private var currData2s:Array;
      
      private var redPoints:Array = [];
      
      public function WDTRewardView()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("rewardPanel");
         super.render();
         this.initData();
         this.createText();
         this.createItem();
         tabbar = this.getMcTabBar(["btn1","btn2","btn3"]);
         tabbar.tabbarIndex = 0;
         lockZz = this.getMc("lockZz");
         this.updateBtn();
         this.updateRed();
      }
      
      private function initData() : void
      {
         var _loc5_:int = 0;
         var _loc4_:Object = null;
         var _loc3_:int = 0;
         var _loc2_:Array = Unify.vos("WhiteDragonTask");
         Unify.arraySortByParam(_loc2_,"order");
         taskDatas = [[],[],[]];
         taskData2s = [[],[],[]];
         var _loc1_:int = int(_loc2_.length);
         _loc5_ = 0;
         while(_loc5_ < _loc1_)
         {
            _loc4_ = _loc2_[_loc5_];
            if(!(_loc4_.roleConditions != 0 && _loc4_.roleConditions != Unify.getRoleConditions()))
            {
               _loc3_ = _loc4_.tabLabel - 1;
               if(_loc3_ < 3 && _loc3_ >= 0)
               {
                  if(_loc4_.taskClass == 84)
                  {
                     taskDatas[_loc3_].push(_loc4_);
                  }
                  else if(_loc4_.taskClass == 85)
                  {
                     taskData2s[_loc3_].push(_loc4_);
                  }
               }
            }
            _loc5_++;
         }
      }
      
      private function createText() : void
      {
         txtName = this.createTextField(116,146,154,25,"left",18);
         var _loc2_:TextField = this.createTextField(136,211,60,30,"center",22,16777215,true,2700349);
         var _loc1_:TextField = this.createTextField(136,311,60,30,"center",22,16777215,true,2700349);
         var _loc3_:TextField = this.createTextField(136,411,60,30,"center",22,16777215,true,2700349);
         _loc2_.text = _loc1_.text = _loc3_.text = "36级";
         txtLevs.push(_loc2_,_loc1_,_loc3_);
      }
      
      private function createItem() : void
      {
         var _loc3_:int = 0;
         var _loc1_:Item = null;
         var _loc2_:Item = null;
         this.onePageNum = 3;
         _loc3_ = 0;
         while(_loc3_ < this.onePageNum)
         {
            _loc1_ = new Item(this.moduleName);
            _loc1_.newAddEventListener("event-click",onClick);
            itemPts.push(_loc1_);
            this.addChild(_loc1_);
            _loc1_.txtLev = txtLevs[_loc3_];
            _loc1_.bg = this.getMc("rewardBg" + _loc3_);
            _loc2_ = new Item(this.moduleName);
            _loc2_.newAddEventListener("event-click",onClick);
            itemZzs.push(_loc2_);
            this.addChild(_loc2_);
            _loc3_++;
         }
         Unify.displayRank(itemPts,1,0,3,256,182);
         Unify.displayRank(itemZzs,1,0,3,561,182);
      }
      
      private function onClick(param1:MoonEvent) : void
      {
         this.newDispatchEvent("event-click",param1.data);
      }
      
      override protected function onTabbarChange(param1:MoonEvent) : void
      {
         var _loc2_:int = tabbar.tabbarIndex;
         this.newDispatchEvent("change",_loc2_);
         switch(_loc2_)
         {
            case 0:
               txtName.text = "当前等级：" + Unify.playerLevel;
               break;
            case 1:
               txtName.text = "主线星数：" + LevelModelManager.getIns().getMainLevelTotalStar();
               break;
            case 2:
               txtName.text = "战力：" + Unify.playerPower;
         }
         currDatas = taskDatas[_loc2_];
         currData2s = taskData2s[_loc2_];
         createNumPageBar(currDatas.length,475,493);
         countInitPage();
      }
      
      private function countInitPage() : void
      {
         var _loc4_:int = 0;
         var _loc3_:Object = null;
         var _loc2_:TaskDataVo = null;
         var _loc1_:int = 0;
         _loc4_ = 0;
         while(_loc4_ < currDatas.length)
         {
            _loc3_ = currDatas[_loc4_];
            _loc2_ = TaskManager.getIns().getWhiteDragonTask1(_loc3_.id);
            if(_loc2_.isCanGetReward)
            {
               _loc1_ = Math.floor(_loc4_ / 3);
               break;
            }
            _loc4_++;
         }
         if(_loc1_ == 0)
         {
            _loc4_ = 0;
            while(_loc4_ < currData2s.length)
            {
               _loc3_ = currData2s[_loc4_];
               _loc2_ = TaskManager.getIns().getWhiteDragonTask2(_loc3_.id);
               if(_loc2_ && _loc2_.isCanGetReward)
               {
                  _loc1_ = Math.floor(_loc4_ / 3);
                  break;
               }
               _loc4_++;
            }
         }
         if(_loc1_ > 0)
         {
            numPagebar.tabbarIndex = _loc1_;
         }
      }
      
      public function update() : void
      {
         this.updateViewer(recordPage);
         this.updateBtn();
         this.updateRed();
      }
      
      private function updateRed() : void
      {
         var _loc3_:int = 0;
         var _loc1_:Sprite = null;
         _loc3_ = 0;
         while(_loc3_ < redPoints.length)
         {
            this.removeChild(redPoints[_loc3_]);
            _loc3_++;
         }
         redPoints = [];
         var _loc2_:Array = [];
         _loc2_.push(TaskManager.getIns().checkWhiteIsComByLabel(1));
         _loc2_.push(TaskManager.getIns().checkWhiteIsComByLabel(2));
         _loc2_.push(TaskManager.getIns().checkWhiteIsComByLabel(3));
         _loc3_ = 0;
         while(_loc3_ < _loc2_.length)
         {
            if(_loc2_[_loc3_])
            {
               _loc1_ = Unify.redSprite;
               this.addChild(_loc1_);
               _loc1_.x = mainPanel["btn" + (_loc3_ + 1)].x + 5;
               _loc1_.y = mainPanel["btn" + (_loc3_ + 1)].y + 5;
               redPoints.push(_loc1_);
            }
            _loc3_++;
         }
      }
      
      private function updateBtn() : void
      {
         var _loc1_:Boolean = false;
         if(Unify.player.whiteDragon && Unify.player.whiteDragon.openTaskType[85])
         {
            this.getBtn("btnBuyWelfare").visible = false;
            _loc1_ = true;
         }
         this.getMc("buyIcon").visible = _loc1_;
         lockZz.visible = !_loc1_;
      }
      
      public function get tabLabel() : int
      {
         return tabbar.tabbarIndex + 1;
      }
      
      override protected function updateViewer(param1:int) : void
      {
         var _loc5_:int = 0;
         var _loc3_:int = 0;
         var _loc2_:Item = null;
         var _loc4_:Item = null;
         _loc5_ = 0;
         while(_loc5_ < onePageNum)
         {
            _loc3_ = getArrayIndex(_loc5_);
            _loc2_ = itemPts[_loc5_];
            _loc4_ = itemZzs[_loc5_];
            _loc2_.setShow(false);
            _loc4_.setShow(false);
            if(_loc3_ < total)
            {
               _loc2_.setData(currDatas[_loc3_]);
               _loc4_.setData(currData2s[_loc3_]);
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

import com.ywxgame.models.manager.TaskManager;
import com.ywxgame.models.vo.TaskDataVo;
import flash.display.MovieClip;
import flash.text.TextField;
import models.vo.module.RewardVo;
import models.vo.module.WhiteDragonTaskVo;
import models.vo.players.ItemVo;
import modules.basic.BasicHelp;
import modules.basic.BasicView;
import modules.utils.Unify;

class Item extends BasicView
{
   
   private var lock:MovieClip;
   
   private var light:MovieClip;
   
   private var vo:WhiteDragonTaskVo;
   
   public var txtLev:TextField;
   
   public var bg:MovieClip;
   
   public function Item(param1:String)
   {
      super();
      this.moduleName = param1;
      this.mainPanel = this.addMovieClip("rewardItem");
      propMessage = this.createPropBodyMessage(19,18,3,3,12);
      lock = this.getMc("lock");
      light = this.getMc("light");
      this.addItem(propMessage);
      this.addItem(light);
      help = new BasicHelp(mainPanel);
      help.displayEvent("light",0,"点击可领取");
      help.tip.addClickEvent("light",callBack);
      light.visible = false;
   }
   
   public function setData(param1:Object) : void
   {
      var _loc2_:int = 0;
      var _loc5_:int = 0;
      setShow(true);
      vo = param1 as WhiteDragonTaskVo;
      if(txtLev)
      {
         _loc2_ = vo.tabLabel - 1;
         switch(_loc2_)
         {
            case 0:
               txtLev.text = "" + vo.targetNum;
               break;
            case 1:
               txtLev.text = "" + vo.targetNum;
               break;
            case 2:
               txtLev.text = "" + vo.targetNum;
         }
      }
      var _loc4_:RewardVo = Unify.vo(vo.rewardId,"Reward");
      this.removePropBodyAll(propMessage);
      _loc5_ = 0;
      while(_loc5_ < _loc4_.itemIds.length)
      {
         propMessage.propBodys[_loc5_].addPropByItemVo(new ItemVo(_loc4_.itemIds[_loc5_],_loc4_.itemNums[_loc5_]));
         _loc5_++;
      }
      this.addPropBodyEvent(propMessage);
      var _loc3_:TaskDataVo = TaskManager.getIns().getWhiteDragonTask1(vo.id);
      if(_loc3_ == null)
      {
         _loc3_ = TaskManager.getIns().getWhiteDragonTask2(vo.id);
      }
      light.visible = false;
      lock.gotoAndStop(1);
      if(_loc3_)
      {
         if(_loc3_.isCanGetReward)
         {
            lock.gotoAndStop(3);
            light.visible = true;
         }
         else if(_loc3_.isCanGetComplete)
         {
            lock.gotoAndStop(2);
         }
      }
   }
   
   public function setShow(param1:Boolean) : void
   {
      this.visible = param1;
      if(txtLev)
      {
         txtLev.visible = bg.visible = param1;
      }
   }
   
   private function callBack() : void
   {
      this.newDispatchEvent("event-click",{"qId":vo.id});
   }
}
