package com.ywxgame.models.manager
{
   import com.wdcgame.utils.Singleton;
   import flash.display.DisplayObject;
   import flash.display.Sprite;
   import flash.display.Stage;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import models.vo.module.ItemVoManager;
   import org.moon.TipsManager;
   
   public class TipsStageMove extends Singleton
   {
      
      private var data:Object = {};
      
      private var stage:Stage;
      
      private var view:Sprite;
      
      private var viewTip:Sprite;
      
      public function TipsStageMove()
      {
         super();
      }
      
      public static function getIns() : TipsStageMove
      {
         return Singleton.getIns(TipsStageMove);
      }
      
      public function initStageMoveEvent(param1:Sprite, param2:Stage) : void
      {
         this.view = param1;
         this.stage = param2;
         param2.addEventListener("mouseMove",onMove);
      }
      
      private function onMove(param1:MouseEvent) : void
      {
         var _loc4_:Object = null;
         var _loc3_:Rectangle = null;
         for(var _loc2_:String in data)
         {
            _loc4_ = data[_loc2_];
            _loc3_ = _loc4_.rect;
            viewTip = _loc4_.viewTip;
            if(this.view.parent)
            {
               if(_loc3_.containsPoint(new Point(view.mouseX,view.mouseY)))
               {
                  this.view.addChild(viewTip);
                  viewTip.x = view.mouseX + 15;
                  viewTip.y = view.mouseY + 15;
                  if(viewTip.x + viewTip.width > 940)
                  {
                     viewTip.x = view.mouseX - viewTip.width - 5;
                  }
                  if(viewTip.y + viewTip.height > 590)
                  {
                     viewTip.y = view.mouseY - viewTip.height;
                  }
               }
               else if(this.view.contains(viewTip))
               {
                  this.view.removeChild(viewTip);
               }
            }
         }
      }
      
      public function removeTips() : void
      {
         if(viewTip && this.view.contains(viewTip))
         {
            this.view.removeChild(viewTip);
         }
      }
      
      public function getDisplayRect(param1:DisplayObject) : Rectangle
      {
         return new Rectangle(param1.x,param1.y,param1.width,param1.height);
      }
      
      public function addEvent(param1:Rectangle, param2:int, param3:int = 0, param4:String = "") : void
      {
         var _loc5_:String = null;
         if(param3 > 0)
         {
            _loc5_ = ItemVoManager.getIns().getTipsContentById(param3);
         }
         else
         {
            _loc5_ = param4;
         }
         var _loc6_:Sprite = TipsManager.getIns().getshowSimple(_loc5_);
         data[param2] = {
            "rect":param1,
            "viewTip":_loc6_
         };
      }
      
      public function removeEvent(param1:int) : void
      {
         delete data[param1];
      }
      
      public function removeAllEvent() : void
      {
         var _loc2_:Object = null;
         for(var _loc1_:String in data)
         {
            _loc2_ = data[_loc1_];
            viewTip = _loc2_.viewTip;
            removeTips();
            delete data[_loc1_];
         }
      }
      
      public function dispose() : void
      {
         if(stage)
         {
            stage.removeEventListener("mouseMove",onMove);
         }
         removeAllEvent();
      }
   }
}

