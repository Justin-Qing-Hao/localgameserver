package com.ywxgame.models.manager
{
   import com.wdcgame.engine.actions.man.ActionState;
   import com.wdcgame.engine.model.RoleConfigVO;
   import com.wdcgame.frame.ApplicationFacade;
   import com.wdcgame.utils.Singleton;
   import controllers.ClickRoleHead;
   import models.GameData;
   import models.managers.UserModelManager;
   import models.proxys.RequestProxy;
   import models.vo.GameDataSystemData;
   import models.vo.RequestVO;
   import models.vo.UserVO;
   import models.vo.module.ItemVoManager;
   import modules.systemSet.model.SystemData;
   import modules.systemSet.model.SystemVo;
   import modules.utils.Unify;
   
   public class SeverStoreManager extends Singleton
   {
      
      public static const KEY_SETKEYBOARD:String = "setKeyboard";
      
      public static const KEY_SETKEYBOARD_DS:String = "setKeyboard_ds";
      
      public static const KEY_NOT_JOIN:String = "setNotJoin";
      
      public static const KEY_TEAM_SELECT:String = "setTeamSelect";
      
      private var _data:Object;
      
      private var _isNotJoin:int;
      
      private var _isTeamSelect:int;
      
      public function SeverStoreManager()
      {
         super();
      }
      
      public static function getIns() : SeverStoreManager
      {
         return Singleton.getIns(SeverStoreManager);
      }
      
      public function initData(param1:Object) : void
      {
         this._data = param1;
         setKeyBoard();
         setNotJoin();
         setTeamSelect();
         setSystemData();
      }
      
      public function getFightIndex() : int
      {
         return this._isNotJoin == 1 ? 2 : 1;
      }
      
      public function getIsJoin() : int
      {
         return this._isNotJoin;
      }
      
      private function setNotJoin() : void
      {
         var _loc1_:Object = data[this.getJointKey()];
         if(_loc1_)
         {
            this._isNotJoin = _loc1_.pNum;
         }
         else
         {
            this._isNotJoin = 0;
         }
      }
      
      public function SetNotJoinValue(param1:int) : void
      {
         this._isNotJoin = param1;
      }
      
      public function getJointKey() : String
      {
         return RecordUserManager.getIns().currentRecordVo._id + "-" + "setNotJoin";
      }
      
      public function getTeamSelect() : int
      {
         if(_isNotJoin == 0)
         {
            return 1;
         }
         return _isNotJoin == 2 ? 1 : 2;
      }
      
      private function setTeamSelect() : void
      {
         var _loc1_:Object = data[this.getTeamSelectKey()];
         if(_loc1_)
         {
            this._isTeamSelect = _loc1_.pNum;
         }
         else
         {
            this._isTeamSelect = 0;
         }
      }
      
      public function SetTeamSelectValue(param1:int) : void
      {
         this._isTeamSelect = param1;
      }
      
      public function getTeamSelectKey() : String
      {
         return RecordUserManager.getIns().currentRecordVo._id + "-" + "setTeamSelect";
      }
      
      public function get data() : Object
      {
         return _data;
      }
      
      public function getKeyComplete(param1:String, param2:int = -1) : String
      {
         var _loc4_:int = param2 >= 0 ? param2 : ClickRoleHead.index;
         return RecordUserManager.getIns().currentRecordVo._id + "-" + param1 + "-" + _loc4_;
      }
      
      private function getKeyCompleteByKeyPNum(param1:String, param2:int) : String
      {
         return RecordUserManager.getIns().currentRecordVo._id + "-" + param1 + "-" + param2;
      }
      
      private function setKeyBoard() : void
      {
         var _loc1_:Object = data[getKeyCompleteByKeyPNum("setKeyboard",0)];
         var _loc2_:UserVO = UserModelManager.getIns().playerUserVo1;
         if(_loc1_)
         {
            setKeyBoardByUserVo(_loc2_,_loc1_);
         }
         else
         {
            setWuShuang(_loc2_);
         }
         _loc1_ = data[getKeyCompleteByKeyPNum("setKeyboard",1)];
         _loc2_ = UserModelManager.getIns().playerUserVo2;
         if(_loc1_)
         {
            if(_loc2_)
            {
               setKeyBoardByUserVo(_loc2_,_loc1_);
            }
         }
         else if(_loc2_)
         {
            setWuShuang(_loc2_);
         }
      }
      
      public function set dsKeyBoard(param1:Object) : void
      {
         data[getKeyComplete("setKeyboard_ds")] = param1;
      }
      
      public function get dsKeyBoard() : Object
      {
         return data[getKeyComplete("setKeyboard_ds")];
      }
      
      public function getDsKeyBoardByIndex(param1:int) : Object
      {
         return data[getKeyComplete("setKeyboard_ds",param1)];
      }
      
      public function setWuShuang(param1:UserVO) : void
      {
         var _loc3_:RoleConfigVO = ItemVoManager.getIns().getRoleVo(param1.charId);
         var _loc2_:Array = _loc3_.defaultSkill.split(";");
         param1.setTakeSkill(_loc2_[0],-1,ActionState.SkillPassive);
         param1.setTakeSkill(_loc2_[1],-1,"skillXp");
      }
      
      private function setKeyBoardByUserVo(param1:UserVO, param2:Object) : void
      {
         var _loc3_:int = 0;
         var _loc5_:Object = null;
         for(var _loc4_:String in param2)
         {
            _loc3_ = int(param2[_loc4_]);
            if(ItemVoManager.getIns().getSkillVo(_loc3_))
            {
               param1.setTakeSkill(_loc3_,-1,_loc4_);
            }
            else if(ItemVoManager.getIns().hasConfigVoById(_loc3_))
            {
               param1.setTakeSkill(-1,_loc3_,_loc4_);
            }
            else
            {
               _loc5_ = {
                  "uid":GameData.uid,
                  "name":_loc4_,
                  "id":_loc3_,
                  "error":"找不到技能或道具ID"
               };
               _loc5_["rid"] = RecordUserManager.getIns().currentRecordVo._id;
               Unify.saveLogToSever(_loc5_);
            }
         }
      }
      
      public function getSystemDataKey() : String
      {
         return "systemSet_" + GameData.uid;
      }
      
      private function setSystemData() : void
      {
         var _loc2_:SystemVo = null;
         var _loc1_:Object = data[getSystemDataKey()];
         GameDataSystemData.systemData = new SystemData();
         if(_loc1_)
         {
            _loc2_ = new SystemVo();
            _loc2_.buildFromObject(_loc1_);
            GameDataSystemData.systemData.initData(_loc2_);
         }
      }
      
      public function saveServerData(param1:String, param2:Object) : void
      {
         var _loc4_:String = JSON.stringify(param2);
         var _loc3_:RequestProxy = new RequestProxy();
         _loc3_.sendMessage("scene.userHandler.saveClientStore",null,{
            "key":param1,
            "value":_loc4_
         });
         _data[param1] = _loc4_;
      }
      
      public function getServerData(param1:String) : Object
      {
         var _loc2_:String = _data[param1];
         var _loc3_:Object = {};
         try
         {
            _loc3_ = JSON.parse(_loc2_);
         }
         catch(e:*)
         {
         }
         return _loc3_;
      }
      
      public function getBossDialog() : Object
      {
         var _loc1_:String = RecordUserManager.getIns().currentRecordVo._id + "-BossDialog";
         if(!data[_loc1_])
         {
            data[_loc1_] = {};
         }
         if(typeof data[_loc1_] == "string")
         {
            data[_loc1_] = {};
         }
         return data[_loc1_];
      }
      
      public function saveBossDialog() : void
      {
         var _loc3_:String = RecordUserManager.getIns().currentRecordVo._id + "-BossDialog";
         var _loc1_:Object = data[_loc3_];
         if(typeof _loc1_ == "string")
         {
            _loc1_ = {};
         }
         var _loc2_:RequestVO = new RequestVO("scene.userHandler.saveClientStore",{
            "key":_loc3_,
            "value":_loc1_
         });
         ApplicationFacade.getInstance().sendNotification("cmdRequestServer",_loc2_);
      }
   }
}

