package viewers.component
{
   import com.wdcgame.events.MyEvent;
   
   public class SimpleRaidoGroup
   {
      
      public static const ON_SELECT:String = "onSelect";
      
      private var rs:Array;
      
      public function SimpleRaidoGroup(param1:Array)
      {
         var _loc3_:int = 0;
         var _loc2_:SimpleRadio = null;
         super();
         this.rs = param1;
         _loc3_ = 0;
         while(_loc3_ < param1.length)
         {
            _loc2_ = param1[_loc3_];
            if(_loc3_ == 0)
            {
               this.select(_loc2_);
            }
            _loc2_.addEventListener("onSelect",onSelect);
            _loc3_++;
         }
      }
      
      private function select(param1:SimpleRadio) : void
      {
         var _loc3_:int = 0;
         var _loc2_:SimpleRadio = null;
         _loc3_ = 0;
         while(_loc3_ < rs.length)
         {
            _loc2_ = rs[_loc3_];
            _loc2_.selected = false;
            if(_loc2_.name == param1.name)
            {
               param1.selected = true;
            }
            _loc3_++;
         }
      }
      
      protected function onSelect(param1:MyEvent) : void
      {
         var _loc2_:SimpleRadio = param1.data;
         this.select(_loc2_);
      }
      
      public function get selectedIndex() : int
      {
         var _loc2_:int = 0;
         var _loc1_:SimpleRadio = null;
         _loc2_ = 0;
         while(_loc2_ < rs.length)
         {
            _loc1_ = rs[_loc2_];
            if(_loc1_.selected)
            {
               return _loc2_;
            }
            _loc2_++;
         }
         return -1;
      }
   }
}

