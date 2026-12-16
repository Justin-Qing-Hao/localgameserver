package modules.garden.model
{
   import com.wdcgame.utils.VoBasic;
   
   public class SoilVo extends VoBasic
   {
      
      public var createTime:Number;
      
      public var finishTime:Number;
      
      public var needTime:Number;
      
      public var fertilizeNum:Number;
      
      public var pickNum:Number;
      
      public var plantId:Number;
      
      public var wateringNum:Number;
      
      public var waterUser:Array;
      
      public var fertilizeUser:Array;
      
      public var soilPos:Number;
      
      public var fruitPos:Array = [];
      
      public function SoilVo()
      {
         super();
      }
      
      override public function buildFromObject(param1:Object) : void
      {
         var _loc4_:int = 0;
         var _loc2_:int = 0;
         super.buildFromObject(param1);
         waterUser = param1.waterUser;
         fertilizeUser = param1.fertilizeUser;
         var _loc3_:String = createTime.toString().substr(5);
         fruitPos.length = 0;
         _loc4_ = 0;
         while(_loc4_ < _loc3_.length)
         {
            _loc2_ = int(_loc3_.substr(_loc4_,1));
            if(fruitPos.indexOf(_loc2_) == -1)
            {
               fruitPos.push(_loc2_);
            }
            _loc4_++;
         }
         _loc4_ = 0;
         while(_loc4_ < 10)
         {
            if(fruitPos.indexOf(_loc4_) == -1)
            {
               fruitPos.push(_loc4_);
            }
            _loc4_++;
         }
      }
   }
}

