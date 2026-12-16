package models.vo.wing
{
   import com.wdcgame.utils.VoBasic;
   
   public class WingIdVo extends VoBasic
   {
      
      public var id:Number;
      
      public var order:Number;
      
      public var orderOwn:Number;
      
      public var name:String;
      
      public var resourceId:Number;
      
      public var level:int = 1;
      
      public function WingIdVo()
      {
         super();
      }
      
      public function get clone() : WingIdVo
      {
         var _loc1_:WingIdVo = new WingIdVo();
         _loc1_.buildFromObject(this.cloneToObject());
         return _loc1_;
      }
   }
}

