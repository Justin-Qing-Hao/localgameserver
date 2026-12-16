package modules.systemSet
{
   import models.managers.CommandModelManager;
   import modules.BasicMediator;
   import modules.systemSet.view.HelpView;
   import modules.systemSet.view.MoreSetMediator;
   import modules.systemSet.view.ShowSetMediator;
   import modules.systemSet.view.SoundSetMediator;
   import modules.utils.Unify;
   
   public class SystemSetMediator extends BasicMediator
   {
      
      private var viewer:SystemSetModule;
      
      private var helpView:HelpView;
      
      public function SystemSetMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         viewer = param2 as SystemSetModule;
      }
      
      override protected function initStartupCommand() : void
      {
         facade.registerMediator(new SoundSetMediator("SOUND_SET_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new ShowSetMediator("SHOW_SET_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new MoreSetMediator("MORE_SET_MEDIATOR",viewComponent,moduleName));
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         viewer.removeCover();
         var _loc3_:IMediator = facade.retrieveMediator("SOUND_SET_MEDIATOR");
         if(_loc3_)
         {
            var _loc4_:Object = _loc3_.getViewComponent();
            if(_loc4_)
            {
               if(_loc4_.parent)
               {
                  _loc4_.removeFromParent();
               }
            }
         }
         _loc3_ = facade.retrieveMediator("SHOW_SET_MEDIATOR");
         if(_loc3_)
         {
            _loc4_ = _loc3_.getViewComponent();
            if(_loc4_)
            {
               if(_loc4_.parent)
               {
                  _loc4_.removeFromParent();
               }
            }
         }
         _loc3_ = facade.retrieveMediator("MORE_SET_MEDIATOR");
         if(_loc3_)
         {
            _loc4_ = _loc3_.getViewComponent();
            if(_loc4_)
            {
               if(_loc4_.parent)
               {
                  _loc4_.removeFromParent();
               }
            }
         }
         super.buttonHandler(param1);
         switch(param1)
         {
            case "btn_jxyx":
               removeMySelf();
               break;
            case "btn_fhdt":
               goMap();
               break;
            case "btn_sysz":
               openSound();
               break;
            case "btn_xssz":
               openShow();
               break;
            case "btn_xxsz":
               openMore();
               break;
            case "btn_yxbz":
               openHelp();
               break;
            case "btn_ejmm":
               openPassword();
               break;
            case "btn_fhzcd":
               goMainMenu();
               break;
            case "btn_zctz":
               goAgainFight();
         }
      }
      
      private function goMap() : void
      {
         CommandModelManager.finishBattleByMenu();
         CommandModelManager.exitBattle();
         removeMySelf();
         CommandModelManager.gtoToLastTown();
      }
      
      private function goMainMenu() : void
      {
         if(Unify.hasCdTime("Mediator",6))
         {
            return;
         }
         CommandModelManager.finishBattleByMenu();
         CommandModelManager.exitBattle();
         facade.sendNotification("CMD_WANT_GO_WHERE",null,"menu");
         removeMySelf();
      }
      
      private function openSound() : void
      {
         facade.sendNotification("OPEN_SOUND_SET");
      }
      
      private function openShow() : void
      {
         facade.sendNotification("OPEN_SHOW_SET");
      }
      
      private function openMore() : void
      {
         facade.sendNotification("OPEN_MORE_SET");
      }
      
      private function openHelp() : void
      {
         removeMySelf();
         facade.sendNotification("CMD_CREATE_MODULE",null,"gameHelp");
      }
      
      private function openPassword() : void
      {
         removeMySelf();
         facade.sendNotification("CMD_CREATE_MODULE",{"type":"home"},"secondPassword");
      }
      
      private function goAgainFight() : void
      {
         removeMySelf();
         CommandModelManager.GotoReplay();
      }
      
      override public function onRemove() : void
      {
         facade.removeMediator("SOUND_SET_MEDIATOR");
         facade.removeMediator("SHOW_SET_MEDIATOR");
         facade.removeMediator("MORE_SET_MEDIATOR");
         viewer.removeFromParent(true);
         viewer = null;
         super.onRemove();
      }
   }
}

