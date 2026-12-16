package controllers.battle.qc
{
   import com.wdcgame.net.FrameVO;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class QCReceiveKey extends SimpleCommand
   {
      
      public function QCReceiveKey()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         super.execute(param1);
         hand2(param1);
      }
      
      private function hand2(param1:INotification) : void
      {
         var _loc2_:Array = null;
         var _loc6_:int = 0;
         var _loc4_:Object = null;
         var _loc5_:int = 0;
         var _loc3_:FrameVO = new FrameVO();
         _loc3_.rand = true;
         _loc2_ = param1.getBody() as Array;
         if(_loc2_ && _loc2_.length > 0)
         {
            _loc3_.keys = {};
            _loc3_.objs = [];
            _loc6_ = 0;
            while(_loc6_ < _loc2_.length)
            {
               _loc4_ = _loc2_[_loc6_];
               _loc5_ = 0;
               while(_loc5_ < _loc4_.objs.length)
               {
                  _loc3_.objs.push(_loc4_.objs[_loc5_]);
                  _loc5_++;
               }
               if(_loc3_.keys.hasOwnProperty(_loc4_.uid) == false)
               {
                  _loc3_.keys[_loc4_.uid] = [];
               }
               _loc3_.keys[_loc4_.uid].push(_loc4_.key);
               _loc6_++;
            }
         }
         QCOnServerFrame.FRAMES.push(_loc3_);
      }
      
      private function hand1(param1:INotification) : void
      {
         var _loc2_:Array = null;
         var _loc5_:int = 0;
         var _loc4_:Object = null;
         var _loc3_:FrameVO = new FrameVO();
         _loc2_ = param1.getBody() as Array;
         if(_loc2_ && _loc2_.length > 0)
         {
            _loc3_.keys = {};
            _loc3_.objs = [];
            _loc5_ = 0;
            while(_loc5_ < _loc2_.length)
            {
               _loc4_ = _loc2_[_loc5_];
               _loc3_.objs.push(_loc4_);
               if(_loc4_.hasOwnProperty("itemId"))
               {
                  _loc3_.pickUp = true;
               }
               if(_loc3_.keys.hasOwnProperty(_loc4_.uid) == false)
               {
                  _loc3_.keys[_loc4_.uid] = [];
               }
               _loc3_.keys[_loc4_.uid].push(_loc4_.key);
               _loc5_++;
            }
         }
         QCOnServerFrame.FRAMES.push(_loc3_);
      }
   }
}

