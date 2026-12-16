package modules.timeBoat
{
   import models.vo.module.ActivityVo;
   import models.vo.module.ItemVoManager;
   import modules.BasicModule;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   
   public class TimeBoatModule extends BasicModule
   {
      
      private var items:Array = [];
      
      public function TimeBoatModule()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClip("mainPanel");
         this.addChildAt(mainPanel,0);
         super.render();
         createItem();
      }
      
      private function createItem() : void
      {
         var _loc6_:int = 0;
         var _loc3_:Item = null;
         var _loc5_:ActivityVo = null;
         var _loc4_:Object = null;
         _loc6_ = 0;
         while(_loc6_ < 8)
         {
            _loc3_ = new Item(this.moduleName);
            _loc3_.newAddEventListener("event-click",onClick);
            this.addChild(_loc3_);
            items.push(_loc3_);
            _loc6_++;
         }
         Unify.displayRank(items,4,20,9,230,232);
         var _loc1_:Array = list;
         var _loc2_:int = int(_loc1_.length);
         _loc6_ = 0;
         while(_loc6_ < _loc2_)
         {
            _loc5_ = _loc1_[_loc6_];
            _loc4_ = {
               "name":_loc5_.btnName,
               "url":_loc5_.icon,
               "tipId":_loc5_.helpIcon
            };
            _loc3_ = items[_loc6_];
            _loc3_.setData(_loc4_);
            _loc6_++;
         }
      }
      
      private function get list() : Array
      {
         var _loc3_:Object = null;
         var _loc4_:ActivityVo = null;
         var _loc2_:Array = [];
         var _loc1_:Object = ItemVoManager.getIns().getConfigData("Activity");
         for(var _loc5_:String in _loc1_)
         {
            _loc3_ = _loc1_[_loc5_];
            _loc4_ = new ActivityVo();
            _loc4_.buildFromObject(_loc3_);
            if(_loc4_.showLocation(4) && _loc4_.openTime)
            {
               _loc2_.push(_loc4_);
            }
         }
         Unify.arraySortByParam(_loc2_,"order");
         return _loc2_;
      }
      
      private function onClick(param1:MoonEvent) : void
      {
         trace(param1.data.name);
         this.newDispatchEvent("event-click",param1.data);
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

import com.ywxgame.face.IData;
import flash.display.MovieClip;
import flash.events.MouseEvent;
import modules.basic.BasicView;
import modules.utils.IconLoad;
import org.moon.TipsManager;
import org.moon.basic.BasicButton;
import org.moon.event.MoonEvent;

class Item extends BasicView implements IData
{
   
   private var mcName:MovieClip;
   
   private var mcBtn:BasicButton;
   
   private var data:Object;
   
   public function Item(param1:String)
   {
      this.moduleName = param1;
      super();
   }
   
   override protected function initialization() : void
   {
      mainPanel = addMovieClip("mainItem");
      mcName = mainPanel["mcName"];
      mcName.stop();
   }
   
   public function setData(param1:Object) : void
   {
      this.data = param1;
      var _loc3_:IconLoad = new IconLoad();
      _loc3_.load(_loc3_.getIconUrlByType("timeEnergy",param1.url));
      var _loc4_:MovieClip = this.getMovieClip("light");
      var _loc2_:IconLoad = new IconLoad();
      _loc2_.load(_loc3_.getIconUrlByType("timeEnergy",param1.url));
      _loc4_.addChildAt(_loc2_,0);
      mcBtn = new BasicButton();
      mcBtn.setSkin("button-up",_loc3_);
      mcBtn.setSkin("button-over",_loc4_);
      mcBtn.setSkin("button-down",_loc4_);
      mcBtn.x = 13;
      mcBtn.y = 12;
      mcBtn.addEvent();
      mcBtn.isButtonModel = true;
      mcBtn.newAddEventListener("event-down",onMoonHandler);
      mcBtn.addEventListener("mouseOver",onTips);
      this.addChild(mcBtn);
      mcName.visible = false;
   }
   
   override protected function onMoonHandler(param1:MoonEvent) : void
   {
      this.newDispatchEvent("event-click",data);
   }
   
   protected function onTips(param1:MouseEvent) : void
   {
      TipsManager.getIns().showSimpleById(data.tipId,mcBtn);
   }
   
   override public function dispose() : void
   {
      if(mcBtn)
      {
         mcBtn.newAddEventListener("event-down",onMoonHandler);
         mcBtn.removeEventListener("mouseOver",onTips);
         mcBtn.removeFromParent(true);
         mcBtn = null;
      }
      super.dispose();
   }
}
