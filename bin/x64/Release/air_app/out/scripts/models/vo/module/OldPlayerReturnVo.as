package models.vo.module
{
   import com.wdcgame.utils.VoBasic;
   
   public class OldPlayerReturnVo extends VoBasic
   {
      
      public var id:Number;
      
      public var type:String;
      
      public var subType:String;
      
      public var count:String;
      
      public var continueTime:Number;
      
      public var shopType:Number;
      
      public var activityId:Number;
      
      public var offlineTime:Number;
      
      public var roleLevel:Number;
      
      public function OldPlayerReturnVo()
      {
         super();
      }
   }
}

