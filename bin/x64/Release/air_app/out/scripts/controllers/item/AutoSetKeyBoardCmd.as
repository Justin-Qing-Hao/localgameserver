package controllers.item
{
   import com.wdcgame.engine.actions.man.ActionState;
   import com.ywxgame.models.manager.SeverStoreManager;
   import models.vo.RequestVO;
   import models.vo.UserVO;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class AutoSetKeyBoardCmd extends SimpleCommand
   {
      
      private var data:Object;
      
      public function AutoSetKeyBoardCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         "CMD_AUTO_SET_KEYBOARD";
         data = param1.getBody();
         var _loc4_:UserVO = data.userVo;
         var _loc2_:int = -1;
         var _loc3_:int = -1;
         if(data.hasOwnProperty("skillId"))
         {
            _loc2_ = int(data.skillId);
         }
         if(data.hasOwnProperty("itemId"))
         {
            _loc3_ = int(data.itemId);
         }
         autoSetSkill(_loc4_,_loc2_,_loc3_);
      }
      
      private function autoSetSkill(param1:UserVO, param2:int, param3:int) : void
      {
         var _loc11_:int = 0;
         var _loc5_:String = null;
         var _loc8_:Boolean = false;
         var _loc10_:int = 0;
         var _loc7_:Object = {};
         var _loc6_:Array = [ActionState.SkillPassive,"skillXp"];
         if(param2 > 0)
         {
            _loc11_ = 1;
            while(_loc11_ <= 5)
            {
               _loc5_ = "skill" + _loc11_;
               if(param1.realTakeSkill[_loc5_] == null)
               {
                  param1.setTakeSkill(param2,-1,_loc5_);
                  break;
               }
               _loc11_++;
            }
         }
         else
         {
            _loc8_ = true;
            _loc11_ = 1;
            while(_loc11_ <= 2)
            {
               _loc5_ = "Item" + _loc11_;
               if(param1.realTakeSkill[_loc5_] == null)
               {
                  _loc10_ = 3 - _loc11_;
                  if(param1.realTakeSkill["Item" + _loc10_])
                  {
                     if(param1.realTakeSkill["Item" + _loc10_].itemId == param3)
                     {
                        _loc8_ = false;
                     }
                  }
                  if(_loc8_)
                  {
                     param1.setTakeSkill(-1,param3,_loc5_);
                  }
                  break;
               }
               _loc11_++;
            }
         }
         _loc11_ = 1;
         while(_loc11_ <= 5)
         {
            _loc5_ = "skill" + _loc11_;
            _loc6_.push(_loc5_);
            _loc11_++;
         }
         _loc11_ = 1;
         while(_loc11_ <= 2)
         {
            _loc5_ = "Item" + _loc11_;
            _loc6_.push(_loc5_);
            _loc11_++;
         }
         _loc11_ = 0;
         while(_loc11_ <= _loc6_.length)
         {
            _loc5_ = _loc6_[_loc11_];
            if(param1.realTakeSkill[_loc5_])
            {
               if(param1.realTakeSkill[_loc5_].skid > 0)
               {
                  _loc7_[_loc5_] = param1.realTakeSkill[_loc5_].skid;
               }
               else
               {
                  _loc7_[_loc5_] = param1.realTakeSkill[_loc5_].itemId;
               }
            }
            _loc11_++;
         }
         var _loc4_:int = -1;
         if(data.hasOwnProperty("index"))
         {
            _loc4_ = int(data.index);
         }
         var _loc9_:Object = {"key":SeverStoreManager.getIns().getKeyComplete("setKeyboard",_loc4_)};
         _loc9_.value = _loc7_;
         sendMessage("scene.userHandler.saveClientStore",null,_loc9_);
      }
      
      public function sendMessage(param1:String, param2:Function, param3:Object = null) : void
      {
         if(param3 == null)
         {
            param3 = {};
         }
         var _loc4_:RequestVO = new RequestVO(param1,param3,param2);
         facade.sendNotification("cmdRequestServer",_loc4_);
      }
   }
}

