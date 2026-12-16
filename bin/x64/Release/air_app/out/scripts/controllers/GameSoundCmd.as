package controllers
{
   import models.constants.Const;
   import models.managers.MusicManager;
   import models.vo.GameDataSystemData;
   import modules.systemSet.model.SystemVo;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class GameSoundCmd extends SimpleCommand
   {
      
      public function GameSoundCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:SystemVo = null;
         Const.CMD_GAME_SOUND_CHANGE;
         switch(param1.getBody())
         {
            case 0:
               MusicManager.getIns().initVom(0,0,0);
               break;
            case 1:
               _loc2_ = GameDataSystemData.systemData.readSo();
               MusicManager.getIns().initVom(_loc2_.soundBackground,_loc2_.soundEffect,_loc2_.soundHit);
               break;
            case 2:
               MusicManager.getIns().setEffectVom(Number(param1.getType()));
               break;
            case 3:
               MusicManager.getIns().setBgVom(Number(param1.getType()));
               break;
            case 4:
               MusicManager.getIns().setHitVom(Number(param1.getType()));
         }
      }
   }
}

