package models.vo.module
{
   import com.wdcgame.utils.VoBasic;
   import modules.utils.prop.ItemType;
   
   public class RewardVo extends VoBasic
   {
      
      public var id:int;
      
      public var type:String;
      
      public var subType:String;
      
      public var count:String;
      
      public var describe:String;
      
      public var describe1:String;
      
      public var types:Array;
      
      public var subTypes:Array;
      
      public var counts:Array;
      
      public var itemIds:Array;
      
      public var itemNums:Array;
      
      public function RewardVo()
      {
         super();
      }
      
      override public function buildFromObject(param1:Object) : void
      {
         var _loc7_:int = 0;
         var _loc6_:String = null;
         var _loc4_:Array = null;
         var _loc3_:Array = null;
         var _loc5_:int = 0;
         var _loc2_:String = null;
         super.buildFromObject(param1);
         types = type.split(";");
         subTypes = subType.split(";");
         counts = count.split(";");
         itemIds = [];
         itemNums = [];
         _loc7_ = 0;
         while(_loc7_ < types.length)
         {
            _loc6_ = types[_loc7_];
            _loc4_ = String(subTypes[_loc7_]).split(",");
            _loc3_ = String(counts[_loc7_]).split(",");
            if(ItemType.isSeven(_loc6_))
            {
               _loc5_ = 0;
               while(_loc5_ < _loc4_.length)
               {
                  itemIds.push(_loc4_[_loc5_]);
                  itemNums.push(_loc3_[_loc5_]);
                  _loc5_++;
               }
            }
            else if(_loc6_ == "coin")
            {
               _loc5_ = 0;
               while(_loc5_ < _loc4_.length)
               {
                  _loc2_ = _loc4_[_loc5_];
                  itemIds.push(ItemVoManager.getIns().getPropIdByCoinType(_loc2_));
                  itemNums.push(_loc3_[_loc5_]);
                  _loc5_++;
               }
            }
            _loc7_++;
         }
      }
   }
}

