package modules.freeMaze.model
{
   import com.wdcgame.utils.Singleton;
   import flash.utils.setTimeout;
   import modules.freeMaze.view.game.ControlRole;
   import modules.utils.time.TimeAbstract;
   import modules.utils.time.TimeFactory;
   
   public class BuffDataManager extends Singleton
   {
      
      public static const LIFE:int = 2;
      
      public static const SPEED:int = 3;
      
      public static const ARMOR:int = 4;
      
      public static const TIME:int = 5;
      
      public static const JUMP:int = 6;
      
      private var role:ControlRole;
      
      private var buffs:Array = [];
      
      private var data:Object = {};
      
      public var inCnt:Number;
      
      public var outCnt:Number;
      
      public function BuffDataManager()
      {
         super();
      }
      
      public static function getIns() : BuffDataManager
      {
         return Singleton.getIns(BuffDataManager);
      }
      
      public function initData(param1:ControlRole) : void
      {
         this.role = param1;
         var _loc2_:FMBuffVo = new FMBuffVo();
         buffs.push("","",_loc2_.life,_loc2_.speed,_loc2_.armor,_loc2_.time,_loc2_.jump);
      }
      
      public function get buffsCount() : int
      {
         return buffs.length - 1;
      }
      
      public function getDataByIndex(param1:int) : void
      {
         var _loc6_:TimeAbstract = null;
         var _loc3_:String = buffs[param1];
         var _loc4_:Array = _loc3_.split(";");
         var _loc5_:Number = Number(_loc4_[0]);
         var _loc2_:Number = Number(_loc4_[1]);
         if(param1 == 5)
         {
            _loc6_ = TimeFactory.getIns().getContentTime("free maze game time") as TimeAbstract;
            if(_loc6_)
            {
               _loc2_ += _loc6_.time;
               _loc6_.setTimeStart(_loc2_);
            }
         }
         else
         {
            if(param1 == 4)
            {
               role.setRoleAlpha(_loc5_);
            }
            data[param1] = {
               "value":_loc5_,
               "time":_loc2_
            };
            if(_loc2_ > 0)
            {
               setTimeout(timeOutHandler,_loc2_ * 1000,param1);
            }
         }
      }
      
      private function timeOutHandler(param1:int) : void
      {
         if(data[param1])
         {
            if(param1 == 4)
            {
               if(role)
               {
                  role.setRoleAlpha(1);
               }
            }
            delete data[param1];
         }
      }
      
      private function getValue(param1:Number) : Number
      {
         var _loc2_:Object = data[param1];
         if(_loc2_)
         {
            return _loc2_.value;
         }
         return 0;
      }
      
      public function get speed() : Number
      {
         return getValue(3);
      }
      
      public function get jump() : Number
      {
         return getValue(6);
      }
      
      public function get life() : Number
      {
         return getValue(2);
      }
      
      public function removeLife() : void
      {
         delete data[2];
      }
      
      public function get array() : Array
      {
         var _loc1_:Array = [];
         for(var _loc2_:String in data)
         {
            _loc1_.push(int(_loc2_));
         }
         return _loc1_;
      }
      
      public function get hasArmor() : Boolean
      {
         return data.hasOwnProperty(4);
      }
      
      public function hasData(param1:*) : Boolean
      {
         return data[param1] != null;
      }
      
      public function setInOut(param1:FMDataVo) : void
      {
         inCnt = param1.inCnt;
         outCnt = param1.outCnt;
      }
      
      public function clear() : void
      {
         data = {};
      }
   }
}

