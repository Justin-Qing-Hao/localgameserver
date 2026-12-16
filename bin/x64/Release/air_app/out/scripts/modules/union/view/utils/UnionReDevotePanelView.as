package modules.union.view.utils
{
   import com.ywxgame.face.IData;
   import com.ywxgame.models.manager.UnionManager;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import models.vo.module.ItemVoManager;
   import models.vo.module.UnionReDevoteVo;
   import modules.basic.BasicView;
   import org.moon.event.MoonEvent;
   
   public class UnionReDevotePanelView extends BasicView implements IData
   {
      
      protected var btnClose:SimpleButton;
      
      private var title:MovieClip;
      
      private var items:Array = [];
      
      protected var txt:TextField;
      
      private var day:int;
      
      public function UnionReDevotePanelView(param1:String)
      {
         this.moduleName = param1;
         super();
      }
      
      override protected function initialization() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Item = null;
         mainPanel = addMovieClip("reDevotePanel");
         title = mainPanel["title"];
         createBtn();
         _loc2_ = 0;
         while(_loc2_ < 2)
         {
            _loc1_ = new Item(mainPanel["item" + (int(_loc2_ + 1))]);
            _loc1_.newAddEventListener("event-click",onClick);
            items.push(_loc1_);
            _loc2_++;
         }
      }
      
      public function setData(param1:Object) : void
      {
         var _loc5_:int = 0;
         var _loc3_:Item = null;
         day = param1.index;
         var _loc2_:int = UnionManager.getIns().myUnionInfo.reDevoteCount + 1;
         var _loc6_:UnionReDevoteVo = ItemVoManager.getIns().getConfigVoById(_loc2_,"UnionReDevote") as UnionReDevoteVo;
         title.gotoAndStop(_loc2_);
         _loc5_ = 0;
         while(_loc5_ < 2)
         {
            _loc3_ = items[_loc5_];
            _loc3_.setData({
               "vo":_loc6_,
               "index":_loc5_
            });
            _loc5_++;
         }
         var _loc4_:Number = Number(_loc6_.item.split(",")[0]);
         if(_loc6_.spirit == 0 && _loc4_ == 0)
         {
            items[1].getMainPanel().x = 385;
            items[0].getMainPanel().visible = false;
         }
      }
      
      protected function createBtn() : void
      {
         btnClose = mainPanel["btnClose"];
         btnClose.addEventListener("click",onClose);
      }
      
      protected function onClick(param1:MoonEvent) : void
      {
         this.newDispatchEvent("event-click",{
            "day":day,
            "type":param1.data
         });
      }
      
      protected function onClose(param1:MouseEvent) : void
      {
         this.removeFromParent();
      }
      
      protected function sendMessage() : void
      {
      }
      
      override public function dispose() : void
      {
         if(btnClose)
         {
            btnClose.removeEventListener("click",onClose);
         }
         super.dispose();
      }
   }
}

import com.ywxgame.face.IData;
import flash.display.MovieClip;
import flash.display.SimpleButton;
import flash.events.MouseEvent;
import flash.text.TextField;
import models.vo.module.ItemVoManager;
import models.vo.module.UnionReDevoteVo;
import modules.basic.BasicView;
import modules.utils.Unify;

class Item extends BasicView implements IData
{
   
   private var vo:UnionReDevoteVo;
   
   private var btn:SimpleButton;
   
   private var txt:TextField;
   
   private var index:int;
   
   public function Item(param1:MovieClip)
   {
      super();
      this.mainPanel = param1;
      btn = mainPanel["btn"];
      btn.addEventListener("click",onClick);
      txt = createTextField(16,115,154,25,"center",16);
      mainPanel.addChild(txt);
   }
   
   private function onClick(param1:MouseEvent) : void
   {
      if(index == 1)
      {
         this.againSure(0,Unify.tip(978,vo.ticket)).backFunction = sendHandler;
      }
      else
      {
         sendHandler();
      }
   }
   
   private function sendHandler() : void
   {
      this.newDispatchEvent("event-click",index);
   }
   
   public function setData(param1:Object) : void
   {
      vo = param1.vo;
      index = param1.index;
      if(index == 0 && vo.spirit == 0)
      {
         index = 2;
      }
      mainPanel.gotoAndStop(index + 1);
      updateText();
   }
   
   public function updateText() : void
   {
      var _loc3_:Array = null;
      var _loc1_:Number = NaN;
      var _loc4_:String = null;
      var _loc2_:String = null;
      if(index == 0)
      {
         txt.text = vo.spirit + "灵魂进行补贡";
      }
      else if(index == 1)
      {
         txt.text = vo.ticket + "点券进行补贡";
      }
      else if(index == 2)
      {
         _loc3_ = vo.item.split(",");
         _loc1_ = Number(_loc3_[0]);
         if(_loc1_ > 0)
         {
            _loc4_ = ItemVoManager.getIns().getPropName(_loc1_);
            _loc2_ = "x" + _loc3_[1];
            txt.text = _loc4_ + _loc2_ + "进行补贡";
         }
      }
   }
}
