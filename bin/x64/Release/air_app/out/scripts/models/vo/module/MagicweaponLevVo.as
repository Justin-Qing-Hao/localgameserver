package models.vo.module
{
   import com.wdcgame.utils.VoBasic;
   
   public class MagicweaponLevVo extends VoBasic
   {
      
      public var id:String;
      
      public var level:Number;
      
      public var consume_type:String;
      
      public var consume_subType:String;
      
      public var consume_count:String;
      
      public var vipMagicweaponLevTicket:String;
      
      public function MagicweaponLevVo()
      {
         super();
      }
   }
}

