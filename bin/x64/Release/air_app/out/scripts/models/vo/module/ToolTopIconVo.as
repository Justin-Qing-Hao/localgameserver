package models.vo.module
{
   import com.wdcgame.utils.VoBasic;
   import modules.utils.Unify;
   
   public class ToolTopIconVo extends VoBasic
   {
      
      public var id:Number;
      
      public var name:String;
      
      public var content:String;
      
      public var order:Number;
      
      public var freeNum:Number;
      
      public var freeName:String;
      
      public var dungeonId:Number;
      
      public var dungeonHelperType:Number;
      
      public var showType:Number;
      
      public var isOverOpen:Number;
      
      public var treasureShareId:Number;
      
      public var openTime:String;
      
      public var roleId:String;
      
      public function ToolTopIconVo()
      {
         super();
      }
      
      public function get judgeCondition() : Boolean
      {
         var _loc3_:Array = null;
         var _loc2_:Array = null;
         var _loc4_:int = 0;
         var _loc1_:String = null;
         if(roleId !== "-1")
         {
            _loc3_ = roleId.split(";");
            _loc2_ = [String(Unify.player.p1.charId)];
            if(Unify.hasP2)
            {
               _loc2_.push(String(Unify.player.p2.charId));
            }
            _loc4_ = 0;
            while(_loc4_ < _loc2_.length)
            {
               _loc1_ = _loc2_[_loc4_];
               if(_loc3_.indexOf(_loc1_) >= 0)
               {
                  return true;
               }
               _loc4_++;
            }
            return false;
         }
         return true;
      }
   }
}

