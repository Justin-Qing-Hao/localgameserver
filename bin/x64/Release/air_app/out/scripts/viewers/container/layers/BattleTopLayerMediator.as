package viewers.container.layers
{
   import com.wdcgame.engine.model.AttackInfoVO;
   import com.wdcgame.engine.model.UserVOBase;
   import com.wdcgame.frame.MediatorBase;
   import models.constants.BattleConst;
   import models.vo.UserVO;
   import org.puremvc.as3.interfaces.INotification;
   
   public class BattleTopLayerMediator extends MediatorBase
   {
      
      public function BattleTopLayerMediator(param1:Object)
      {
         super("UIBattleTopLayer",param1);
      }
      
      override public function listNotificationInterests() : Array
      {
         return [BattleConst.NF_ADD_MONSTER,"NF_ENTITY_HURT","NF_ENTITY_ADD_HP","NF_ENTITY_ADD_MP","NF_SHOW_CATECH_PET_TIP","NF_CREATE_POWER_ICON","nfPlayerInfoChange","NF_MAN_RELEASE_SKILL","NF_HIDE_BOSS","NF_ENTITY_HIT","nfAddBuff","nfDelBuff"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case BattleConst.NF_ADD_MONSTER:
               getView().showBoss(param1.getBody() as UserVOBase);
               break;
            case "NF_ENTITY_HURT":
               getView().showHurt(param1.getBody() as AttackInfoVO);
               getView().showHurtReal(param1.getBody() as AttackInfoVO);
               break;
            case "NF_ENTITY_HIT":
               getView().showHitCombox(param1.getBody() as AttackInfoVO);
               break;
            case "NF_ENTITY_ADD_HP":
               getView().showAddHp(param1.getBody() as AttackInfoVO);
               break;
            case "NF_ENTITY_ADD_MP":
               getView().showAddMp(param1.getBody() as AttackInfoVO);
               break;
            case "NF_SHOW_CATECH_PET_TIP":
               getView().showCatchPetTip(param1.getBody());
               break;
            case "NF_CREATE_POWER_ICON":
               getView().showPowerIcon(param1.getBody() as UserVO);
               break;
            case "nfPlayerInfoChange":
               getViewComponent().updateUserVo(param1.getBody());
               break;
            case "NF_MAN_RELEASE_SKILL":
               getViewComponent().onReleaseSkill(param1.getBody());
               break;
            case "NF_HIDE_BOSS":
               getViewComponent().hideBoss(param1.getBody());
               break;
            case "nfAddBuff":
               getViewComponent().addBuff(param1.getBody());
               break;
            case "nfDelBuff":
               getViewComponent().delBuff(param1.getBody());
         }
      }
      
      private function getView() : BattleTopLayer
      {
         return getViewComponent() as BattleTopLayer;
      }
   }
}

