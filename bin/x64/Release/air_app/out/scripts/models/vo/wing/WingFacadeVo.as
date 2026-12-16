package models.vo.wing
{
   import com.wdcgame.utils.VoBasic;
   import modules.utils.Unify;
   
   public class WingFacadeVo extends VoBasic
   {
      
      public var id:int;
      
      public var name:String;
      
      public var consume_type:String;
      
      public var consume_subType:Number;
      
      public var consume_count:Number;
      
      public var wingId:Number;
      
      public var resourceId:Number;
      
      public var resourceIds:Vector.<Number>;
      
      public function WingFacadeVo()
      {
         super();
      }
      
      public function getResourceId(param1:int) : Number
      {
         return resourceIds[Unify.getRoleFrame(param1) - 1];
      }
   }
}

