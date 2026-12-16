package modules.freeMaze.model
{
   import com.wdcgame.utils.VoBasic;
   
   public class FMItemVo extends VoBasic
   {
      
      public var r:Number;
      
      public var f:Number;
      
      public var s:Number;
      
      public var x:Number;
      
      public var y:Number;
      
      public var id:Number;
      
      public var t:Number = 0;
      
      public function FMItemVo(param1:Object = null)
      {
         super();
         if(param1)
         {
            this.buildFromObject(param1);
         }
      }
   }
}

