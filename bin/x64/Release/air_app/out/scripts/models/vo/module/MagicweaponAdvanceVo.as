package models.vo.module
{
   import com.wdcgame.utils.VoBasic;
   
   public class MagicweaponAdvanceVo extends VoBasic
   {
      
      public var consume_count:String;
      
      public var id:Number;
      
      public var levelMax:Number;
      
      public var newMagicweaponId:Number;
      
      public var growthRateAdd:Number;
      
      public var consume_type:String;
      
      public var consume_subType:String;
      
      public function MagicweaponAdvanceVo()
      {
         super();
      }
   }
}

