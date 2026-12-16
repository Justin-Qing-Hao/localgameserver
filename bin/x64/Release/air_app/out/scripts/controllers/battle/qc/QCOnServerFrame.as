package controllers.battle.qc
{
   import com.wdcgame.net.FrameVO;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class QCOnServerFrame extends SimpleCommand
   {
      
      public static var serCurrFrame:int;
      
      public static var cliCurrFrame:int = 1;
      
      public static var lastCurrFrame:int = 0;
      
      public static var lock:Boolean;
      
      public static var BU_Frame:Boolean = true;
      
      public static var last:int;
      
      public static var FRAMES:Vector.<FrameVO> = new Vector.<FrameVO>();
      
      public function QCOnServerFrame()
      {
         super();
         "qcOnReceive";
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc5_:FrameVO = null;
         var _loc15_:int = 0;
         var _loc8_:int = 0;
         var _loc11_:Array = null;
         var _loc16_:int = 0;
         var _loc14_:Object = null;
         var _loc17_:Array = null;
         var _loc9_:int = 0;
         var _loc4_:Array = null;
         var _loc3_:int = 0;
         var _loc10_:int = 0;
         var _loc6_:Object = null;
         var _loc12_:Array = null;
         lock = true;
         var _loc7_:Object = param1.getBody().message;
         var _loc13_:Array = _loc7_.frames;
         var _loc2_:int = int(_loc7_.serFrameNum);
         serCurrFrame = _loc2_;
         if(BU_Frame)
         {
            _loc5_ = new FrameVO();
            _loc5_.currentFrame = serCurrFrame - 1;
            FRAMES.push(_loc5_);
            _loc5_.rand = true;
         }
         _loc5_ = new FrameVO();
         _loc5_.currentFrame = serCurrFrame;
         FRAMES.push(_loc5_);
         _loc5_.rand = true;
         if(_loc13_.length > 0)
         {
            _loc8_ = 0;
            while(_loc8_ < _loc13_.length)
            {
               if(_loc13_[_loc8_].hasOwnProperty("status"))
               {
                  _loc11_ = _loc13_[_loc8_].status;
                  _loc16_ = 0;
                  while(_loc16_ < _loc11_.length)
                  {
                     _loc14_ = _loc11_[_loc16_];
                     if(_loc14_.connected == false)
                     {
                        _loc15_ = int(_loc13_[_loc8_].currFrame);
                        if(BU_Frame)
                        {
                           if(_loc15_ % 2 == 0)
                           {
                              _loc5_ = FRAMES[FRAMES.length - 1];
                           }
                           else
                           {
                              _loc5_ = FRAMES[FRAMES.length - 2];
                           }
                        }
                        _loc5_.exitPs.push(_loc14_.battlePos);
                     }
                     _loc16_++;
                  }
               }
               if(BU_Frame)
               {
                  _loc5_ = null;
               }
               _loc17_ = _loc13_[_loc8_].playerOper;
               if(_loc17_)
               {
                  _loc9_ = 0;
                  while(_loc9_ < _loc17_.length)
                  {
                     _loc4_ = _loc17_[_loc9_].keys;
                     _loc3_ = int(_loc17_[_loc9_].playerIdIndex);
                     if(_loc4_ && _loc4_.length > 0)
                     {
                        _loc15_ = int(_loc13_[_loc8_].currFrame);
                        if(BU_Frame)
                        {
                           if(_loc15_ % 2 == 0)
                           {
                              _loc5_ = FRAMES[FRAMES.length - 1];
                           }
                           else
                           {
                              _loc5_ = FRAMES[FRAMES.length - 2];
                           }
                        }
                        if(!_loc5_.keys)
                        {
                           _loc5_.keys = {};
                        }
                        if(!_loc5_.objs)
                        {
                           _loc5_.objs = [];
                        }
                        _loc10_ = 0;
                        _loc10_ = 0;
                        while(_loc10_ < _loc4_.length)
                        {
                           _loc6_ = _loc4_[_loc10_];
                           if(_loc5_.keys.hasOwnProperty(_loc3_) == false)
                           {
                              _loc5_.keys[_loc3_] = [];
                           }
                           _loc5_.keys[_loc3_].push(_loc6_);
                           _loc10_++;
                        }
                        _loc12_ = _loc17_[_loc9_].objs;
                        _loc10_ = 0;
                        while(_loc10_ < _loc12_.length)
                        {
                           _loc6_ = _loc12_[_loc10_];
                           if(_loc6_ != null)
                           {
                              _loc5_.objs.push(_loc6_);
                           }
                           _loc10_++;
                        }
                     }
                     _loc9_++;
                  }
               }
               _loc8_++;
            }
         }
         lock = false;
      }
   }
}

