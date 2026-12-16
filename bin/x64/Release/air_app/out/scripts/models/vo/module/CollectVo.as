package models.vo.module
{
   import com.wdcgame.utils.VoBasic;
   
   public class CollectVo extends VoBasic
   {
      
      public var id:Number;
      
      public var propType:Number;
      
      public var propTypeName:String;
      
      public var dungeonId:Number;
      
      public var cdTicket:Number;
      
      public var mustTicket:Number;
      
      public var order:Number;
      
      public var basisCollect:String;
      
      public var doubleReceive:String;
      
      public var levelBonus:String;
      
      public var levelBonusName:String;
      
      public var collectGear:String;
      
      public var photoId:String;
      
      public function CollectVo()
      {
         super();
      }
      
      public function getArray(param1:int) : Array
      {
         var _loc8_:int = 0;
         var _loc7_:Array = null;
         var _loc2_:Array = null;
         var _loc3_:int = 0;
         var _loc5_:Array = levelBonus.split(";");
         var _loc6_:Array = levelBonusName.split(";");
         var _loc4_:Array = [];
         _loc8_ = 0;
         while(_loc8_ < _loc5_.length)
         {
            _loc7_ = String(_loc5_[_loc8_]).split(",");
            _loc2_ = String(_loc7_[0]).split("_");
            _loc3_ = int(_loc7_[1]);
            if(param1 >= _loc2_[0] && param1 <= _loc2_[1])
            {
               _loc4_.push(_loc6_[_loc3_],_loc3_);
            }
            _loc8_++;
         }
         return _loc4_;
      }
   }
}

