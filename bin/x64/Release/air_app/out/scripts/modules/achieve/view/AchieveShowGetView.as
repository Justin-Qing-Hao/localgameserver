package modules.achieve.view
{
   import com.ywxgame.models.manager.AchieveManager;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import models.managers.UserModelManager;
   import modules.basic.BasicView;
   import modules.utils.CreateComponent;
   import modules.utils.NumberCom;
   import org.moon.ScrollBar;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McTreeCellRenderer;
   import org.moon.tree.Tree;
   import org.moon.tree.TreeEvent;
   
   public class AchieveShowGetView extends BasicView
   {
      
      private var tree:Tree;
      
      private var container:Sprite;
      
      private var scrollBar:ScrollBar;
      
      private var container2:Sprite;
      
      private var scrollBar2:ScrollBar;
      
      private var itemmc:MovieClip;
      
      private var openNum:String = "1";
      
      private var prevIndex:int = 0;
      
      private var myxml:XML;
      
      protected var fightPower:NumberCom;
      
      public var labelType:String;
      
      public function AchieveShowGetView()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("achievePanel");
         super.render();
         createView();
         createTree();
      }
      
      private function createView() : void
      {
         createScroll(212,134,83,356);
         createScroll2(780,136,560,356);
         fightPower = CreateComponent.getFightNumber(542,507,this.mainPanel);
         updateMoney();
      }
      
      protected function createScroll(param1:Number, param2:Number, param3:Number, param4:Number) : void
      {
         container = new Sprite();
         container.graphics.drawRect(0,0,param3,param4);
         container.graphics.beginFill(0,0);
         this.addChild(container);
         scrollBar = CreateComponent.createScroll(container,param1,param2,param3,param4);
         this.addChild(scrollBar);
      }
      
      protected function createScroll2(param1:Number, param2:Number, param3:Number, param4:Number) : void
      {
         container2 = new Sprite();
         container2.graphics.drawRect(0,0,param3,param4);
         container2.graphics.beginFill(0,0);
         this.addChild(container2);
         scrollBar2 = CreateComponent.createScroll(container2,param1,param2,param3,param4);
         this.addChild(scrollBar2);
      }
      
      private function removeContent() : void
      {
         var _loc1_:Item = null;
         while(container2.numChildren > 0)
         {
            _loc1_ = container2.getChildAt(0) as Item;
            _loc1_.removeFromParent(true);
         }
      }
      
      public function updateItem() : void
      {
         var _loc3_:int = 0;
         var _loc2_:Item = null;
         var _loc1_:int = 0;
         _loc3_ = 0;
         while(_loc3_ < container2.numChildren)
         {
            _loc2_ = container2.getChildAt(_loc3_) as Item;
            _loc2_.update();
            if(_loc2_.canGetReward)
            {
               _loc1_++;
            }
            _loc3_++;
         }
         updateMoney();
         if(_loc1_ == 0)
         {
            updateTree();
         }
      }
      
      public function updateTree() : void
      {
         createTree();
         var _loc2_:String = openNum.substr(0,1);
         var _loc1_:String = openNum.substr(1,1);
         tree.openId(_loc2_);
         tree.openId(_loc2_ + _loc1_);
      }
      
      private function updateMoney() : void
      {
         fightPower.number = UserModelManager.getIns().getCurretPlayerInfo().achievementPoints;
      }
      
      private function removeTree() : void
      {
         if(tree)
         {
            tree.removeEventListener("clickNode",onClickTreeNode);
            tree.dispose();
            tree = null;
         }
         container.removeChildren();
      }
      
      private function createTree() : void
      {
         removeTree();
         myxml = AchieveManager.getIns().xmlData();
         McTreeCellRenderer.setPaddingX = 7;
         McTreeCellRenderer.fontSize = 16;
         McTreeCellRenderer.skinData[1] = getClass("btn1");
         McTreeCellRenderer.skinData[2] = getClass("btn2");
         McTreeCellRenderer.skinData[3] = getClass("hasIcon");
         tree = new Tree();
         tree.isCloseAll = true;
         tree.itemRenderer = McTreeCellRenderer;
         tree.dataProvider = myxml;
         tree.addEventListener("clickNode",onClickTreeNode);
         tree.x = 4;
         tree.y = 0;
         container.addChild(tree);
         tree.openId(openNum);
      }
      
      private function onClickTreeNode(param1:TreeEvent) : void
      {
         var _loc2_:Array = null;
         openNum = String(param1.item.data.id);
         itemmc = param1.target.itemmc;
         labelType = param1.item.data.labelType;
         if(labelType)
         {
            _loc2_ = AchieveManager.getIns().getChildVosByLabelType(labelType);
            createContent(_loc2_);
         }
         else
         {
            openNum += "1";
            tree.openId(openNum);
         }
         if(scrollBar)
         {
            scrollBar.updateButtonBar();
         }
      }
      
      private function createContent(param1:Array) : void
      {
         var _loc3_:int = 0;
         var _loc2_:Item = null;
         removeContent();
         _loc3_ = 0;
         while(_loc3_ < param1.length)
         {
            _loc2_ = new Item(this.moduleName);
            _loc2_.newAddEventListener("event-click",onClick);
            _loc2_.setData(param1[_loc3_]);
            _loc2_.x = 10;
            _loc2_.y += _loc3_ * _loc2_.height;
            container2.addChild(_loc2_);
            _loc3_++;
         }
         if(scrollBar2)
         {
            scrollBar2.updateUp();
         }
      }
      
      private function onClick(param1:MoonEvent) : void
      {
         this.newDispatchEvent("event-click",param1.data);
      }
      
      override public function dispose() : void
      {
         scrollBar.removeFromParent(true);
         scrollBar2.removeFromParent(true);
         scrollBar = scrollBar2 = null;
         removeTree();
         removeContent();
         super.dispose();
      }
   }
}

import com.ywxgame.models.manager.TaskManager;
import com.ywxgame.models.vo.TaskDataVo;
import flash.events.MouseEvent;
import flash.text.TextField;
import models.vo.module.AchievementVo;
import modules.basic.BasicView;
import modules.utils.IconLoad;
import modules.utils.Unify;

class Item extends BasicView
{
   
   private var txtTitle:TextField;
   
   private var txtProgress:TextField;
   
   private var txtNumber:TextField;
   
   private var vo:AchievementVo;
   
   private var taskVo:TaskDataVo;
   
   private var iconLoad:IconLoad;
   
   public var canGetReward:Boolean;
   
   public function Item(param1:String)
   {
      super();
      this.moduleName = param1;
      this.initView();
   }
   
   public function initView() : void
   {
      mainPanel = addMovieClipAt("achieveItem");
      txtTitle = this.createTextField(115,19,200,23,"left",16,16756224,true,6497024);
      txtProgress = this.createTextField(115,47,200,23,"left");
      txtNumber = this.createTextField(361,27,32,33,"center",24,16777215,true,3735618);
      this.addBtnEventByName("btnRreward");
      iconLoad = new IconLoad();
      iconLoad.x = 30;
      iconLoad.y = 9;
      mainPanel.addChild(iconLoad);
   }
   
   public function setData(param1:Object) : void
   {
      vo = param1 as AchievementVo;
      txtTitle.text = vo.name;
      txtProgress.text = vo.describe;
      txtNumber.text = "" + Unify.vo(vo.rewardId,"Reward").count;
      iconLoad.load(iconLoad.getIconUrlByType("achievement",vo.icon));
      this.update();
   }
   
   public function update() : void
   {
      canGetReward = false;
      taskVo = TaskManager.getIns().getAchieveTask(vo.id);
      if(!taskVo)
      {
         this.hide("getIcon");
         this.show("btnRreward");
         this.buttonIsGray(this.getBtn("btnRreward"),true);
         return;
      }
      var _loc1_:Boolean = taskVo.status == 3;
      if(_loc1_)
      {
         this.show("getIcon");
         this.hide("btnRreward");
      }
      else
      {
         this.hide("getIcon");
         this.show("btnRreward");
         canGetReward = taskVo.isCanGetReward;
         this.buttonIsGray(this.getBtn("btnRreward"),!canGetReward);
      }
   }
   
   override protected function onBtnClick(param1:MouseEvent) : void
   {
      this.newDispatchEvent("event-click",vo.id);
   }
   
   override public function dispose() : void
   {
      txtTitle = null;
      txtProgress = null;
      txtNumber = null;
      this.removeBtnEventByName("btnRreward");
      super.dispose();
   }
}
