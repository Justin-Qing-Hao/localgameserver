package modules.freeMaze.view
{
   import flash.text.TextField;
   import models.vo.module.FreeMazeCommon;
   import modules.basic.BasicViewScroll;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McButton;
   
   public class FMSkinView extends BasicViewScroll
   {
      
      private var total:int;
      
      private var items:Array = [];
      
      private var btns:Array = [];
      
      public function FMSkinView()
      {
         super();
      }
      
      override protected function render() : void
      {
         var _loc8_:int = 0;
         var _loc5_:Item = null;
         var _loc4_:String = null;
         var _loc1_:McButton = null;
         var _loc7_:TextField = null;
         mainPanel = addMovieClipAt("skinPanel");
         super.render();
         this.createScroll(880,50,840,490);
         total = FreeMazeCommon.skinTotal;
         _loc8_ = 0;
         while(_loc8_ < total)
         {
            _loc5_ = new Item(this.moduleName);
            _loc5_.setData(_loc8_);
            _loc5_.getMainPanel().y = this.getPosition(0);
            items.push(_loc5_);
            this.addItem(_loc5_.getMainPanel());
            _loc8_++;
         }
         var _loc3_:Array = FreeMazeCommon.skinLabel.split(";");
         _loc3_.unshift("原始");
         var _loc2_:Array = [];
         var _loc6_:int = int(_loc3_.length);
         _loc8_ = 0;
         while(_loc8_ < _loc6_)
         {
            _loc4_ = _loc3_[_loc8_];
            if(_loc4_ != "道具")
            {
               _loc1_ = this.createMcButton(null,null,"btn_skin");
               _loc7_ = this.createTitleText(0,3,81,"全选" + _loc4_,0,"center",16);
               _loc1_.buttonmc.addChild(_loc7_);
               _loc1_.name = String(_loc8_);
               _loc2_.push(_loc1_.buttonmc);
               btns.push(_loc1_);
            }
            _loc8_++;
         }
         Unify.displayRank(_loc2_,_loc6_,20,0,49,550);
      }
      
      override protected function onMoonHandler(param1:MoonEvent) : void
      {
         var _loc2_:McButton = param1.currentTarget as McButton;
         for each(var _loc3_:Item in items)
         {
            _loc3_.allSelect(int(_loc2_.name));
         }
      }
      
      public function updata() : void
      {
         if(items)
         {
            for each(var _loc1_:Item in items)
            {
               _loc1_.update();
            }
         }
      }
   }
}

import flash.display.MovieClip;
import flash.display.Sprite;
import flash.text.TextField;
import models.vo.module.FreeMazeCommon;
import models.vo.module.FreeMazeShopVo;
import modules.basic.BasicView;
import modules.freeMaze.model.FMProxy;
import modules.freeMaze.model.SkinDataManager;
import modules.utils.IconLoad;
import modules.utils.Unify;
import org.moon.event.MoonEvent;
import org.moon.sun.McButton;
import org.moon.sun.McTabBar;

class Item extends BasicView
{
   
   protected var container:MovieClip;
   
   protected var index:int;
   
   protected var total:int;
   
   protected var tabbar:McTabBar;
   
   protected var itemId:int;
   
   protected var btnmcs:Array = [];
   
   public function Item(param1:*)
   {
      this.moduleName = param1;
      super();
   }
   
   override protected function initialization() : void
   {
      this.mainPanel = this.addMovieClip("skinItem");
      this.total = FreeMazeCommon.skinLabel.split(";").length;
   }
   
   public function setData(param1:Object) : void
   {
      var _loc4_:int = 0;
      var _loc3_:MovieClip = null;
      var _loc2_:Sprite = null;
      index = Number(param1);
      _loc4_ = 0;
      while(_loc4_ <= total)
      {
         if(_loc4_ != 4)
         {
            _loc3_ = this.getMovieClip("iconBg");
            _loc2_ = new Sprite();
            _loc2_.name = "container";
            _loc3_.addChild(_loc2_);
            this.mainPanel.addChild(_loc3_);
            btnmcs.push(_loc3_);
         }
         _loc4_++;
      }
      Unify.displayRank(btnmcs,btnmcs.length,4,4,3,3);
      this.tabbar = this.getArrayMcTabBar(btnmcs);
      this.update();
   }
   
   private function updateData() : void
   {
      var _loc6_:int = 0;
      var _loc3_:MovieClip = null;
      var _loc2_:Sprite = null;
      var _loc5_:FreeMazeShopVo = null;
      var _loc1_:IconLoad = null;
      var _loc4_:TextField = null;
      _loc6_ = 0;
      while(_loc6_ <= total)
      {
         if(_loc6_ != 4)
         {
            _loc3_ = btnmcs[_loc6_];
            _loc2_ = _loc3_.getChildByName("container") as Sprite;
            _loc5_ = SkinDataManager.getIns().getVo(_loc6_,index);
            if(_loc5_.isOpen == 1)
            {
               _loc1_ = new IconLoad();
               _loc2_.removeChildren();
               _loc1_.x = _loc1_.y = 5;
               _loc1_.load(_loc1_.getIconUrlByType("freeMaze/shop",_loc5_.icon));
               _loc2_.addChild(_loc1_);
               _loc3_.name = _loc5_.id;
               if(_loc6_ > 0 && FMProxy.myInfoVo.hasSkin(_loc5_.id) == false)
               {
                  this.imageIsGray(_loc1_,true);
                  _loc4_ = this.createTitleText(5,5,100,"未拥有",0,"left",16,16777215,true);
                  _loc2_.addChild(_loc4_);
                  _loc3_.name = "-1";
               }
            }
            else
            {
               _loc4_ = this.createTitleText(0,40,100,"未开放",0,"center",16,16777215,true);
               _loc2_.addChild(_loc4_);
               _loc3_.name = "-2";
            }
         }
         _loc6_++;
      }
      itemId = _loc5_.id.split("_")[1];
   }
   
   override protected function onTabbarChange(param1:MoonEvent) : void
   {
      var _loc2_:int = int(tabbar.tabbarIndex);
      var _loc3_:McButton = this.tabbar.getMcButtonByIndex(_loc2_);
      if(_loc3_.buttonmc.name == "-1")
      {
         this.alert(0,"你还未购买此皮肤");
         tabbar.tabbarIndex = 0;
      }
      else if(_loc3_.buttonmc.name == "-2")
      {
         this.alert(0,"此皮肤未开放");
         tabbar.tabbarIndex = 0;
      }
      else
      {
         SkinDataManager.getIns().setSelectSkin(itemId,_loc2_);
      }
   }
   
   public function update() : void
   {
      this.updateData();
      if(this.tabbar)
      {
         this.tabbar.tabbarIndex = SkinDataManager.getIns().getSelectSkin(itemId);
      }
   }
   
   public function allSelect(param1:int) : void
   {
      var _loc2_:McButton = this.tabbar.getMcButtonByIndex(param1);
      var _loc3_:String = _loc2_.buttonmc.name;
      if(_loc3_ != "-1" && _loc3_ != "-2")
      {
         tabbar.tabbarIndex = param1;
         SkinDataManager.getIns().setSelectSkin(itemId,param1);
      }
   }
}
