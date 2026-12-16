package modules.freeMaze.model
{
   import com.wdcgame.utils.Singleton;
   import modules.freeMaze.view.game.ControlRole;
   
   public class KeyDataManager extends Singleton
   {
      
      private var frame:int;
      
      private var data:Object;
      
      private var keyData:Object = {};
      
      private var prevKey:int = -1;
      
      private var prevType:int = -1;
      
      private var role:ControlRole;
      
      public function KeyDataManager()
      {
         super();
      }
      
      public static function getIns() : KeyDataManager
      {
         return Singleton.getIns(KeyDataManager);
      }
      
      public function init() : void
      {
         frame = 0;
         prevKey = -1;
         prevType = -1;
         data = {};
         role = null;
         keyData[65] = true;
         keyData[87] = true;
         keyData[68] = true;
         keyData[75] = true;
      }
      
      public function push(param1:Object) : void
      {
         for(var _loc2_:String in param1)
         {
            if(prevKey == int(_loc2_) && prevType == int(param1[_loc2_]))
            {
               return;
            }
            if(keyData[int(_loc2_)])
            {
               prevKey = int(_loc2_);
               prevType = int(param1[_loc2_]);
               data[frame] = param1;
            }
         }
      }
      
      public function onLoop() : void
      {
         frame = frame + 1;
         this.startPlay();
      }
      
      private function startPlay() : void
      {
         var _loc1_:Object = null;
         if(role)
         {
            if(this.hasData(frame))
            {
               _loc1_ = this.getData(frame);
               if(_loc1_.type == 1)
               {
                  role.onKeyDownCom(_loc1_.key);
               }
               else
               {
                  role.onKeyUpCom(_loc1_.key);
               }
            }
         }
      }
      
      public function hasData(param1:int) : Boolean
      {
         return data.hasOwnProperty(param1);
      }
      
      public function getData(param1:int) : Object
      {
         var _loc3_:String = null;
         var _loc2_:Object = data[param1];
         for(var _loc4_:String in _loc2_)
         {
            _loc3_ = _loc2_[_loc4_];
         }
         return {
            "type":_loc3_,
            "key":_loc4_
         };
      }
      
      public function playRecord(param1:ControlRole) : void
      {
         this.role = param1;
         this.frame = 0;
      }
   }
}

