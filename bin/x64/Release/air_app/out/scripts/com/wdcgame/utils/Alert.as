package com.wdcgame.utils
{
   public class Alert
   {
      
      public function Alert()
      {
         super();
      }
      
      public static function show(param1:String, param2:int = 100, param3:int = 100, param4:Boolean = false) : void
      {
         new Msg(param1,param2,param3,param4);
      }
   }
}

import com.wdcgame.engine.core.GameFrame;
import flash.text.TextField;
import flash.text.TextFormat;

class Msg
{
   
   public function Msg(param1:String, param2:int, param3:int, param4:Boolean)
   {
      super();
      var _loc5_:TextField = new TextField();
      var _loc6_:TextFormat = new TextFormat("_sans",12,16711680,true);
      _loc5_.defaultTextFormat = _loc6_;
      _loc5_.autoSize = "left";
      _loc5_.selectable = false;
      _loc5_.mouseEnabled = false;
      _loc5_.text = param1;
      _loc5_.x = param2;
      _loc5_.y = param3;
      GameFrame.stage.addChild(_loc5_);
      if(param4)
      {
      }
   }
   
   private function destroy(param1:TextField) : void
   {
      param1.parent.removeChild(param1);
   }
}
