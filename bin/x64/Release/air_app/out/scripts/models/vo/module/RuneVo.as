package models.vo.module
{
   public class RuneVo extends EquipmentVo
   {
      
      public var attributes:String;
      
      public var consume_type:String;
      
      public var consume_subType:String;
      
      public var consume_count:String;
      
      public var ticket:Number;
      
      public var itemWash:String;
      
      public var inheritlevel:Number;
      
      public var inheritTiket:Number;
      
      public function RuneVo()
      {
         super();
      }
      
      override public function get clone() : *
      {
         var _loc1_:RuneVo = new RuneVo();
         _loc1_.buildFromObject(this.cloneToObject());
         return _loc1_;
      }
   }
}

