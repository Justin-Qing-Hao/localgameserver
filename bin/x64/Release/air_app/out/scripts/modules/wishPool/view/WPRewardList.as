package modules.wishPool.view
{
   import com.ywxgame.models.vo.WishServerVo;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import modules.basic.BasicViewScroll;
   import modules.utils.Unify;
   import modules.wishPool.model.WishPoolProxy;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McButton;
   import org.moon.sun.McTabBar;
   
   public class WPRewardList extends BasicViewScroll
   {
      
      protected var items:Array = [];
      
      protected var allDatas:Array;
      
      protected var lists:Array = [];
      
      protected var tabbar:McTabBar;
      
      public function WPRewardList(param1:String)
      {
         this.moduleName = param1;
         super();
      }
      
      override protected function initialization() : void
      {
         this.mainPanel = this.addMovieClip("rewardList");
         this.addBtnEventByName("btn_close");
         createScroll(740,151,568,340);
      }
      
      override protected function init(param1:Event) : void
      {
         if(tabbar == null)
         {
            this.createTabbar();
         }
      }
      
      private function createTabbar() : void
      {
         var _loc4_:int = 0;
         var _loc3_:WishServerVo = null;
         var _loc2_:MovieClip = null;
         allDatas = WishPoolProxy.prevWorld.concat(WishPoolProxy.prevCamp);
         var _loc1_:Array = [];
         _loc4_ = 0;
         while(_loc4_ < allDatas.length)
         {
            _loc3_ = allDatas[_loc4_];
            _loc2_ = this.addMovieClip("btn_sjx");
            _loc2_.addChild(this.createTitleText(10,3,46,_loc3_.vo.name,0,"center",14,16777011));
            _loc2_.name = "btn" + _loc4_;
            _loc1_.push(_loc2_);
            _loc4_++;
         }
         Unify.displayRank(_loc1_,_loc1_.length,4,0,177,115);
         tabbar = this.getMcTabBar(_loc1_);
         tabbar.tabbarIndex = 0;
      }
      
      override public function getMcTabBar(param1:Array, param2:MovieClip = null) : McTabBar
      {
         var _loc6_:int = 0;
         var _loc4_:MovieClip = null;
         var _loc3_:McButton = null;
         param2 = mainPanel;
         var _loc5_:McTabBar = new McTabBar();
         _loc6_ = 0;
         while(_loc6_ < param1.length)
         {
            _loc4_ = param1[_loc6_];
            _loc3_ = new McButton();
            _loc3_.buttonmc = _loc4_;
            _loc5_.addMcItem(_loc3_);
            _loc6_++;
         }
         _loc5_.newAddEventListener("change",onTabbarChange);
         return _loc5_;
      }
      
      override protected function onBtnClick(param1:MouseEvent) : void
      {
         this.removeFromParent();
      }
      
      override protected function onTabbarChange(param1:MoonEvent) : void
      {
         lists = [allDatas[tabbar.tabbarIndex]];
         showList();
      }
      
      private function showList() : void
      {
         var _loc3_:int = 0;
         var _loc2_:WishServerVo = null;
         var _loc1_:Item = null;
         this.removeAll();
         this.items.length = 0;
         _loc3_ = 0;
         while(_loc3_ < lists.length)
         {
            _loc2_ = lists[_loc3_];
            if(Unify.objLength(_loc2_.rewardUser) > 0)
            {
               _loc1_ = new Item(this.moduleName);
               _loc1_.setData(_loc2_);
               _loc1_.y = this.getPosition();
               this.addItem(_loc1_);
               this.items.push(_loc1_);
            }
            _loc3_++;
         }
         this.createMoveMask(568);
      }
      
      override public function dispose() : void
      {
         this.removeBtnEventByName("btn_close");
         super.dispose();
      }
   }
}

import com.ywxgame.face.IData;
import com.ywxgame.models.vo.WishServerVo;
import flash.display.MovieClip;
import flash.text.TextField;
import models.vo.module.ItemVoManager;
import modules.basic.BasicView;
import modules.utils.Unify;

class Item extends BasicView implements IData
{
   
   private var txt:TextField;
   
   public function Item(param1:String)
   {
      this.moduleName = param1;
      super();
   }
   
   override protected function initialization() : void
   {
      this.mainPanel = this.addMovieClip("listItem");
      txt = this.createTextField(10,7,281,25,"left",18);
   }
   
   public function setData(param1:Object) : void
   {
      var _loc6_:String = null;
      var _loc7_:MovieClip = null;
      var _loc5_:uint = 0;
      trace(param1);
      var _loc10_:WishServerVo = param1 as WishServerVo;
      var _loc4_:String = _loc10_.vo.name;
      var _loc9_:String = ItemVoManager.getIns().getPropName(_loc10_.vo.reward_subType);
      var _loc3_:String = ItemVoManager.getIns().getTipReplaces(544,[_loc4_,_loc9_]);
      txt.htmlText = _loc3_;
      var _loc2_:Array = [];
      for each(var _loc8_:Object in _loc10_.rewardUser)
      {
         _loc6_ = Unify.getSimpleString(_loc8_.name,10,"");
         _loc7_ = this.addMovieClip("listItemChild");
         _loc5_ = uint(_loc6_ == Unify.userName ? 16777215 : 16777062);
         _loc7_.addChild(this.createTitleText(9,5,164,_loc6_,0,"center",16,_loc5_));
         _loc2_.push(_loc7_);
      }
      Unify.displayRank(_loc2_,3,7,6,1,40);
   }
}
