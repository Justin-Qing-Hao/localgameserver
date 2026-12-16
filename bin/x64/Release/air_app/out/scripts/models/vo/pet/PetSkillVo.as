package models.vo.pet
{
   import com.wdcgame.utils.VoBasic;
   
   public class PetSkillVo extends VoBasic
   {
      
      public var skillId:int;
      
      public var level:int;
      
      public var type:String;
      
      public var commonAttribute:String;
      
      public var commonValue:Number;
      
      public var commonTime:Number;
      
      public var describe:String;
      
      public var cd:Number;
      
      public function PetSkillVo()
      {
         super();
      }
      
      public function getValue(param1:String) : int
      {
         var _loc2_:Number = commonValue;
         if(param1 == "%")
         {
            if(_loc2_ < 0.01)
            {
               _loc2_ = 0.01;
            }
            _loc2_ = Math.round(_loc2_ * 100);
         }
         else
         {
            _loc2_ = Math.round(_loc2_);
            if(_loc2_ < 1)
            {
               _loc2_ = 1;
            }
         }
         return _loc2_;
      }
   }
}

