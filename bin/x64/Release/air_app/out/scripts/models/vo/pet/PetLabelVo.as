package models.vo.pet
{
   import com.wdcgame.utils.VoBasic;
   import modules.utils.Unify;
   
   public class PetLabelVo extends VoBasic
   {
      
      public var id:Number;
      
      public var name:String;
      
      public var labelNum:Number;
      
      public var icon1:Number;
      
      public var label1:String;
      
      public var icon2:Number;
      
      public var label2:String;
      
      public var icon3:Number;
      
      public var label3:String;
      
      public var icon4:Number;
      
      public var label4:String;
      
      public function PetLabelVo()
      {
         super();
      }
      
      public function get petNames() : Array
      {
         var _loc2_:int = 0;
         var _loc1_:Array = [];
         _loc2_ = 1;
         while(_loc2_ <= labelNum)
         {
            _loc1_.push(Unify.vo(this["icon" + _loc2_]).name);
            _loc2_++;
         }
         return _loc1_;
      }
      
      public function get petLabels() : Array
      {
         var _loc2_:int = 0;
         var _loc1_:Array = [];
         _loc2_ = 1;
         while(_loc2_ <= labelNum)
         {
            _loc1_.push(this["icon" + _loc2_]);
            _loc2_++;
         }
         return _loc1_;
      }
   }
}

