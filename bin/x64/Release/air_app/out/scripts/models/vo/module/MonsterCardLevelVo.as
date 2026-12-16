package models.vo.module
{
   import com.wdcgame.utils.VoBasic;
   
   public class MonsterCardLevelVo extends VoBasic
   {
      
      public var id:Number;
      
      public var level:Number;
      
      public var monsterId:Number;
      
      public var monsterCardId:Number;
      
      public var consume_type:String;
      
      public var consume_count:String;
      
      public var consume_subType:String;
      
      public var name:String;
      
      public var cd:Number;
      
      public function MonsterCardLevelVo()
      {
         super();
      }
   }
}

