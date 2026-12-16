package modules.starMaze.view
{
   import flash.display.MovieClip;
   import flash.text.TextField;
   import localfix.LocalStarMazeUI;
   import models.vo.module.ItemVoManager;
   import models.vo.module.MazeEventConfigVO;
   import modules.basic.BasicView;
   import modules.utils.Unify;
   import org.moon.TextManager;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McTabBar;
   
   public class StarMazeEventView extends BasicView
   {
      
      protected var data:Object;
      
      protected var tabbar:McTabBar;
      
      protected var txts:Array = [];
      
      protected var mcs:Array = [];
      
      protected var endTxts:Array = [];
      
      protected var txtTitle:TextField;
      
      public function StarMazeEventView()
      {
         super();
      }
      
      override protected function render() : void
      {
         var _loc4_:int = 0;
         var _loc1_:MovieClip = null;
         var _loc3_:TextField = null;
         mainPanel = addMovieClipAt("eventPanel");
         super.render();
         txtTitle = TextManager.createTextMultiline(231,177,455,57,20);
         mainPanel.addChild(txtTitle);
         var _loc2_:Array = [];
         _loc4_ = 1;
         while(_loc4_ <= 4)
         {
            _loc1_ = mainPanel["btn" + _loc4_];
            _loc3_ = this.createTextField(7,3,460,27,"left",20);
            _loc1_.addChild(_loc3_);
            _loc2_.push(_loc1_.name);
            txts.push(_loc3_);
            mcs.push(_loc1_);
            _loc3_.text = _loc4_ + ".这个只是做为测试";
            _loc4_++;
         }
         tabbar = this.getMcTabBar(_loc2_);
         this.update();
      }
      
      public function setData(param1:Object) : void
      {
         this.data = param1;
         this.update();
      }
      
      protected function update() : void
      {
         if(this.data && this.tabbar)
         {
            this.updateData(data.id);
         }
      }
      
      protected function updateData(param1:int) : void
      {
         var _loc3_:int = 0;
         var _loc2_:int = 0;
         tabbar.tabbarIndex = -1;
         var _loc4_:MazeEventConfigVO = ItemVoManager.getIns().getMazeEventById(param1);
         Unify.hide(mcs);
         endTxts.length = 0;
         txtTitle.text = _loc4_.main_text;
         _loc3_ = _loc3_;
         while(_loc3_ < _loc4_.textNum)
         {
            _loc2_ = _loc3_ + 1;
            txts[_loc3_].text = _loc2_ + "." + _loc4_["text_" + _loc2_];
            endTxts.push(_loc4_["end_text_" + _loc2_]);
            mcs[_loc3_].visible = true;
            _loc3_++;
         }
         LocalStarMazeUI.eventOptions(param1,this.txts,this.mcs);
      }
      
      override protected function onTabbarChange(param1:MoonEvent) : void
      {
         var _loc2_:int = tabbar.tabbarIndex;
         if(_loc2_ >= 0)
         {
            this.removeFromParent();
            this.alert(0,endTxts[_loc2_]);
            this.newDispatchEvent("event-click",{"index":_loc2_ + 1});
         }
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

