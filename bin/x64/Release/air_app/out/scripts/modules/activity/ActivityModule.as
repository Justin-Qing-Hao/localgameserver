package modules.activity
{
   import com.ywxgame.face.IData;
   import modules.BasicModule;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   
   public class ActivityModule extends BasicModule implements IData
   {
      
      private var items:Array = [];
      
      private var lists:Array = [];
      
      public function ActivityModule()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClip("mainPanel");
         this.addChildAt(mainPanel,0);
         super.render();
         onePageNum = 5;
         createItem();
      }
      
      private function createItem() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Item = null;
         _loc2_ = 0;
         while(_loc2_ < onePageNum)
         {
            _loc1_ = new Item(this.moduleName);
            _loc1_.newAddEventListener("event-click",onClick);
            this.addChild(_loc1_);
            items.push(_loc1_);
            _loc2_++;
         }
         Unify.displayRank(items,1,0,2,99,108);
      }
      
      private function onClick(param1:MoonEvent) : void
      {
         Unify.updateItem(items);
         this.newDispatchEvent(param1.type,param1.data);
      }
      
      public function setData(param1:Object) : void
      {
         lists = param1 as Array;
         createNumPageBar(lists.length,200,498);
         if(lists.length == 0)
         {
            addMovieClip("unopened");
         }
      }
      
      override protected function updateViewer(param1:int) : void
      {
         var _loc4_:int = 0;
         var _loc3_:int = 0;
         var _loc2_:Item = null;
         Unify.hide(items);
         _loc4_ = 0;
         while(_loc4_ < items.length)
         {
            _loc3_ = _loc4_ + param1 * onePageNum;
            if(_loc3_ < lists.length)
            {
               _loc2_ = items[_loc4_];
               _loc2_.visible = true;
               _loc2_.setData(lists[_loc3_]);
            }
            _loc4_++;
         }
         if(lists.length > 0)
         {
            items[0].sendMessage();
         }
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

import com.ywxgame.face.IData;
import com.ywxgame.face.IUpdate;
import com.ywxgame.models.manager.ActivityManager;
import flash.display.Sprite;
import models.vo.module.ActivityVo;
import modules.basic.BasicView;
import modules.utils.IconLoad;
import modules.utils.Unify;
import org.moon.event.MoonEvent;
import org.moon.sun.McButton;

class Item extends BasicView implements IData, IUpdate
{
   
   private var iconLoad:IconLoad;
   
   private var mcBtn:McButton;
   
   private var redPoint:Sprite;
   
   public var vo:ActivityVo;
   
   public function Item(param1:String)
   {
      this.moduleName = param1;
      super();
   }
   
   override protected function initialization() : void
   {
      mcBtn = createMcButton(null,null,"btnItem");
      this.addChild(mcBtn.buttonmc);
      iconLoad = new IconLoad();
      mcBtn.buttonmc.container.addChild(iconLoad);
   }
   
   public function setData(param1:Object) : void
   {
      mcBtn.removeEvent();
      mcBtn.isButtonModel = true;
      mcBtn.addEvent();
      vo = param1 as ActivityVo;
      var _loc3_:String = iconLoad.getIconUrlByType("activity",vo.icon);
      var _loc4_:Number = mcBtn.buttonmc.width - 50 >> 1;
      var _loc2_:Number = mcBtn.buttonmc.height - 50 >> 1;
      iconLoad.load(_loc3_,_loc4_,_loc2_);
      checkRedPoint();
   }
   
   private function checkRedPoint() : void
   {
      if(redPoint)
      {
         this.removeChild(redPoint);
         redPoint = null;
      }
      if(vo.id == 230)
      {
         if(ActivityManager.getIns().onlineRedPoint)
         {
            redPoint = Unify.redSprite;
            this.addChild(redPoint);
         }
      }
      else if(vo.id == 355)
      {
         if(ActivityManager.getIns().yaoQingYouLiRedPoint)
         {
            redPoint = Unify.redSprite;
            this.addChild(redPoint);
         }
      }
   }
   
   public function updateItem() : void
   {
      mcBtn.buttonmc.gotoAndStop(1);
      mcBtn.isButtonModel = true;
      mcBtn.addEvent();
   }
   
   override protected function onMoonHandler(param1:MoonEvent) : void
   {
      sendMessage();
   }
   
   public function sendMessage() : void
   {
      this.newDispatchEvent("event-click",vo);
      mcBtn.buttonmc.gotoAndStop(3);
      mcBtn.removeEvent();
      mcBtn.isButtonModel = false;
   }
}
