package modules.freeMaze.model
{
   import com.wdcgame.utils.VoBasic;
   
   public class FMMyInfoVo extends VoBasic
   {
      
      public var pos:int = 0;
      
      public var data:Array = [];
      
      public var skin:Object = {};
      
      public var items:Object = {};
      
      public var freeMazeMoney:int = 0;
      
      public function FMMyInfoVo()
      {
         super();
      }
      
      public function hasSkin(param1:String) : Boolean
      {
         return skin[param1] != null;
      }
   }
}

