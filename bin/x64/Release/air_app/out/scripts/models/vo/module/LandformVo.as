package models.vo.module
{
   import com.wdcgame.utils.VoBasic;
   
   public class LandformVo extends VoBasic
   {
      
      public var name:String;
      
      public var dungeon:Number;
      
      public var id:Number;
      
      public var mapId:String;
      
      public var consume_count:Number;
      
      public var consume_subType:String;
      
      public var tokenMaxNum:Vector.<int>;
      
      public var consume_type:String;
      
      public var resourcesId:Number;
      
      public function LandformVo()
      {
         super();
      }
   }
}

