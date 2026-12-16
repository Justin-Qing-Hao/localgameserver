package modules.tongtianRiver.view
{
   import com.ywxgame.models.manager.TTRManager;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.utils.Timer;
   import models.GameData;
   import modules.basic.BasicView;
   import modules.utils.Unify;
   import org.moon.TipsManager;
   
   public class TTRShipView extends BasicView
   {
      
      protected var items:Array = [];
      
      protected var timer:Timer;
      
      protected var river:MovieClip;
      
      protected var tip:TTRTip;
      
      public function TTRShipView()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("shipPanel");
         super.render();
         this.y = 90;
         this.river = this.getMc("river");
         this.river.alpha = 0;
         tip = new TTRTip(this.moduleName);
      }
      
      override protected function setInitDataUpdate(param1:Object) : void
      {
         this.createItem();
         this.removeTimer();
         timer = new Timer(100);
         timer.addEventListener("timer",onLoop);
         timer.start();
         this.onLoop(null);
      }
      
      protected function removeItem() : void
      {
         items.forEach(function(param1:Item, param2:*, param3:*):void
         {
            param1.removeFromParent(true);
            param1.removeEventListener("click",onClick);
            param1.removeEventListener("mouseOver",onOver);
         });
         items.length = 0;
      }
      
      protected function createItem() : void
      {
         var _loc3_:int = 0;
         var _loc2_:Item = null;
         var _loc1_:Number = NaN;
         this.removeItem();
         var _loc4_:Array = TTRManager.getIns().allShips;
         _loc3_ = 0;
         while(_loc3_ < _loc4_.length)
         {
            _loc2_ = new Item(this.moduleName);
            _loc2_.buttonMode = true;
            _loc2_.addEventListener("click",onClick);
            _loc2_.addEventListener("mouseOver",onOver);
            _loc2_.addEventListener("mouseOut",onOut);
            _loc2_.setData(_loc4_[_loc3_]);
            mainPanel.addChild(_loc2_);
            this.items.push(_loc2_);
            _loc3_++;
         }
         if(items.length > 0)
         {
            _loc1_ = river.height / items.length - _loc2_.height;
            Unify.displayRank(items,1,0,_loc1_,0,10);
         }
      }
      
      protected function onClick(param1:MouseEvent) : void
      {
         var e:MouseEvent = param1;
         var item:Item = e.currentTarget as Item;
         if(Unify.uidIsMySelf(item.shipVo.uid))
         {
            return;
         }
         if(item.shipVo.isFirstArea)
         {
            alert(640);
            return;
         }
         if(item.shipVo.isThirdArea)
         {
            alert(641);
            return;
         }
         if(item.shipVo.isRobMax)
         {
            alert(643);
            return;
         }
         if(item.shipVo.robEvents)
         {
            againSure(0,Unify.tip(634,item.shipVo.userDataVo.name)).backFunction = function():void
            {
               newDispatchEvent("event-click",{"targetId":item.shipVo.uid});
            };
         }
      }
      
      protected function onOver(param1:MouseEvent) : void
      {
         var _loc2_:Item = param1.currentTarget as Item;
         Unify.addGlowFilter(_loc2_,16711680);
         tip.setData(_loc2_.shipVo);
         TipsManager.getIns().showSimpleCustom(tip,_loc2_);
      }
      
      protected function onOut(param1:MouseEvent) : void
      {
         var _loc2_:Item = param1.currentTarget as Item;
         _loc2_.filters = null;
      }
      
      protected function onLoop(param1:Event) : void
      {
         var _loc3_:int = 0;
         var _loc2_:Item = null;
         _loc3_ = 0;
         while(_loc3_ < items.length)
         {
            _loc2_ = this.items[_loc3_];
            _loc2_.x = _loc2_.remainTime * GameData.STAGE_WIDTH;
            _loc3_++;
         }
      }
      
      protected function removeTimer() : void
      {
         if(timer)
         {
            timer.removeEventListener("timer",onLoop);
            timer = null;
         }
      }
      
      override public function dispose() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Item = null;
         super.dispose();
         if(timer)
         {
            this.removeTimer();
            _loc2_ = 0;
            while(_loc2_ < items.length)
            {
               _loc1_ = items[_loc2_];
               _loc1_.removeEventListener("click",onClick);
               _loc1_.removeEventListener("mouseOver",onOver);
               _loc1_.removeEventListener("mouseOut",onOut);
               _loc1_.removeFromParent(true);
               _loc1_ = null;
               _loc2_++;
            }
            items = null;
         }
      }
   }
}

import com.ywxgame.models.vo.tongtianRiver.TTRShipVo;
import models.GameData;
import modules.basic.BasicView;
import modules.utils.Unify;

class Item extends BasicView
{
   
   private var startTime:Number = 0;
   
   private var endTime:Number = 0;
   
   private var totalTime:Number = 0;
   
   public var shipVo:TTRShipVo;
   
   public function Item(param1:String)
   {
      super();
      this.moduleName = param1;
   }
   
   override protected function render() : void
   {
      mainPanel = addMovieClipAt("ship");
      mainPanel.gotoAndStop(shipVo.shipSkin);
      if(Unify.uidIsMySelf(shipVo.uid))
      {
         Unify.addGlowFilter(mainPanel);
      }
   }
   
   public function get remainTime() : Number
   {
      startTime += 100;
      return startTime / totalTime;
   }
   
   public function setData(param1:Object) : void
   {
      shipVo = param1 as TTRShipVo;
      var _loc2_:Number = GameData.serverTime;
      endTime = shipVo.endTime - _loc2_;
      totalTime = shipVo.escortTime * 1000;
      startTime = totalTime - endTime;
   }
}
