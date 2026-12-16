package modules.abc
{
   import flash.display.Sprite;
   import flash.geom.Rectangle;
   import flash.text.TextField;
   import org.moon.TextManager;
   
   public class TextName extends Sprite
   {
      
      private var txt:TextField;
      
      private var _text:String;
      
      private var _number:int = 7;
      
      private var _min:int = 13;
      
      private var _yoff:uint = 2;
      
      private var auto:String;
      
      private var color:uint;
      
      private var isGlowFilter:Boolean;
      
      private var rect:Rectangle;
      
      public function TextName(param1:int, param2:int, param3:int, param4:int, param5:int = 14, param6:String = "center", param7:uint = 6233605, param8:Boolean = false)
      {
         super();
         this.auto = param6;
         this.color = param7;
         this.isGlowFilter = param8;
         rect = new Rectangle(param1,param2,param3,param4);
         createText(param1,param2,param3,param4,param5,param6,param7,param8);
      }
      
      public function get yoff() : uint
      {
         return _yoff;
      }
      
      public function set yoff(param1:uint) : void
      {
         _yoff = param1;
      }
      
      private function createText(param1:int, param2:int, param3:int, param4:int, param5:int = 14, param6:String = "center", param7:uint = 6233605, param8:Boolean = false) : void
      {
         if(txt)
         {
            this.removeChild(txt);
            txt = null;
         }
         txt = TextManager.createTextField(param1,param2,param3,param4,param6,param5,param7,param8);
         this.addChild(txt);
      }
      
      public function get min() : int
      {
         return _min;
      }
      
      public function set min(param1:int) : void
      {
         _min = param1;
      }
      
      public function get number() : int
      {
         return _number;
      }
      
      public function set number(param1:int) : void
      {
         _number = param1;
      }
      
      public function get text() : String
      {
         return _text;
      }
      
      public function get textField() : TextField
      {
         return txt;
      }
      
      public function set text(param1:String) : void
      {
         _text = param1;
         if(param1.length > number)
         {
            createText(rect.x,rect.y + yoff,rect.width,rect.height,min,auto,color,isGlowFilter);
         }
         txt.text = param1;
      }
      
      public function set htmlText(param1:String) : void
      {
         txt.htmlText = param1;
         if(txt.text.length > number)
         {
            createText(rect.x,rect.y + yoff,rect.width,rect.height,min,auto,color,isGlowFilter);
         }
         txt.htmlText = param1;
      }
   }
}

