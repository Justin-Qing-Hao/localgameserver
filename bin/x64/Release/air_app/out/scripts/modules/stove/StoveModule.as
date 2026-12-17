package modules.stove
{
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import models.vo.module.ComposeVo;
   import modules.BasicModule;
   import modules.stove.model.StoveProxy;
   import modules.utils.CreateComponent;
   import modules.utils.Unify;
   import org.moon.ScrollBar;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McTabBar;
   import org.moon.sun.McTreeCellRenderer;
   import org.moon.tree.Tree;
   import org.moon.tree.TreeEvent;
   
   public class StoveModule extends BasicModule
   {
      
      private var tabbar:McTabBar;
      
      private var datas:Array;
      
      private var tree:Tree;
      
      private var container:Sprite;
      
      protected var scrollBar:ScrollBar;
      
      private var itemmc:MovieClip;
      
      private var openNum:String = "1";
      
      private var prevIndex:int = 0;
      
      private var myxml:XML;
      
      public function StoveModule()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClip("mainPanel");
         this.addChildAt(mainPanel,0);
         super.render();
         container = new Sprite();
         container.x = 27;
         container.y = 110;
         this.addChild(container);
         createScroll(145,106,120,480);
         tabbar = getMcTabBar(["btn1","btn2","btn3","btn4","btn5"],mainPanel);
         tabbar.tabbarIndex = 0;
         checkTabbar();
      }
      
      private function checkTabbar() : void
      {
         var _loc6_:int = 0;
         var _loc3_:int = 0;
         var _loc2_:Array = [];
         _loc6_ = 1;
         while(_loc6_ <= 5)
         {
            if(mainPanel["btn" + _loc6_]) mainPanel["btn" + _loc6_].visible = false;
            _loc6_++;
         }
         var _loc1_:Array = StoveProxy.getLabels();
         _loc6_ = 0;
         while(_loc6_ < _loc1_.length)
         {
            _loc3_ = 1;
            while(_loc3_ <= 5)
            {
               if(_loc1_[_loc6_] == _loc3_ && mainPanel["btn" + _loc3_])
               {
                  _loc2_.push(mainPanel["btn" + _loc3_]);
               }
               _loc3_++;
            }
            _loc6_++;
         }
         var _loc5_:int = int(mainPanel["btn1"].x);
         var _loc4_:int = int(mainPanel["btn1"].y);
         Unify.displayRank(_loc2_,_loc2_.length,3,0,_loc5_,_loc4_);
         Unify.show(_loc2_);
      }
      
      override protected function onTabbarChange(param1:MoonEvent) : void
      {
         openNum = "1";
         StoveProxy.type = tabbar.tabbarIndex;
         datas = StoveProxy.current;
         Unify.arraySortByParam(datas,"id");
         createTree();
         this.hide("btn_xf");
         if(tabbar.tabbarIndex == 2)
         {
            this.show("btn_xf");
         }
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
         if(!datas.length || !StoveProxy.composeLevelIsEnough(datas[0]))
         {
            if(int(tabbar.tabbarIndex + 1) == 3)
            {
               alert(274);
            }
            else if(datas.length)
            {
               alert(0,"炼制境界需达到" + datas[0].composeLevel + "重");
            }
            if(tabbar.tabbarIndex != prevIndex) tabbar.tabbarIndex = prevIndex;
            return;
         }
         removeTree();
         prevIndex = tabbar.tabbarIndex;
         myxml = StoveProxy.xmlData();
         McTreeCellRenderer.setPaddingX = -4;
         McTreeCellRenderer.fontSize = 18;
         McTreeCellRenderer.skinData[1] = getClass("btn1");
         McTreeCellRenderer.skinData[2] = getClass("btn2");
         McTreeCellRenderer.skinData[3] = getClass("hasIcon");
         tree = new Tree();
         tree.isCloseAll = true;
         tree.itemRenderer = McTreeCellRenderer;
         tree.treeWidth = 120;
         tree.dataProvider = myxml;
         tree.addEventListener("clickNode",onClickTreeNode);
         tree.x = 2;
         container.addChild(tree);
         tree.openId(openNum);
      }
      
      private function onClickTreeNode(param1:TreeEvent) : void
      {
         openNum = String(param1.item.data.id);
         itemmc = param1.target.itemmc;
         if(param1.item.data.itemId)
         {
            this.newDispatchEvent("event-click",{"id":param1.item.data.itemId});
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
      
      public function updateTree() : void
      {
         createTree();
         var _loc2_:String = openNum.substr(0,1);
         var _loc1_:String = openNum.substr(1,2);
         if(openNum.length == 3 && openNum.substr(1,1) == "0")
         {
            _loc2_ = openNum.substr(0,2);
            _loc1_ = openNum.substr(2,1);
         }
         tree.openId(_loc2_);
         tree.openId(_loc2_ + _loc1_);
      }
      
      public function openTree(param1:String) : void
      {
         var _loc4_:int = 0;
         var _loc3_:ComposeVo = null;
         var _loc6_:XMLList = myxml.children();
         var _loc2_:XMLList = _loc6_.child("node");
         var _loc5_:String = "-1";
         _loc4_ = 0;
         while(_loc4_ < _loc2_.length())
         {
            if(_loc6_.child("node")[_loc4_].@itemId == param1)
            {
               _loc5_ = _loc6_.child("node")[_loc4_].@id;
            }
            _loc4_++;
         }
         if(_loc5_ != "-1")
         {
            createTree();
            tree.openId(_loc5_.substr(0,1));
            tree.openId(_loc5_);
         }
         else
         {
            _loc3_ = Unify.vo(param1,"Compose") as ComposeVo;
            alert(_loc3_.tipsId);
         }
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
      
      override public function addItem(param1:DisplayObject) : void
      {
         container.addChild(param1);
      }
      
      protected function createBg() : void
      {
         var _loc1_:Sprite = new Sprite();
         _loc1_.graphics.beginFill(0,0);
         _loc1_.graphics.drawRect(0,0,container.width,container.height);
         container.addChildAt(_loc1_,0);
      }
      
      protected function createMoveMask(param1:int) : void
      {
         var _loc2_:Sprite = new Sprite();
         _loc2_.graphics.beginFill(0,0);
         _loc2_.graphics.drawRect(0,0,param1,container.height);
         container.addChild(_loc2_);
      }
      
      override public function dispose() : void
      {
         removeTree();
         if(scrollBar)
         {
            scrollBar.removeFromParent(true);
            scrollBar = null;
         }
         super.dispose();
      }
   }
}

