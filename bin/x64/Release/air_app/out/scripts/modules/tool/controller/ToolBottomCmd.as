package modules.tool.controller
{
   import models.GameData;
   import com.ywxgame.controller.BasicCommand;
   import com.ywxgame.models.manager.BagModelManager;
   import com.ywxgame.models.manager.FightPowerManager;
   import com.ywxgame.models.manager.FormationsManager;
   import com.ywxgame.models.manager.FunctionOpenManager;
   import com.ywxgame.models.manager.PetHorseManager;
   import flash.display.DisplayObject;
   import flash.display.SimpleButton;
   import models.managers.UserModelManager;
   import models.vo.module.ToolBottomVo;
   import models.vo.players.BagVO;
   import models.vo.players.Equipment;
   import modules.tool.ToolMainModule;
   import modules.tool.model.ToolProxy;
   import modules.utils.Unify;
   import org.puremvc.as3.interfaces.INotification;
   
   public class ToolBottomCmd extends BasicCommand
   {
      
      public function ToolBottomCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc9_:int = 0;
         var _loc8_:ToolBottomVo = null;
         var _loc2_:String = null;
         var _loc3_:SimpleButton = null;
         var _loc4_:ToolProxy = facade.retrieveProxy("ToolProxy") as ToolProxy;
         var _loc7_:ToolMainModule = param1.getBody() as ToolMainModule;
         var _loc6_:Array = Unify.vos("ToolBottom",false);
         var _loc5_:Array = [];
         Unify.arraySortByParam(_loc6_,"order");
         _loc9_ = 0;
         while(_loc9_ < _loc6_.length)
         {
            _loc8_ = _loc6_[_loc9_];
            _loc2_ = _loc8_.name;
            _loc3_ = _loc7_.getBtn(_loc2_);
            if((GameData.isDevelopLocal && _loc2_ == "formations") || FunctionOpenManager.getIns().isOpenByVo(_loc8_))
            {
               _loc5_.push(_loc3_);
            }
            else
            {
               switch(_loc2_)
               {
                  case "btn_fb":
                     if(hasMaigcweapon(_loc4_))
                     {
                        _loc5_.push(_loc3_);
                     }
                     break;
                  case "btn_cb":
                     if(hasWing(_loc4_))
                     {
                        _loc5_.push(_loc3_);
                     }
                     break;
                  case "btn_lc":
                     if(hasPet(_loc4_))
                     {
                        _loc5_.push(_loc3_);
                     }
                     break;
                  case "fairy":
                     if(hasFairy(_loc4_))
                     {
                        _loc5_.push(_loc3_);
                     }
                     break;
                  case "formations":
                     if(hasFormation(_loc4_))
                     {
                        _loc5_.push(_loc3_);
                     }
               }
               if(_loc5_.indexOf(_loc3_) == -1)
               {
                  _loc3_.visible = false;
               }
            }
            _loc9_++;
         }
         _loc5_.push(_loc7_.getLocalSaveButton());
         Unify.show(_loc5_);
         Unify.displayRank(_loc5_,_loc5_.length,8,0,421,522);
         var localSave:SimpleButton = _loc7_.getLocalSaveButton();
         if(_loc5_.length > 1)
         {
            var previous:DisplayObject = _loc5_[_loc5_.length - 2];
            localSave.x = previous.x + previous.width + 8;
            localSave.y = previous.y + previous.height - localSave.height;
            if(localSave.x + localSave.width > 920)
            {
               localSave.x = previous.x;
               localSave.y = previous.y - localSave.height - 6;
            }
         }
      }
      
      private function hasPet(param1:ToolProxy) : Boolean
      {
         return PetHorseManager.getIns().petNumber > 0;
      }
      
      private function hasMaigcweapon(param1:ToolProxy) : Boolean
      {
         if(param1.checkMaigcweapon)
         {
            return true;
         }
         return checkHasItem(BagModelManager.getIns().magicweapons,"amulet");
      }
      
      private function hasWing(param1:ToolProxy) : Boolean
      {
         if(param1.checkWing)
         {
            return true;
         }
         return checkHasItem(BagModelManager.getIns().wings,"wing");
      }
      
      private function hasFairy(param1:ToolProxy) : Boolean
      {
         if(param1.checkFairy)
         {
            return true;
         }
         return checkHasItem(BagModelManager.getIns().fairys,"fairy");
      }
      
      private function hasFormation(param1:ToolProxy) : Boolean
      {
         var _loc2_:int = 0;
         if(param1.checkFormation)
         {
            return true;
         }
         _loc2_ = FightPowerManager.getIns().getFightPowerByItemVo(FormationsManager.getIns().allItemVo);
         return _loc2_ > 0;
      }
      
      private function hasHalo(param1:ToolProxy) : Boolean
      {
         return true;
      }
      
      private function checkHasItem(param1:BagVO, param2:String) : Boolean
      {
         var equipment:Equipment;
         var hasEquip:Boolean;
         var bagVo:BagVO = param1;
         var part:String = param2;
         var checkEquipment:* = function(param1:Equipment):Boolean
         {
            switch(part)
            {
               case "wing":
                  return param1.wing != null;
               case "amulet":
                  return param1.amulet != null;
               case "fairy":
                  return param1.fairy != null;
               default:
                  return false;
            }
         };
         if(bagVo.itemNum > 0)
         {
            return true;
         }
         if(part == "wing")
         {
            if(BagModelManager.getIns().feathers.itemNum > 0)
            {
               return true;
            }
         }
         equipment = UserModelManager.getIns().playerUserVo1.equipments;
         hasEquip = checkEquipment(equipment);
         if(hasEquip)
         {
            return true;
         }
         if(Unify.hasP2)
         {
            equipment = UserModelManager.getIns().playerUserVo2.equipments;
            hasEquip = checkEquipment(equipment);
            return hasEquip;
         }
         return false;
      }
   }
}

