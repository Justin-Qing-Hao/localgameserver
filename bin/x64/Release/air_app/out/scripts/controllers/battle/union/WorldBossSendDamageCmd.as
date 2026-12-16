package controllers.battle.union
{
   import flash.utils.getTimer;
   import models.vo.RequestVO;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class WorldBossSendDamageCmd extends SimpleCommand
   {
      
      public static var Damage:Number = 0;
      
      public static var lastTime:Number = 0;
      
      public static const Time5:Number = 5000;
      
      public static const Time1:Number = 1000;
      
      public function WorldBossSendDamageCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc3_:Number = NaN;
         var _loc5_:RequestVO = null;
         super.execute(param1);
         var _loc2_:Boolean = false;
         var _loc4_:Number = Number(param1.getBody().damage);
         WorldBossSendDamageCmd.Damage += _loc4_;
         if(HandWorldBossInfoCmd.bossChar)
         {
            _loc3_ = HandWorldBossInfoCmd.bossChar.userVo.hp / HandWorldBossInfoCmd.bossChar.userVo.allhpMax;
            if(_loc3_ <= 0.01)
            {
               _loc2_ = true;
            }
         }
         if(HandWorldBossInfoCmd.BattleResponse.Boss.hp <= 0)
         {
            return;
         }
         if(_loc2_ || getTimer() - lastTime > 2000)
         {
            lastTime = getTimer();
            _loc5_ = new RequestVO("scene.worldBossHandler.attack",{
               "hurt":WorldBossSendDamageCmd.Damage,
               "roomId":HandWorldBossInfoCmd.BattleResponse.roomId,
               "bossId":HandWorldBossInfoCmd.BattleResponse.bossId
            });
            facade.sendNotification("cmdRequestServer",_loc5_);
            WorldBossSendDamageCmd.Damage = 0;
         }
      }
   }
}

