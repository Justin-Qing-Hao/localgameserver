package com.wdcgame.engine.model
{
   import com.wdcgame.tile.model.ObjectVO;
   import com.wdcgame.utils.VoBasic;
   
   public class ScreenRangeConfigVO extends VoBasic
   {
      
      private var _tipLink:String;
      
      private var _screen:int;
      
      private var _name:String;
      
      private var _x:int;
      
      private var _y:int;
      
      private var _widht:int;
      
      private var _height:int;
      
      private var _initDir:int;
      
      private var _passDir:int;
      
      private var _inDir:int;
      
      private var _showTip:Boolean;
      
      private var _fixedHeight:int;
      
      public var objectVo:ObjectVO;
      
      public function ScreenRangeConfigVO(param1:int, param2:String, param3:int, param4:int, param5:int, param6:int, param7:int, param8:int, param9:int)
      {
         super();
         this.wallDirOnPass = param8;
         this.wallDirOnInit = param7;
         this.height = param6;
         this.width = param5;
         this.y = param4;
         this.x = param3;
         this.name = param2;
         this.screen = param1;
         this._inDir = param9;
      }
      
      public function get showTip() : Boolean
      {
         return _showTip;
      }
      
      public function set showTip(param1:Boolean) : void
      {
         _showTip = param1;
      }
      
      public function get wallDirOnIn() : int
      {
         return _inDir;
      }
      
      public function set wallDirOnIn(param1:int) : void
      {
         _inDir = param1;
      }
      
      public function get wallDirOnPass() : int
      {
         return _passDir;
      }
      
      public function set wallDirOnPass(param1:int) : void
      {
         _passDir = param1;
      }
      
      public function get wallDirOnInit() : int
      {
         return _initDir;
      }
      
      public function set wallDirOnInit(param1:int) : void
      {
         _initDir = param1;
      }
      
      public function get height() : int
      {
         return _height;
      }
      
      public function set height(param1:int) : void
      {
         _height = param1;
      }
      
      public function get width() : int
      {
         return _widht;
      }
      
      public function set width(param1:int) : void
      {
         _widht = param1;
      }
      
      public function get y() : int
      {
         return _y;
      }
      
      public function set y(param1:int) : void
      {
         _y = param1;
      }
      
      public function get x() : int
      {
         return _x;
      }
      
      public function set x(param1:int) : void
      {
         _x = param1;
      }
      
      public function get name() : String
      {
         return _name;
      }
      
      public function set name(param1:String) : void
      {
         _name = param1;
      }
      
      public function get screen() : int
      {
         return _screen;
      }
      
      public function set screen(param1:int) : void
      {
         _screen = param1;
      }
      
      public function get tipLink() : String
      {
         return _tipLink;
      }
      
      public function set tipLink(param1:String) : void
      {
         _tipLink = param1;
      }
      
      public function clone() : ScreenRangeConfigVO
      {
         return new ScreenRangeConfigVO(this.screen,this.name,this.x,this.y,this.width,this.height,this._initDir,this._passDir,this._inDir);
      }
      
      override public function toString() : String
      {
         return this.screen + "_x:" + x + ",y:" + y + ",width:" + width + ",height=" + height;
      }
   }
}

