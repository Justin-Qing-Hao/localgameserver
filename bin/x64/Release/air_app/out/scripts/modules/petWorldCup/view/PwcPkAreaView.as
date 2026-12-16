package modules.petWorldCup.view
{
   import com.ywxgame.models.manager.PwcManager;
   import flash.text.TextField;
   import modules.basic.BasicViewNumPageArrowNoText;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McTabBar;
   
   public class PwcPkAreaView extends BasicViewNumPageArrowNoText
   {
      
      private var tabbar:McTabBar;
      
      private var select:int = 0;
      
      private var layoutView:PwcPKLayout;
      
      private var data:Object;
      
      public function PwcPkAreaView()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("pkAreaPanel");
         super.render();
         select = PwcManager.getIns().myTabbarIndex;
         layoutView = new PwcPKLayout(this.moduleName);
         layoutView.x = 32;
         layoutView.y = 136;
         layoutView.newAddEventListener("event-click",onClick);
         this.addChild(layoutView);
         this.setVosData([]);
      }
      
      protected function onClick(param1:MoonEvent) : void
      {
         param1.data["area"] = select;
         this.newDispatchEvent("event-click",param1.data);
      }
      
      override protected function setVosData(param1:Array) : void
      {
         var _loc5_:int = 0;
         var _loc3_:String = null;
         var _loc4_:TextField = null;
         this.total = 16;
         onePageNum = 8;
         var _loc2_:Array = [];
         _loc5_ = 0;
         while(_loc5_ < onePageNum)
         {
            _loc3_ = "b_" + _loc5_;
            _loc2_.push(_loc3_);
            _loc4_ = this.createTextField(10,4,42,23);
            _loc4_.name = "txt";
            this.getMc(_loc3_).addChild(_loc4_);
            _loc5_++;
         }
         tabbar = this.getMcTabBar(_loc2_);
         tabbar.tabbarIndex = select;
         PwcManager.getIns().selectArea = select;
         this.createMcNumberBar();
         if(select >= onePageNum)
         {
            mcNumberBar.setCurrentPageAndUpdatePage(2);
            this.newDispatchEvent("change",select);
         }
      }
      
      override protected function updateViewer(param1:int) : void
      {
         var _loc6_:int = 0;
         var _loc4_:String = null;
         var _loc5_:TextField = null;
         var _loc2_:int = 0;
         var _loc3_:int = param1 * onePageNum;
         _loc6_ = 0;
         while(_loc6_ < onePageNum)
         {
            _loc4_ = "b_" + _loc6_;
            _loc5_ = this.getMc(_loc4_).getChildByName("txt") as TextField;
            _loc5_.text = int(_loc6_ + 1 + _loc3_) + " 区";
            _loc6_++;
         }
         tabbar.setAllCanSelect();
         if(Math.floor(select / onePageNum) == param1)
         {
            _loc2_ = select - param1 * onePageNum;
            tabbar.setTabbarIndexNoEvent(_loc2_);
         }
      }
      
      override protected function onTabbarChange(param1:MoonEvent) : void
      {
         select = tabbar.tabbarIndex + recordPage * onePageNum;
         PwcManager.getIns().selectArea = select;
         this.newDispatchEvent("change",select);
      }
      
      public function update() : void
      {
         this.newDispatchEvent("change",select);
      }
      
      public function setData(param1:Object) : void
      {
         this.data = param1;
         layoutView.setData(param1);
      }
      
      public function updateItem() : void
      {
         if(this.data)
         {
            layoutView.setData(this.data);
         }
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

