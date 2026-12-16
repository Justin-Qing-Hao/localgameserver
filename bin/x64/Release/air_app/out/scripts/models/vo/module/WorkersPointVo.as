package models.vo.module
{
   import com.wdcgame.utils.VoBasic;
   
   public class WorkersPointVo extends VoBasic
   {
      
      public var name:String;
      
      public var point:Number;
      
      public var id:Number;
      
      public var durationTime:Number;
      
      public var appearTime:Number;
      
      public var resourceId:String;
      
      public var isFly:int;
      
      public var hit:Number;
      
      public var speed:Vector.<int>;
      
      public function WorkersPointVo()
      {
         super();
      }
   }
}

