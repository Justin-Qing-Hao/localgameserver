package com.wdcgame.wui.components
{
   import com.wdcgame.events.MyEvent;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.events.MouseEvent;
   
   public class Button extends Component
   {
      
      public var data:Object;
      
      private var _clickFunc:Function;
      
      private var _skin:MovieClip;
      
      private var _over:Boolean;
      
      private var _mouseDown:Boolean;
      
      private var _enabled:Boolean = true;
      
      public function Button(param1:Function, param2:DisplayObjectContainer = null, param3:Number = 0, param4:Number = 0, param5:String = "按纽")
      {
         var _loc6_:Text = null;
         super(param2,param3,param4);
         this._clickFunc = param1;
         if(param5 != "")
         {
            _loc6_ = new Text(this,0,0,param5);
            _loc6_.selected = false;
            _loc6_.setSize(100,40);
            _loc6_.mouseEnabled = _loc6_.mouseChildren = false;
         }
         buttonMode = true;
         addEventListener("click",onClick);
         addEventListener("mouseOver",onMouseOver);
         addEventListener("mouseOut",onMouseOut);
         addEventListener("mouseDown",onMouseDown);
         if(!stage)
         {
            addEventListener("addedToStage",onAddtoStage);
         }
         else
         {
            onAddtoStage(null);
         }
      }
      
      private function onAddtoStage(param1:Event) : void
      {
         removeEventListener("addedToStage",onAddtoStage);
         stage.addEventListener("mouseUp",onMouseUp);
      }
      
      private function onMouseUp(param1:MouseEvent) : void
      {
         if(!_enabled)
         {
            return;
         }
         if(_mouseDown)
         {
            _mouseDown = false;
            if(_skin)
            {
               if(_over)
               {
                  _skin.gotoAndStop("over");
               }
               else
               {
                  _skin.gotoAndStop("out");
               }
            }
         }
      }
      
      private function onMouseDown(param1:MouseEvent) : void
      {
         if(!_enabled)
         {
            return;
         }
         _mouseDown = true;
         if(_skin)
         {
            _skin.gotoAndStop("down");
         }
      }
      
      public function SetSkinMc(param1:MovieClip) : void
      {
         _skin = param1;
         _skin.gotoAndStop("up");
         addChild(_skin);
      }
      
      public function SetEnabled(param1:Boolean) : void
      {
         _enabled = param1;
         this.mouseEnabled = param1;
         if(_skin)
         {
            if(!param1)
            {
               _skin.gotoAndStop("disabled");
               this.buttonMode = false;
            }
            else
            {
               this.buttonMode = true;
               _skin.gotoAndStop("up");
            }
         }
      }
      
      private function onMouseOver(param1:MouseEvent) : void
      {
         if(!_enabled)
         {
            return;
         }
         _over = true;
         if(_skin && _mouseDown == false)
         {
            _skin.gotoAndStop("over");
            dispatchEvent(new MyEvent("overa"));
         }
      }
      
      private function onMouseOut(param1:MouseEvent) : void
      {
         if(!_enabled)
         {
            return;
         }
         _over = false;
         if(_skin && _mouseDown == false)
         {
            _skin.gotoAndStop("out");
         }
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         if(!_enabled)
         {
            return;
         }
         this._clickFunc.call(null,this);
         dispatchEvent(new MyEvent("clicka"));
      }
      
      override public function Destroy() : void
      {
         super.Destroy();
      }
      
      override protected function onDestroy() : void
      {
         super.onDestroy();
         removeEventListener("click",onClick);
         removeEventListener("mouseOver",onMouseOver);
         removeEventListener("mouseOut",onMouseOut);
         removeEventListener("mouseDown",onMouseDown);
         stage.removeEventListener("mouseUp",onMouseUp);
      }
      
      public function get enabled() : Boolean
      {
         return _enabled;
      }
   }
}

