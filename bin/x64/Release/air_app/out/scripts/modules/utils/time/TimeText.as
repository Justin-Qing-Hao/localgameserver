package modules.utils.time
{
   import flash.text.TextField;
   
   public class TimeText
   {
      
      private var time:ITime;
      
      private var _name:String;
      
      private var _text:TextField;
      
      private var _number:int;
      
      private var _showNum:int = 1;
      
      private var _describe:String;
      
      public var timeOverFun:Function;
      
      public var loopFun:Function;
      
      public var onlyShowTime:Boolean = false;
      
      public function TimeText(param1:String, param2:TextField, param3:int, param4:String = "")
      {
         super();
         _name = param1;
         _text = param2;
         _number = param3;
         _describe = param4;
      }
      
      public function get downTime() : int
      {
         if(time)
         {
            return time.time;
         }
         return 0;
      }
      
      public function checkTime() : void
      {
         time = TimeFactory.getIns().getContentTime(_name);
         if(time)
         {
            time.setBackFunction(onLoop);
            time.start();
         }
      }
      
      private function onLoop(param1:Object) : void
      {
         if(onlyShowTime)
         {
            _text.text = param1.show;
         }
         else
         {
            _text.text = _describe + "(" + param1.show + ")";
         }
         if(Boolean(loopFun))
         {
            this.loopFun();
         }
         if(param1.value == 0)
         {
            _text.text = _describe;
            time = null;
            if(Boolean(timeOverFun))
            {
               timeOverFun();
            }
         }
      }
      
      public function setTime() : void
      {
         time = TimeFactory.getIns().createTime(_name);
         time.showNum = this._showNum;
         time.setBackFunction(onLoop);
         if(time.time == 0)
         {
            time.time = _number;
            time.start();
         }
      }
      
      public function set showNum(param1:int) : void
      {
         this._showNum = param1;
      }
      
      public function get name() : String
      {
         return _name;
      }
      
      public function get text() : TextField
      {
         return _text;
      }
      
      public function set text(param1:TextField) : void
      {
         _text = param1;
      }
      
      public function get timeNum() : Number
      {
         if(time)
         {
            return time.time;
         }
         return 0;
      }
      
      public function setPosition(param1:Number, param2:Number) : void
      {
         _text.x = param1;
         _text.y = param2;
      }
      
      public function dispose() : void
      {
         TimeFactory.getIns().removeTime(_name);
         if(_text.parent)
         {
            _text.parent.removeChild(_text);
         }
         _text = null;
      }
   }
}

