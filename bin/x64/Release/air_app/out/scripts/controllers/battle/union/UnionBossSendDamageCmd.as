package controllers.battle.union
{
   import com.wdcgame.utils.SimpleTextLog;
   import flash.utils.getTimer;
   import models.vo.RequestVO;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class UnionBossSendDamageCmd extends SimpleCommand
   {
      
      public static var Damage:Number = 0;
      
      public static var lastTime:Number = 0;
      
      public static const Time5:Number = 5000;
      
      public static const Time1:Number = 1000;
      
      public function UnionBossSendDamageCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc4_:Number = NaN;
         var _loc6_:RequestVO = null;
         super.execute(param1);
         var _loc2_:Boolean = false;
         var _loc3_:Number = 5000;
         var _loc5_:Number = Number(param1.getBody().damage);
         UnionBossSendDamageCmd.Damage += _loc5_;
         if(HandUnionBossInfoCmd.bossChar)
         {
            _loc4_ = HandUnionBossInfoCmd.bossChar.userVo.hp / HandUnionBossInfoCmd.bossChar.userVo.allhpMax;
            if(!SimpleTextLog.Close)
            {
               SimpleTextLog.getIns().log2("HandUnionBossInfoCmd.BattleResponse.Boss.per=" + _loc4_,HandUnionBossInfoCmd.bossChar.userVo.hp,HandUnionBossInfoCmd.bossChar.userVo.allhpMax);
            }
            if(_loc4_ <= 0.01)
            {
               _loc2_ = true;
            }
            else if(_loc4_ > 0.01 && _loc4_ < 0.1)
            {
               _loc3_ = 1000;
            }
         }
         if(_loc2_ || getTimer() - lastTime > _loc3_)
         {
            lastTime = getTimer();
            _loc6_ = new RequestVO("scene.leagueHandler.attackBossCopy",{"hurt":UnionBossSendDamageCmd.Damage});
            facade.sendNotification("cmdRequestServer",_loc6_);
            UnionBossSendDamageCmd.Damage = 0;
         }
      }
   }
}

