package com.wdcgame.engine.display
{
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   
   public class MovieButton
   {
      
      private var _mc:MovieClip;
      
      private var _enabled:Boolean;
      
      private var onClickFunc:Function;
      
      public var data:Object;
      
      private var _selected:Boolean;
      
      private var _deleted:Boolean;
      
      private var _isOver:Boolean;
      
      public function MovieButton(param1:MovieClip, param2:Function, param3:Boolean = false)
      {
         super();
         this.onClickFunc = param2;
         this.mc = param1;
         this.mc.gotoAndStop(1);
         this.mc.addEventListener("mouseOver",onMouseOver);
         this.mc.addEventListener("mouseOut",onMouseOut);
         this.mc.addEventListener("click",onClick);
         if(param3)
         {
            this.mc.addEventListener("mouseDown",onD);
            this.mc.addEventListener("mouseUp",onU);
         }
      }
      
      public function get deleted() : Boolean
      {
         return _deleted;
      }
      
      protected function onU(param1:MouseEvent) : void
      {
         if(!_enabled)
         {
            return;
         }
         if(_isOver)
         {
            this.mc.gotoAndStop(1);
         }
         else
         {
            this.mc.gotoAndStop(2);
         }
      }
      
      protected function onD(param1:MouseEvent) : void
      {
         if(!_enabled)
         {
            return;
         }
         this.mc.gotoAndStop(3);
      }
      
      private function onMouseOver(param1:MouseEvent) : void
      {
         this.mc.gotoAndStop(2);
         _isOver = true;
      }
      
      private function onMouseOut(param1:MouseEvent) : void
      {
         if(!_enabled)
         {
            return;
         }
         this.mc.gotoAndStop(1);
         _isOver = false;
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         this.mc.gotoAndStop(3);
         this.onClickFunc.call(null,this.data);
      }
      
      public function set enabled(param1:Boolean) : void
      {
         _enabled = param1;
         if(enabled == false)
         {
            this.mc.mouseEnabled = this.mc.mouseChildren = false;
            try
            {
               this.mc.gotoAndStop("lock");
            }
            catch(error:Error)
            {
            }
         }
         else
         {
            this.mc.mouseChildren = false;
            this.mc.mouseEnabled = true;
            this.mc.gotoAndStop(1);
         }
      }
      
      public function get enabled() : Boolean
      {
         return _enabled;
      }
      
      public function get mc() : MovieClip
      {
         return _mc;
      }
      
      public function set mc(param1:MovieClip) : void
      {
         _mc = param1;
      }
      
      public function Destroy() : void
      {
         this._deleted = true;
         this.enabled = false;
         this.mc.removeEventListener("click",onClick);
         this.mc.removeEventListener("mouseOver",onMouseOver);
         this.mc.removeEventListener("mouseOut",onMouseOut);
         this.mc.removeEventListener("mouseDown",onD);
         this.mc.removeEventListener("mouseUp",onU);
         if(this.mc.parent && this.mc.parent.contains(this.mc))
         {
            this.mc.parent.removeChild(this.mc);
         }
      }
      
      public function set selectd(param1:Boolean) : void
      {
         _selected = true;
         this.mc.gotoAndStop("select");
      }
   }
}

