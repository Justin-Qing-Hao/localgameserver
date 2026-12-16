package com.wdcgame.utils
{
   import com.wdcgame.engine.model.ManResourceVO;
   import flash.utils.setInterval;
   
   public class StackUtils
   {
      
      private var _list:Vector.<ManResourceVO> = new Vector.<ManResourceVO>();
      
      public function StackUtils()
      {
         super();
         setInterval(check,200);
      }
      
      public function add(param1:ManResourceVO) : void
      {
         _list.push(param1);
      }
      
      public function advanceTime(param1:Number = 0) : void
      {
         check();
      }
      
      private function check() : void
      {
         if(_list.length > 0)
         {
            if(_list[0].handing == false && _list[0].isReady == false)
            {
               _list[0].execute();
            }
            if(_list.length > 1)
            {
               if(_list[1].handing == false && _list[1].isReady == false)
               {
                  _list[1].execute();
               }
            }
            if(_list[0].isReady || _list[0].Deleted)
            {
               _list.shift();
            }
            if(_list.length > 0)
            {
               if(_list[0].isReady || _list[0].Deleted)
               {
                  _list.shift();
               }
            }
         }
      }
   }
}

