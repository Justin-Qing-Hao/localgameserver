package org.moon.sun
{
   import flash.display.MovieClip;
   import flash.text.TextField;
   import org.moon.ProgressBar;
   import org.moon.TextManager;
   
   public class McProgressBar extends ProgressBar
   {
      
      protected var _progressmc:MovieClip;
      
      protected var txt:TextField;
      
      public function McProgressBar()
      {
         super();
      }
      
      override public function set value(param1:Number) : void
      {
         if(param1 > 1)
         {
            param1 = 1;
         }
         else if(param1 < 0)
         {
            param1 = 0;
         }
         _value = param1;
         _progressmc.gotoAndStop(int(param1 * _progressmc.totalFrames));
      }
      
      public function goFrame(param1:int) : void
      {
         _progressmc.gotoAndStop(param1);
      }
      
      public function get progressmc() : MovieClip
      {
         return _progressmc;
      }
      
      public function set progressmc(param1:MovieClip) : void
      {
         _progressmc = param1;
      }
      
      public function setText(param1:String, param2:int = 210, param3:uint = 16777215, param4:Number = 0) : void
      {
         var _loc6_:Number = NaN;
         var _loc5_:Number = NaN;
         if(txt == null)
         {
            _loc6_ = _progressmc.x + (param2 >> 1);
            _loc5_ = _progressmc.y + 2 + param4;
            txt = TextManager.createTextField(_loc6_,_loc5_,0,23,"center",14,param3);
            _progressmc.parent.addChild(txt);
         }
         txt.text = param1;
      }
   }
}

