package modules.freeMaze.model
{
   import com.wdcgame.utils.VoBasic;
   
   public class FMDataVo extends VoBasic
   {
      
      public var name:String = "新建迷宫";
      
      public var data:String = null;
      
      public var isRelease:Boolean;
      
      public var username:String;
      
      public var inCnt:Number;
      
      public var inCntTotal:Number = 0;
      
      public var outCnt:Number;
      
      public var criticism:Object;
      
      public var uid:Number;
      
      public var _id:String;
      
      public var recommend:Number = 0;
      
      public var yuanbao:Number = 0;
      
      public var isLock:Boolean = true;
      
      public var pos:Number = 0;
      
      public function FMDataVo()
      {
         super();
      }
      
      override public function buildFromObject(param1:Object) : void
      {
         super.buildFromObject(param1);
         pos = int(_id.split("_")[1]);
      }
   }
}

