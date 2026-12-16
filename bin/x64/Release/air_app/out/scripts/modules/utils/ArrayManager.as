package modules.utils
{
   import com.wdcgame.utils.Singleton;
   import com.wdcgame.utils.VoBasic;
   import models.vo.module.TitleVo;
   import models.vo.players.ItemVo;
   
   public class ArrayManager extends Singleton
   {
      
      public function ArrayManager()
      {
         super();
      }
      
      public static function getIns() : ArrayManager
      {
         return Singleton.getIns(ArrayManager);
      }
      
      public function getCurrentPageItemVos(param1:Vector.<ItemVo>, param2:int, param3:int) : Vector.<ItemVo>
      {
         var _loc5_:int = 0;
         var _loc4_:int = 0;
         var _loc6_:Vector.<ItemVo> = new Vector.<ItemVo>();
         _loc5_ = 0;
         while(_loc5_ < param2)
         {
            _loc4_ = _loc5_ + param3 * param2;
            if(_loc4_ < param1.length)
            {
               _loc6_.push(param1[_loc4_]);
            }
            _loc5_++;
         }
         return _loc6_;
      }
      
      public function getCurrentPageArray(param1:Array, param2:int, param3:int) : Array
      {
         var _loc5_:int = 0;
         var _loc4_:int = 0;
         var _loc6_:Array = [];
         _loc5_ = 0;
         while(_loc5_ < param2)
         {
            _loc4_ = _loc5_ + param3 * param2;
            if(_loc4_ < param1.length)
            {
               _loc6_.push(param1[_loc4_]);
            }
            _loc5_++;
         }
         return _loc6_;
      }
      
      public function getCurrentPageTitleVos(param1:Vector.<TitleVo>, param2:int, param3:int) : Vector.<TitleVo>
      {
         var _loc5_:int = 0;
         var _loc4_:int = 0;
         var _loc6_:Vector.<TitleVo> = new Vector.<TitleVo>();
         _loc5_ = 0;
         while(_loc5_ < param2)
         {
            _loc4_ = _loc5_ + param3 * param2;
            if(_loc4_ < param1.length)
            {
               _loc6_.push(param1[_loc4_]);
            }
            _loc5_++;
         }
         return _loc6_;
      }
      
      public function getVosByParam(param1:Array, param2:Array, param3:Array) : Array
      {
         var _loc9_:int = 0;
         var _loc8_:VoBasic = null;
         var _loc7_:int = 0;
         var _loc4_:String = null;
         var _loc6_:String = null;
         var _loc5_:Array = [];
         _loc9_ = 0;
         while(_loc9_ < param1.length)
         {
            _loc8_ = param1[_loc9_];
            _loc7_ = 0;
            while(_loc7_ < param2.length)
            {
               _loc4_ = param2[_loc7_];
               _loc6_ = param3[_loc7_];
               if(_loc8_.cloneToObject()[_loc4_] == _loc6_)
               {
                  _loc5_.push(_loc8_);
               }
               _loc7_++;
            }
            _loc9_++;
         }
         return _loc5_;
      }
      
      public function getArrayNumByNum(param1:int, param2:int = -1) : Array
      {
         var _loc4_:int = 0;
         var _loc3_:Array = [];
         param2 = param2 == -1 ? param1 : param2;
         _loc4_ = 0;
         while(_loc4_ < param1)
         {
            _loc3_.push(_loc4_);
            _loc4_++;
         }
         _loc3_ = Unify.getRandomArrayByArray(_loc3_);
         return _loc3_.splice(0,param2);
      }
      
      public function getRandomArrayByArray(param1:Array) : Array
      {
         var _loc4_:int = 0;
         var _loc2_:int = int(param1.length);
         var _loc3_:Array = getArrayNumByNum(_loc2_);
         var _loc5_:Array = [];
         _loc4_ = 0;
         while(_loc4_ < _loc2_)
         {
            _loc5_.push(param1[_loc3_[_loc4_]]);
            _loc4_++;
         }
         return _loc5_;
      }
   }
}

