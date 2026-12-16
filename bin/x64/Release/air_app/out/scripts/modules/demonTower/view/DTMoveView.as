package modules.demonTower.view
{
   import com.ywxgame.models.manager.DTManager;
   import com.ywxgame.models.manager.FightPowerManager;
   import flash.display.MovieClip;
   import flash.text.TextField;
   import models.vo.module.RoleIconVo;
   import modules.basic.BasicView;
   import modules.utils.IconLoad;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McNumberBar;
   
   public class DTMoveView extends BasicView
   {
      
      private var txtPrev:TextField;
      
      private var txtCurr:TextField;
      
      private var txtNext:TextField;
      
      private var head:MovieClip;
      
      private var currPage:int = 1;
      
      private var mcNumberBar:McNumberBar;
      
      private var container:MovieClip;
      
      private var tower:Tower;
      
      public function DTMoveView()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("movePanel");
         super.render();
         head = this.getMc("head");
         txtCurr = this.createTextField(16,78,51,23,"center",16,16777215);
         head.addChild(txtCurr);
         var _loc1_:int = FightPowerManager.getIns().currentUserCharId;
         _loc1_ = Unify.getRoleIdChange(_loc1_);
         var _loc3_:RoleIconVo = Unify.vo(_loc1_,"RoleIcon");
         var _loc2_:IconLoad = new IconLoad();
         head.head.gotoAndStop(1);
         head.head.removeChildren();
         head.head.addChild(_loc2_);
         _loc2_.load(_loc2_.getIconUrlByType("role",_loc3_.head));
         container = this.getMc("container");
         container.removeChildren();
         txtNext = this.createTextField(97,152,80,23,"center",16,2572399);
         txtPrev = this.createTextField(97,480,80,23,"center",16,2572399);
         this.createMcNumberBar();
         tower = new Tower(this.moduleName);
         tower.newAddEventListener("complete",onComplete);
         container.addChild(tower);
      }
      
      protected function createMcNumberBar() : void
      {
         mcNumberBar = new McNumberBar();
         mcNumberBar.addMcItem(createMcButton("btnPrev",mainPanel),"remove");
         mcNumberBar.addMcItem(createMcButton("btnNext",mainPanel),"add");
         mcNumberBar.setTextEmpay();
         mcNumberBar.newAddEventListener("change",onChange);
         mcNumberBar.setTotalPageUpdate(2,1);
         mcNumberBar.currentPage = 2;
      }
      
      private function onChange(param1:MoonEvent) : void
      {
         var _loc2_:int = int(param1.data);
         if(tower)
         {
            tower.layer = _loc2_;
            if(_loc2_ > currPage)
            {
               tower.moveUp();
            }
            else
            {
               tower.moveDown();
            }
            this.addCover();
         }
         currPage = _loc2_;
      }
      
      private function onComplete(param1:MoonEvent) : void
      {
         this.removeCover();
         this.newDispatchEvent("complete");
      }
      
      public function updateItem() : void
      {
         var _loc1_:int = DTManager.getIns().currLayer;
         txtNext.text = "前往第" + (int(_loc1_ + 10)) + "层";
         txtCurr.text = "第" + _loc1_ + "层";
         txtPrev.text = "前往第" + (int(_loc1_ - 10)) + "层";
         if(DTManager.getIns().maxId == 1)
         {
            Unify.hide(txtNext,txtPrev,getMc("btnPrev"),getMc("btnNext"));
         }
         else
         {
            Unify.show(txtNext,txtPrev,getMc("btnPrev"),getMc("btnNext"));
            if(DTManager.getIns().maxId == DTManager.getIns().currId)
            {
               Unify.hide(txtNext,getMc("btnNext"));
               tower.initItem();
            }
            else
            {
               Unify.hide(txtPrev,getMc("btnPrev"));
            }
         }
         tower.showTowerBottom();
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

import com.greensock.TweenMax;
import com.greensock.easing.Cubic;
import com.ywxgame.models.manager.DTManager;
import flash.display.MovieClip;
import modules.basic.BasicView;

class Tower extends BasicView
{
   
   private var items:Array = [];
   
   private var stepNum:int = 10;
   
   private var towerHeight:Number;
   
   private var time:Number = 2;
   
   public var layer:int = 1;
   
   public function Tower(param1:String)
   {
      super();
      this.moduleName = param1;
      this.initView();
   }
   
   private function initView() : void
   {
      var _loc1_:int = 0;
      _loc1_ = 0;
      while(_loc1_ < 3)
      {
         this.addTower();
         _loc1_++;
      }
      showTowerBottom();
   }
   
   public function addTower() : void
   {
      var _loc2_:int = int(items.length);
      var _loc1_:MovieClip = this.getMovieClip("towerItem");
      _loc1_.gotoAndStop(1);
      this.addChild(_loc1_);
      towerHeight = _loc1_.height;
      _loc1_.x = 4;
      _loc1_.y = _loc1_.height * _loc2_;
      items.push(_loc1_);
   }
   
   public function moveUp() : void
   {
      var _loc2_:int = 0;
      var _loc1_:MovieClip = null;
      DTManager.getIns().updateCurrId(1);
      _loc2_ = 0;
      while(_loc2_ < stepNum)
      {
         _loc1_ = this.getMovieClip("towerItem");
         _loc1_.gotoAndStop(1);
         this.addChild(_loc1_);
         towerHeight = _loc1_.height;
         _loc1_.x = 4;
         _loc1_.y = -_loc1_.height * _loc2_;
         items.unshift(_loc1_);
         _loc2_++;
      }
      TweenMax.to(this,time,{
         "y":(stepNum - 1) * towerHeight,
         "onComplete":onComplete,
         "ease":Cubic.easeInOut
      });
   }
   
   public function moveDown() : void
   {
      var _loc1_:int = 0;
      DTManager.getIns().updateCurrId(-1);
      _loc1_ = 0;
      while(_loc1_ < stepNum)
      {
         this.addTower();
         _loc1_++;
      }
      TweenMax.to(this,time,{
         "y":-stepNum * towerHeight,
         "onComplete":onComplete,
         "ease":Cubic.easeInOut
      });
      showTowerBottom();
   }
   
   public function initItem() : void
   {
      var _loc1_:int = 0;
      _loc1_ = 0;
      while(_loc1_ < items.length)
      {
         items[_loc1_].gotoAndStop(1);
         _loc1_++;
      }
   }
   
   public function showTowerBottom() : void
   {
      var _loc1_:MovieClip = null;
      this.initItem();
      if(DTManager.getIns().maxId <= 2 && DTManager.getIns().currId == 1)
      {
         _loc1_ = items[items.length - 1];
         _loc1_.gotoAndStop(layer == 1 ? 2 : 1);
      }
   }
   
   protected function onComplete() : void
   {
      var _loc2_:int = 0;
      var _loc1_:MovieClip = null;
      this.y = 0;
      _loc2_ = 0;
      while(_loc2_ < items.length)
      {
         _loc1_ = items[_loc2_];
         this.removeChild(_loc1_);
         _loc2_++;
      }
      items.length = 0;
      this.initView();
      this.newDispatchEvent("complete");
   }
}
