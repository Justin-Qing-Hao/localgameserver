package models.vo.module
{
   import com.wdcgame.utils.VoBasic;

   public class EntranceEffectVo extends VoBasic
   {

      public var id:Number;

      public var name:String;

      public var type:String;

      public var resourceId:Number;

      public var audio:String;

      public var part:String;

      public var openT:Number;

      public var openV:String;

      public var isMonthLife:Number;

      public var usefulLife:Number;

      public var describe1:String;

      public var describe2:String;

      public function EntranceEffectVo()
      {
         super();
      }
   }
}
