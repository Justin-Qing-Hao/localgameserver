package models.vo.module
{
   import com.wdcgame.utils.VoBasic;
   
   public class SuperWarehouseVo extends VoBasic
   {
      
      public var id:Number;
      
      public var name:String;
      
      public var in_count:Number;
      
      public var in_type:String;
      
      public var in_subType:String;
      
      public var out_count:Number;
      
      public var out_type:String;
      
      public var out_subType:String;
      
      public var dungeonId_in:Number;
      
      public var dungeonId_out:Number;
      
      public function SuperWarehouseVo()
      {
         super();
      }
   }
}

