package modules.wishPool.view
{
   import com.wdcgame.frame.ApplicationFacade;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import modules.basic.BasicViewScroll;
   import modules.wishPool.model.WishPoolProxy;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McButton;
   
   public class WPRewardMyself extends BasicViewScroll
   {
      
      protected var items:Array = [];
      
      protected var lists:Array = [];
      
      protected var mcbtn:McButton;
      
      public function WPRewardMyself(param1:String)
      {
         this.moduleName = param1;
         super();
      }
      
      override protected function initialization() : void
      {
         this.mainPanel = this.addMovieClip("rewardMyself");
         this.addBtnEventByName("btn_close");
         createScroll(673,180,406,238);
         mcbtn = this.createMcButton("btnmc");
      }
      
      override protected function init(param1:Event) : void
      {
         if(lists.length == 0)
         {
            lists = WishPoolProxy.myRewardLog;
            this.showList();
            this.scrollBar.setScorllVisible(lists.length > 3);
            this.update();
         }
      }
      
      override protected function onBtnClick(param1:MouseEvent) : void
      {
         this.removeFromParent();
      }
      
      override protected function onMoonHandler(param1:MoonEvent) : void
      {
         var _loc2_:WishPoolProxy = ApplicationFacade.getInstance().retrieveProxy("WishPoolProxy") as WishPoolProxy;
         _loc2_.getReward({});
      }
      
      public function update() : void
      {
         if(!WishPoolProxy.hasMyPrevReward)
         {
            this.removeMcBtnEvent(mcbtn);
            mcbtn.buttonmc.gotoAndStop(4);
         }
      }
      
      private function showList() : void
      {
         var _loc3_:int = 0;
         var _loc2_:Object = null;
         var _loc1_:Item = null;
         this.removeAll();
         this.items.length = 0;
         _loc3_ = 0;
         while(_loc3_ < lists.length)
         {
            _loc2_ = lists[_loc3_];
            _loc1_ = new Item(this.moduleName);
            _loc1_.setData(_loc2_);
            _loc1_.y = this.getPosition(2);
            this.addItem(_loc1_);
            this.items.push(_loc1_);
            _loc3_++;
         }
         this.createMoveMask(300);
      }
      
      override public function dispose() : void
      {
         this.removeBtnEventByName("btn_close");
         super.dispose();
      }
   }
}

import com.ywxgame.face.IData;
import flash.text.TextField;
import models.vo.players.ItemVo;
import modules.basic.BasicView;

class Item extends BasicView implements IData
{
   
   private var txt:TextField;
   
   private var txtName:TextField;
   
   public function Item(param1:String)
   {
      this.moduleName = param1;
      super();
   }
   
   override protected function initialization() : void
   {
      this.mainPanel = this.addMovieClip("listItemMyself");
      txt = this.createTextField(16,42,281,25,"left",18);
      txtName = this.createTextField(16,8,77,33,"left",24,15553536);
      this.propMessage = this.createPropBodyMessage(324,8,1);
   }
   
   public function setData(param1:Object) : void
   {
      txt.htmlText = param1.str;
      txtName.text = param1.name;
      var _loc2_:ItemVo = new ItemVo(param1.id,param1.count);
      this.propMessage.propBodys[0].addPropByItemVo(_loc2_);
      this.addPropBodyEvent(this.propMessage);
   }
}
