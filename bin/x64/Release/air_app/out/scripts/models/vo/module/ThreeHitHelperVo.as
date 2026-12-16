package models.vo.module
{
   import com.wdcgame.utils.VoBasic;
   
   public class ThreeHitHelperVo extends VoBasic
   {
      
      public var id:Number;
      
      public var name:String;
      
      public var activityId:Number;
      
      public var challengeNum:Number;
      
      public var challengeTicket:Number;
      
      public var time:Number;
      
      public var round:Number;
      
      public var gridMaxNum:Number;
      
      public var initialEnergyNum:String;
      
      public var energyDrop:String;
      
      public var bossHpMax:Number;
      
      public var killHp:String;
      
      public var killRewardId:String;
      
      public var stateHp:String;
      
      public var stateShow:String;
      
      public var challengeRewardId:Number;
      
      public var nearScore:Number;
      
      public function ThreeHitHelperVo()
      {
         super();
      }
   }
}

