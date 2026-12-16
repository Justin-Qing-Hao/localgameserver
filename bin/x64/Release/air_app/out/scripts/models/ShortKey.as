package models
{
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.IDelete;
   import com.wdcgame.frame.ApplicationFacade;
   import flash.display.Stage;
   import flash.events.KeyboardEvent;
   import flash.text.TextField;
   import flash.utils.Dictionary;
   import models.managers.ModelManager;
   import models.vo.UserVO;
   import modules.utils.CreateComponent;
   import viewers.container.BattleMapBase;
   
   public class ShortKey implements IDelete
   {
      
      public static var Enabled:Boolean = true;
      
      private var _currKey:uint;
      
      private var _key:uint;
      
      private var moduleNames:Dictionary;
      
      public function ShortKey()
      {
         super();
         var _loc1_:Stage = GameFrame.stage;
         _loc1_.addEventListener("keyDown",onKeyDown);
         _loc1_.addEventListener("keyUp",onKeyUp);
         moduleNames = new Dictionary();
         moduleNames[67] = "backpack";
         moduleNames[78] = "magicWeapon";
         moduleNames[66] = "petHorse";
         moduleNames[86] = "skill";
         moduleNames[77] = "systemSet";
      }
      
      protected function onKeyUp(param1:KeyboardEvent) : void
      {
      }
      
      protected function onKeyDown(param1:KeyboardEvent) : void
      {
         var _loc4_:int = 0;
         var _loc2_:UserVO = null;
         if(!Enabled)
         {
            return;
         }
         if(GameFrame.stage.focus != null)
         {
            if(GameFrame.stage.focus is TextField)
            {
               return;
            }
         }
         _key = param1.keyCode;
         if(GameFrame.battleModelManager.levelInfo && GameFrame.battleModelManager.levelInfo.isMultiplayer)
         {
            return;
         }
         if(GameFrame.battleModelManager.levelInfo && GameFrame.battleModelManager.levelInfo.Config.fixedAttribute)
         {
            if(_key != 77)
            {
               return;
            }
         }
         if(GameFrame.battleModelManager.levelInfo && GameFrame.battleModelManager.levelInfo.Config.fixedUserAttribute)
         {
            if(!GameFrame.battleModelManager.levelInfo.Config.canTakeItem)
            {
               return;
            }
            if(!(_key == 81 || _key == 69))
            {
               return;
            }
         }
         if(GameFrame.battleModelManager.levelInfo && GameFrame.battleModelManager.levelInfo.Config.isPk())
         {
            return;
         }
         if(GameFrame.battleModelManager.levelInfo && GameFrame.battleModelManager.levelInfo.Config.isPetPk())
         {
            return;
         }
         if(GameFrame.battleModelManager.levelInfo && GameFrame.battleModelManager.levelInfo.Config.isPetLeiTai())
         {
            return;
         }
         if(GameFrame.battleModelManager.levelInfo && GameFrame.battleModelManager.levelInfo.Config.isPetBrawl())
         {
            return;
         }
         if(GameFrame.battleModelManager.levelInfo && GameFrame.battleModelManager.levelInfo.Config.isPetTower())
         {
            return;
         }
         if(GameFrame.battleModelManager.levelInfo && GameFrame.battleModelManager.levelInfo.Config.isUnionBoss())
         {
            return;
         }
         if(GameFrame.battleModelManager.levelInfo && GameFrame.battleModelManager.levelInfo.Config.isWorldBoss())
         {
            return;
         }
         if(GameFrame.battleModelManager.levelInfo && GameFrame.battleModelManager.levelInfo.isLoadingAsset)
         {
            return;
         }
         if(GameFrame.battleModelManager.levelInfo && GameFrame.battleModelManager.levelInfo.isXingDou)
         {
            return;
         }
         if(ModelManager.getCanOpenBag() == false)
         {
            return;
         }
         if(BattleMapBase.Ins && BattleMapBase.Ins.started == false)
         {
            return;
         }
         if(GameFrame.battleModelManager.levelInfo && (GameFrame.battleModelManager.levelInfo.Config.isChapter() || GameFrame.battleModelManager.levelInfo.Config.isHetiBattle()))
         {
            if(_key != 77)
            {
               return;
            }
         }
         if(GameFrame.current.isPaused && _key != _currKey)
         {
            if(_key == 67 && this.checkModuleIsOpen(67))
            {
               _currKey = _key;
            }
            else if(_key == 86 && this.checkModuleIsOpen(86))
            {
               _currKey = _key;
            }
            else if(_key == 66 && this.checkModuleIsOpen(66))
            {
               _currKey = _key;
            }
            else if(_key == 78 && this.checkModuleIsOpen(78))
            {
               _currKey = _key;
            }
            else
            {
               if(!(_key == 77 && this.checkModuleIsOpen(77)))
               {
                  return;
               }
               _currKey = _key;
            }
         }
         if(GameFrame.current.isPaused && _key == _currKey)
         {
            ApplicationFacade.getInstance().sendNotification("CLOSE_MODULE");
            _currKey = 0;
            return;
         }
         var _loc3_:Boolean = checkModule1IsOpen();
         if(_loc3_)
         {
            return;
         }
         if(param1.keyCode == 67)
         {
            ApplicationFacade.getInstance().sendNotification("CMD_CLICK_BATTLE_BOTTOM_BUTTON",{"name":"btn_bb"});
            _currKey = 67;
         }
         else if(param1.keyCode == 66)
         {
            ApplicationFacade.getInstance().sendNotification("CMD_CLICK_BATTLE_BOTTOM_BUTTON",{"name":"btn_lc"});
            _currKey = 66;
         }
         else if(param1.keyCode == 86)
         {
            _loc4_ = 0;
            while(_loc4_ < GameFrame.battleModelManager.levelInfo.users.length)
            {
               _loc2_ = GameFrame.battleModelManager.levelInfo.users[_loc4_] as UserVO;
               if(_loc2_ && _loc2_.isTransforming && _loc2_.isMe)
               {
                  CreateComponent.createAutoWarnBar("变身状态下不能打开界面");
                  return;
               }
               _loc4_++;
            }
            ApplicationFacade.getInstance().sendNotification("CMD_CLICK_BATTLE_BOTTOM_BUTTON",{"name":"btn_zz"});
            _currKey = 86;
         }
         else if(param1.keyCode == 78)
         {
            ApplicationFacade.getInstance().sendNotification("CMD_CLICK_BATTLE_BOTTOM_BUTTON",{"name":"btn_fb"});
            _currKey = 78;
         }
         else if(param1.keyCode == 77)
         {
            ApplicationFacade.getInstance().sendNotification("CMD_CLICK_BATTLE_BOTTOM_BUTTON",{"name":"btn_sz"});
            _currKey = 77;
         }
      }
      
      private function checkModuleIsOpen(param1:uint) : Boolean
      {
         var _loc2_:String = null;
         for(var _loc3_:String in moduleNames)
         {
            _loc2_ = moduleNames[_loc3_];
            if(ApplicationFacade.getInstance().hasMediator(_loc2_))
            {
               return _loc3_ == String(param1);
            }
         }
         return false;
      }
      
      private function checkModule1IsOpen() : Boolean
      {
         var _loc1_:String = null;
         for(var _loc2_:String in moduleNames)
         {
            _loc1_ = moduleNames[_loc2_];
            if(ApplicationFacade.getInstance().hasMediator(_loc1_))
            {
               return true;
            }
         }
         return false;
      }
      
      public function Destroy() : void
      {
         var _loc1_:Stage = GameFrame.stage;
         _loc1_.removeEventListener("keyDown",onKeyDown);
         _loc1_.removeEventListener("keyUp",onKeyUp);
      }
   }
}

