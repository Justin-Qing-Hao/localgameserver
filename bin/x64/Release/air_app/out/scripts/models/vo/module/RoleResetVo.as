package models.vo.module
{
   import com.wdcgame.utils.VoBasic;
   
   public class RoleResetVo extends VoBasic
   {
      
      public var id:int;
      
      public var side:int;
      
      public var targetId:int;
      
      public var dungeonId:int;
      
      public var consume_type:String;
      
      public var consume_subType:String;
      
      public var consume_count:String;
      
      public var tryPlayId:String;
      
      public function RoleResetVo()
      {
         super();
      }
   }
}

