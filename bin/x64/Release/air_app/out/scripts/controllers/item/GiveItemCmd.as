package controllers.item
{
   import com.ywxgame.models.manager.ActivityManager;
   import com.ywxgame.models.manager.BagModelManager;
   import com.ywxgame.models.manager.BuffSceneManager;
   import com.ywxgame.models.manager.DailyTaskManager;
   import com.ywxgame.models.manager.EveryDaySetting;
   import com.ywxgame.models.manager.GrowthManager;
   import com.ywxgame.models.manager.HWManager;
   import com.ywxgame.models.manager.PetHorseManager;
   import models.managers.UserModelManager;
   import models.vo.UserVO;
   import models.vo.module.ItemVoManager;
   import models.vo.module.PropVo;
   import modules.utils.prop.ItemType;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class GiveItemCmd extends SimpleCommand
   {
      
      public function GiveItemCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var selectedBagType:String = BagModelManager.getIns().type;
         var _loc3_:Array = null;
         var _loc6_:int = 0;
         var _loc5_:Object = null;
         var _loc2_:PropVo = null;
         "CMD_GIVE_ITEM";
         var _loc4_:Object = param1.getBody();
         if(_loc4_.hasOwnProperty("give"))
         {
            _loc3_ = _loc4_.give;
            _loc6_ = 0;
            while(_loc6_ < _loc3_.length)
            {
               _loc5_ = _loc3_[_loc6_];
               if(_loc5_.type == "coin")
               {
                  switch(_loc5_.subType)
                  {
                     case "exp":
                        UserModelManager.getIns().addExp(_loc5_.count,0,0,_loc4_.from);
                        break;
                     case "dailyTaskExp":
                        DailyTaskManager.getIns().addExp(_loc5_.count);
                        break;
                     case "holidayMoney":
                        HWManager.getIns().addMoney(_loc5_.count);
                        break;
                     case "growthExp":
                        GrowthManager.getIns().addMoney(_loc5_.count);
                        break;
                     case "duelPoint":
                        ActivityManager.getIns().addCampDuelPoint(_loc5_.count);
                     default:
                        UserModelManager.getIns().updateMoney(_loc5_.subType,_loc5_.count,1);
                  }
               }
               else if(ItemType.isSeven(_loc5_.type))
               {
                  BagModelManager.getIns().type = _loc5_.type;
                  _loc5_.id = _loc5_.subType;
                  if(_loc5_.type == "item")
                  {
                     if(BagModelManager.getIns().getIsConsumeItemById(_loc5_.id))
                     {
                        _loc5_.isConsume = 1;
                     }
                     _loc2_ = ItemVoManager.getIns().getPropVoById(_loc5_.id);
                     if(_loc2_.isBattle == 1)
                     {
                        setKeyboadyByUserVo(UserModelManager.getIns().playerUserVo1,_loc5_.id,0);
                        setKeyboadyByUserVo(UserModelManager.getIns().playerUserVo2,_loc5_.id,1);
                     }
                  }
                  _loc5_.isNew = true;
                  if(_loc5_.data)
                  {
                     _loc5_.data.isNew = true;
                  }
                  BagModelManager.getIns().addItemByObj(_loc5_);
               }
               else if(_loc5_.type == "pet" || _loc5_.type == "petEgg")
               {
                  PetHorseManager.getIns().addItem(_loc5_.data);
               }
               else if(_loc5_.type == "petAttr")
               {
                  var _loc7_:* = _loc5_.subType;
                  if("petEXP" === _loc7_)
                  {
                     if(_loc5_.pet)
                     {
                        PetHorseManager.getIns().updateItem(_loc5_);
                     }
                     else
                     {
                        UserModelManager.getIns().addFightPetExp(_loc5_.count,_loc5_.index + 1);
                     }
                  }
               }
               else if(_loc5_.type == "buff")
               {
                  BuffSceneManager.getIns().initData(_loc5_.data);
               }
               _loc6_++;
            }
         }
         BagModelManager.getIns().type = selectedBagType;
         EveryDaySetting.getIns().initData(_loc4_);
         facade.sendNotification("UPDATE_LIGHT_EFFECT");
         facade.sendNotification("BAG_ADD_ITEM");
      }
      
      private function setKeyboadyByUserVo(param1:UserVO, param2:int, param3:int) : void
      {
         if(param1)
         {
            facade.sendNotification("CMD_AUTO_SET_KEYBOARD",{
               "userVo":param1,
               "itemId":param2,
               "index":param3
            });
         }
      }
   }
}

