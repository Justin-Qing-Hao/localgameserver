package models.vo.module
{
   import com.wdcgame.utils.VoBasic;
   
   public class DungeonHelperVo extends VoBasic
   {
      
      public var name:String;
      
      public var type:Number;
      
      public var iconId:String;
      
      public var describe:String;
      
      public var shareDailyDungeonId:Vector.<Number>;
      
      public var order:Number;
      
      public var id:Number;
      
      public var openModule:String;
      
      public var showItem:Vector.<Number>;
      
      public var magicweaponId:Number;
      
      public var magicweaponLevel:Number;
      
      public var isZeroChallenge:Number;
      
      public var resetType:Number;
      
      public var challengeNumDaily:Number;
      
      public var challengeNumMax:Number;
      
      public function DungeonHelperVo()
      {
         super();
      }
   }
}

