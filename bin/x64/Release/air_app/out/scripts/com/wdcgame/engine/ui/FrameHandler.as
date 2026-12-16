package com.wdcgame.engine.ui
{
   import com.wdcgame.engine.animation.IAnimatable;
   import com.wdcgame.net.FrameVO;
   import com.wdcgame.utils.Singleton;
   
   public class FrameHandler extends Singleton implements IAnimatable
   {
      
      private static var _this:FrameHandler;
      
      private var _inputDict:Object = {};
      
      public function FrameHandler()
      {
         super();
         _this = this;
      }
      
      public static function getIns() : FrameHandler
      {
         return Singleton.getIns(FrameHandler);
      }
      
      public function addInputInstance(param1:Object, param2:InputInstance) : void
      {
         this._inputDict[param1] = param2;
         param2.name = String(param1);
      }
      
      public function removeInputInstance(param1:InputInstance) : void
      {
         this._inputDict[param1.name] = null;
         delete this._inputDict[param1.name];
      }
      
      public function advanceTime(param1:Number) : void
      {
         for each(var _loc2_:InputInstance in _inputDict)
         {
            _loc2_.advanceTime(param1);
         }
      }
      
      public function add(param1:FrameVO) : void
      {
         var _loc3_:InputInstance = null;
         var _loc4_:Array = null;
         var _loc6_:int = 0;
         var _loc5_:uint = 0;
         if(!param1)
         {
            return;
         }
         for(var _loc2_:String in param1.keys)
         {
            _loc3_ = _inputDict[_loc2_];
            if(_loc3_)
            {
               _loc4_ = param1.keys[_loc2_];
               _loc6_ = 0;
               while(_loc6_ < _loc4_.length)
               {
                  _loc5_ = uint(_loc4_[_loc6_]);
                  if(_loc5_ > 300)
                  {
                     _loc5_ -= 300;
                     _loc3_.onKeyUp(_loc5_);
                  }
                  else
                  {
                     _loc3_.onKeyDown(_loc5_,param1.currentFrame);
                  }
                  _loc6_++;
               }
            }
         }
      }
      
      public function clear() : void
      {
         for(var _loc1_:String in _inputDict)
         {
            delete this._inputDict[_loc1_];
         }
      }
   }
}

