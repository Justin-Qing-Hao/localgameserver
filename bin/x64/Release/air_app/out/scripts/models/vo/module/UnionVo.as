package models.vo.module
{
   import com.wdcgame.utils.VoBasic;
   
   public class UnionVo extends VoBasic
   {
      
      public var exp:Number;
      
      public var kickNumDayMax:Number;
      
      public var job:String;
      
      public var consumeUnionDevote:Number;
      
      public var unionDevoteMax:String;
      
      public var unionDevoteMaxs:Array;
      
      public var numMax:Number;
      
      public var id:Number;
      
      public var unionBossId:String;
      
      public var dungeonId:String;
      
      public var battleNum:Number;
      
      public var blacklistNum:Number;
      
      public function UnionVo()
      {
         super();
      }
      
      override public function buildFromObject(param1:Object) : void
      {
         super.buildFromObject(param1);
         unionDevoteMaxs = unionDevoteMax.split(";");
      }
   }
}

