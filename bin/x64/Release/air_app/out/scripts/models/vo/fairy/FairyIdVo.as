package models.vo.fairy
{
   import com.wdcgame.utils.VoBasic;
   
   public class FairyIdVo extends VoBasic
   {
      
      public var id:Number;
      
      public var order:Number;
      
      public var orderOwn:Number;
      
      public var name:String;
      
      public var resourceId:Number;
      
      public var step:int = 0;
      
      public function FairyIdVo()
      {
         super();
      }
      
      public function get clone() : FairyIdVo
      {
         var _loc1_:FairyIdVo = new FairyIdVo();
         _loc1_.buildFromObject(this.cloneToObject());
         return _loc1_;
      }
   }
}

