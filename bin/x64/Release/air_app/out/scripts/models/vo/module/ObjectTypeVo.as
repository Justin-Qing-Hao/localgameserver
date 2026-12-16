package models.vo.module
{
   import com.wdcgame.utils.VoBasic;
   
   public class ObjectTypeVo extends VoBasic
   {
      
      public var id:int;
      
      public var type:String;
      
      public var subType:String;
      
      public var describe:String;
      
      public var resourceId:int;
      
      public var propId:int;
      
      public var order:int;
      
      public var isShow:int;
      
      public function ObjectTypeVo()
      {
         super();
      }
   }
}

