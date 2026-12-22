package models.vo.module
{
   import com.wdcgame.utils.VoBasic;

   public class EquInheritVo extends VoBasic
   {

      public var id:Number;

      public var name:String;

      public var refineInheritSpirit:Number;

      public var refineInheritEquId:String;

      public var consume_type:String;

      public var consume_subType:String;

      public var consume_count:Number;

      public var equId:Number;

      public function EquInheritVo()
      {
         super();
      }
   }
}
