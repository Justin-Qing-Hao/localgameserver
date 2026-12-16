package viewers.container.layers
{
   import com.wdcgame.frame.MediatorBase;
   import com.wdcgame.utils.Vector2D;
   import flash.display.Sprite;
   import flash.geom.Point;
   import org.puremvc.as3.interfaces.INotification;
   import viewers.container.uis.PetInfoViewerMediator;
   import viewers.container.uis.PetPKInfoViewerMediator;
   import viewers.container.uis.TeamRoleViewerMediator;
   
   public class UIBattleLayerMediator extends MediatorBase
   {
      
      private var _bagPos:Vector2D;
      
      private var _magicWeaponPos:Vector2D;
      
      public function UIBattleLayerMediator(param1:Object)
      {
         super("UIBattleLayerMediator",param1);
      }
      
      override public function onRemove() : void
      {
         var _loc3_:int = 0;
         var _loc2_:int = 0;
         var _loc1_:int = 0;
         facade.removeMediator("RoleInfoViewerMediator1");
         facade.removeMediator("RoleInfoViewerMediator2");
         facade.removeMediator("RoleInfoViewerMediator3");
         facade.removeMediator("RoleInfoViewerMediator4");
         facade.removeMediator("OTHER_NAME1");
         _loc3_ = 0;
         while(_loc3_ < PetInfoViewerMediator.NAMES.length)
         {
            facade.removeMediator(PetInfoViewerMediator.NAMES[_loc3_]);
            _loc3_++;
         }
         _loc2_ = 0;
         while(_loc2_ < TeamRoleViewerMediator.NAMES.length)
         {
            facade.removeMediator(TeamRoleViewerMediator.NAMES[_loc2_]);
            _loc2_++;
         }
         _loc1_ = 0;
         while(_loc1_ < PetPKInfoViewerMediator.NAMES.length)
         {
            facade.removeMediator(PetPKInfoViewerMediator.NAMES[_loc1_]);
            _loc1_++;
         }
         facade.removeMediator("RoleSkillViewerMediator1");
         facade.removeMediator("RoleSkillViewerMediator2");
         facade.removeMediator("RoleSkillViewerMediator3");
         facade.removeMediator("RoleSkillViewerMediator4");
         super.onRemove();
      }
      
      public function getBagPos() : Vector2D
      {
         var _loc1_:Point = null;
         if(!_bagPos)
         {
            _loc1_ = viewComponent.getBagPos();
            _bagPos = new Vector2D(_loc1_.x,_loc1_.y);
         }
         return _bagPos;
      }
      
      public function getLayer0() : Sprite
      {
         return UIBattleLayer(viewComponent).layer0;
      }
      
      public function getMagicWeaponPos() : Vector2D
      {
         var _loc1_:Point = null;
         if(!_magicWeaponPos)
         {
            _loc1_ = viewComponent.getMagicWeaonPos();
            _magicWeaponPos = new Vector2D(_loc1_.x,_loc1_.y);
         }
         return _magicWeaponPos;
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "nfPlayerInfoChange":
               getViewComponent().updateUserVo(param1.getBody());
               break;
            case "nfChangeToHorse":
               getViewComponent().changePetToHorse(param1.getBody());
               break;
            case "NF_ADD_ROLE_SKILL":
               getViewComponent().CreateSKillView(param1.getBody());
               break;
            case "nfAddNewPet":
               getViewComponent().CreatePetView(param1.getBody());
               break;
            case "NF_STAGE_CLEAR":
               getViewComponent().OnStageClear(param1.getBody());
               break;
            case "NF_TRANSING_TO_MONSTER":
               getViewComponent().TransingToMonster(param1.getBody());
               break;
            case "nfRemovePet":
               getViewComponent().RemovePet(param1.getBody());
               break;
            case "NF_ADD_OTHER_PLAYER_INFO":
               getViewComponent().addOtherPlayerInfo(param1.getBody());
               break;
            case "NF_UPDATE_TIME":
               getViewComponent().updateTime();
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["nfPlayerInfoChange","nfChangeToHorse","NF_TRANSING_TO_MONSTER","NF_ADD_ROLE_SKILL","nfAddNewPet","nfRemovePet","NF_STAGE_CLEAR","NF_ADD_OTHER_PLAYER_INFO","NF_UPDATE_TIME"];
      }
   }
}

