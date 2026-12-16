package com.wdcgame.wui.components
{
   import flash.display.DisplayObjectContainer;
   import flash.text.TextField;
   
   public class Text extends Component
   {
      
      private var _selected:Boolean;
      
      private var _textField:TextField;
      
      private var _text:String;
      
      public function Text(param1:DisplayObjectContainer = null, param2:Number = 0, param3:Number = 0, param4:String = "")
      {
         this._text = param4;
         super(param1,param2,param3);
      }
      
      override protected function addChildren() : void
      {
         super.addChildren();
         _textField = new TextField();
         _textField.text = _text;
         addChild(_textField);
      }
      
      public function get text() : String
      {
         return _text;
      }
      
      public function set text(param1:String) : void
      {
         _text = param1;
      }
      
      public function get selected() : Boolean
      {
         return _selected;
      }
      
      public function set selected(param1:Boolean) : void
      {
         _selected = param1;
         _textField.selectable = param1;
      }
   }
}

