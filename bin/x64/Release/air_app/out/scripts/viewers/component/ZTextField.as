package viewers.component
{
   import flash.display.DisplayObjectContainer;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import org.moon.TextManager;
   
   public class ZTextField extends TextField
   {
      
      private var _parent:DisplayObjectContainer;
      
      private var text2:String;
      
      private var size:int;
      
      private var color:uint;
      
      public function ZTextField(param1:String, param2:DisplayObjectContainer, param3:int, param4:uint)
      {
         super();
         this.color = param4;
         this.size = param3;
         text2 = param1;
         this.embedFonts = true;
         this._parent = param2;
         if(this._parent)
         {
            this._parent.addChild(this);
         }
         var _loc5_:TextFormat = new TextFormat(TextManager.fonts[TextManager.fontName],param3,param4);
         this.defaultTextFormat = _loc5_;
         this.autoSize = "left";
         this.selectable = false;
         this.mouseEnabled = false;
         this.defaultTextFormat = _loc5_;
         this.text = text2;
      }
   }
}

