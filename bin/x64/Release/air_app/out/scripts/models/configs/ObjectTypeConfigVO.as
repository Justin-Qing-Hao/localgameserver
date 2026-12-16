package models.configs
{
   import com.wdcgame.utils.VoBasic;
   
   public class ObjectTypeConfigVO extends VoBasic
   {
      
      public var id:int;
      
      public var type:String;
      
      public var subType:String;
      
      public var describe:String;
      
      public var resourceId:int;
      
      public function ObjectTypeConfigVO()
      {
         super();
      }
   }
}

