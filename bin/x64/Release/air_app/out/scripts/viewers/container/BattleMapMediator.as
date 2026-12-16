package viewers.container
{
   import models.GameData;
   import models.constants.Const;
   import models.managers.CommandModelManager;
   import models.vo.UserVO;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class BattleMapMediator extends Mediator
   {
      
      public function BattleMapMediator(param1:Object)
      {
         super("Battle",param1);
      }
      
      override public function listNotificationInterests() : Array
      {
         return [Const.NF_SERVER_RECONNECT,"NF_ON_RECEIVE_SERVER_FRAME","nfAllLoadComplete","nfPlayerChangeFashion","REFRESH_DATA","NF_UNION_BOSS_SHOW_OTHER_PLAYERS","NF_ROLE_LEVEL_UPDATE","UPDATE_ITEMVO",Const.NF_LOAD_TIME_OUT,"NF_RE_PLAY","NF_ON_OFF_PET"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:* = null;
         var _loc3_:UserVO = null;
         switch(param1.getName())
         {
            case "nfGoToNextScreen":
               break;
            case Const.NF_SERVER_RECONNECT:
               if(param1.getBody() == null)
               {
                  CommandModelManager.pause();
               }
               else
               {
                  CommandModelManager.resume();
               }
               break;
            case "nfPlayerChangeFashion":
               getViewComponent().updateEquipment(param1.getBody());
               break;
            case "REFRESH_DATA":
               getViewComponent().updateEquipmentWardRobe(param1.getBody());
               break;
            case "NF_PLAYER_CHANGE_MAGIC_WEAPON":
               break;
            case "NF_ON_RECEIVE_SERVER_FRAME":
               getViewComponent().onReceiveServerFrame(param1.getBody());
               break;
            case "nfAllLoadComplete":
               getViewComponent().onPlayBySever();
               getViewComponent().onAllLoadComplete();
               break;
            case "NF_UNION_BOSS_SHOW_OTHER_PLAYERS":
               getViewComponent().ShowUnionBossOtherPlayer(param1.getBody());
               break;
            case "NF_ROLE_LEVEL_UPDATE":
               _loc3_ = param1.getBody() as UserVO;
               getViewComponent().onPlayerUpgrade(_loc3_);
               break;
            case "UPDATE_ITEMVO":
               getViewComponent().onUpdateMagicWeaponSkill();
               break;
            case Const.NF_LOAD_TIME_OUT:
               CommandModelManager.exitBattle();
               break;
            case "NF_RE_PLAY":
               getViewComponent().rePlay(param1.getBody());
               break;
            case "NF_ON_OFF_PET":
               getViewComponent().setPetOnOff(param1.getBody() as UserVO);
         }
      }
      
      override public function onRemove() : void
      {
         super.onRemove();
         if(GameData.isDebug)
         {
            getViewComponent().Destroy();
         }
         else
         {
            try
            {
               getViewComponent().Destroy();
            }
            catch(error:Error)
            {
            }
         }
      }
   }
}

