package modules.garden.view.item
{
   import com.ywxgame.face.IData;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import models.vo.module.GardenLandVo;
   import modules.basic.BasicView;
   import org.moon.event.MoonEvent;
   
   public class OpenPanelView extends BasicView implements IData
   {
      
      protected var btnClose:SimpleButton;
      
      private var items:Array = [];
      
      public var soilIndex:int;
      
      public function OpenPanelView(param1:String)
      {
         this.moduleName = param1;
         super();
      }
      
      override protected function initialization() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Item = null;
         mainPanel = addMovieClip("openPanel");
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
         var _loc3_:int = 0;
         var _loc2_:Item = null;
         var _loc4_:GardenLandVo = param1 as GardenLandVo;
         _loc3_ = 0;
         while(_loc3_ < 2)
         {
            _loc2_ = items[_loc3_];
            _loc2_.setData({
               "vo":_loc4_,
               "index":_loc3_
            });
            _loc3_++;
         }
      }
      
      protected function createBtn() : void
      {
         btnClose = mainPanel["btn_close"];
         btnClose.addEventListener("click",onClose);
      }
      
      protected function onClick(param1:MoonEvent) : void
      {
         var _loc2_:int = Number(param1.data);
         var _loc3_:Object = {
            "type":"active",
            "selectIndex":_loc2_,
            "soilIndex":soilIndex
         };
         this.newDispatchEvent("event-click",_loc3_);
         this.removeFromParent();
      }
      
      protected function onClose(param1:MouseEvent) : void
      {
         this.removeFromParent();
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
import models.vo.module.GardenLandVo;
import modules.basic.BasicView;
import modules.utils.Unify;

class Item extends BasicView implements IData
{
   
   private var vo:GardenLandVo;
   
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
      var e:MouseEvent = param1;
      this.againSure(0,Unify.tip(468,txt.text)).backFunction = (function():*
      {
         var back:Function;
         return back = function():void
         {
            newDispatchEvent("event-click",index);
         };
      })();
   }
   
   public function setData(param1:Object) : void
   {
      vo = param1.vo;
      index = param1.index;
      mainPanel.gotoAndStop(index + 1);
      updateText();
   }
   
   public function updateText() : void
   {
      if(index == 0)
      {
         txt.text = vo.consume_count + "个人贡献值";
      }
      else if(index == 1)
      {
         txt.text = vo.ticket + "点券";
      }
   }
}
