package modules.utils
{
   import com.greensock.TweenLite;
   import com.greensock.easing.Linear;
   import com.peachpit.aas3wdp.iterators.ArrayIterator;
   import com.peachpit.aas3wdp.iterators.IIterator;
   import flash.display.Sprite;
   import flash.geom.Rectangle;
   import flash.text.TextField;
   import modules.basic.BasicView;
   
   public class TextRoll extends BasicView
   {
      
      private var iterator:IIterator;
      
      private var array:Array = [];
      
      private var conMask:Sprite;
      
      private var container:Sprite;
      
      private var txt:TextField;
      
      private var rect:Rectangle;
      
      public var showTime:Number = 6;
      
      public function TextRoll()
      {
         super();
      }
      
      public function setArray(param1:Array) : void
      {
         this.array = param1;
      }
      
      public function add(param1:String) : void
      {
         array.push(param1);
      }
      
      public function setText(param1:int = 20, param2:uint = 0) : void
      {
         this.txt = this.createTextField(0,0,100,25,"left",param1,param2);
      }
      
      public function setRect(param1:Rectangle) : void
      {
         this.rect = param1;
         container = new Sprite();
         this.addChild(container);
         conMask = new Sprite();
         conMask.graphics.beginFill(0);
         conMask.graphics.drawRect(0,0,param1.width,param1.height);
         this.addChild(conMask);
         this.x = param1.x;
         this.y = param1.y;
         container.mask = conMask;
      }
      
      public function start() : void
      {
         if(array.length > 0)
         {
            container.addChild(txt);
            iterator = new ArrayIterator(array);
            iterator.reset();
            this.play();
         }
      }
      
      public function play() : void
      {
         if(this.parent)
         {
            if(!iterator.hasNext())
            {
               iterator.reset();
            }
            txt.x = this.rect.width;
            txt.htmlText = String(iterator.next());
            TweenLite.to(txt,showTime,{
               "x":-txt.width,
               "onComplete":play,
               "ease":Linear.easeNone
            });
         }
      }
      
      override public function dispose() : void
      {
         array.length = 0;
         array = null;
         super.dispose();
      }
   }
}

