package com.wdcgame.wui.components
{
   import com.wdcgame.engine.display.IDelete;
   import flash.display.DisplayObjectContainer;
   import flash.display.Shape;
   import flash.display.Sprite;
   import flash.events.Event;
   
   public class Component extends Sprite implements IDelete
   {
      
      private var _back:Shape;
      
      private var _deleted:Boolean;
      
      protected var _width:Number = 0;
      
      protected var _height:Number = 0;
      
      public function Component(param1:DisplayObjectContainer = null, param2:Number = 0, param3:Number = 0)
      {
         super();
         SetPostion(param2,param3);
         init();
         if(param1)
         {
            param1.addChild(this);
         }
      }
      
      protected function init() : void
      {
         addChildren();
         invalidate();
      }
      
      protected function addChildren() : void
      {
         if(!_back)
         {
            _back = new Shape();
            addChild(_back);
         }
         drawChildren();
      }
      
      private function drawChildren() : void
      {
         _back.graphics.clear();
         _back.graphics.beginFill(13421772,1);
         _back.graphics.drawRect(0,0,_width,_height);
         _back.graphics.endFill();
      }
      
      protected function invalidate() : void
      {
         addEventListener("enterFrame",onInvalidate);
      }
      
      protected function onInvalidate(param1:Event) : void
      {
         removeEventListener("enterFrame",onInvalidate);
         draw();
      }
      
      protected function draw() : void
      {
      }
      
      public function SetPostion(param1:Number, param2:Number) : void
      {
         x = param1;
         y = param2;
      }
      
      public function setSize(param1:Number, param2:Number) : void
      {
         _width = param1;
         _height = param2;
         dispatchEvent(new Event("resize"));
         drawChildren();
      }
      
      public function Destroy() : void
      {
         if(_deleted)
         {
            return;
         }
         if(_back)
         {
            _back.graphics.clear();
         }
         _back = null;
         this.removeChildren();
         if(parent && parent.contains(this))
         {
            this.parent.removeChild(this);
         }
         _deleted = true;
         onDestroy();
      }
      
      public function get Deleted() : Boolean
      {
         return _deleted;
      }
      
      protected function onDestroy() : void
      {
      }
   }
}

