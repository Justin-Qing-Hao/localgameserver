package com.wdcgame.engine.managers
{
   import com.wdcgame.engine.model.SkillConfigVO;
   import com.wdcgame.engine.model.TakeSkillParam;
   import com.wdcgame.engine.model.proxy.SkillProxy;
   import com.wdcgame.utils.Singleton;
   import com.ywxgame.models.manager.SeverStoreManager;
   import controllers.ClickRoleHead;
   import flash.utils.Dictionary;
   import models.configs.CommonConfig;
   import models.managers.CGModelManager;
   import models.vo.UserVO;
   import models.vo.module.ChangeJobVo;
   import models.vo.module.ItemVoManager;
   import modules.utils.CreateComponent;
   import modules.utils.Unify;
   
   public class SkillModelManager extends Singleton
   {
      
      private var _skillConfigDict:Dictionary = new Dictionary();
      
      private var _skillNum:int = 0;
      
      private var _skillInsID:uint = 0;
      
      public function SkillModelManager()
      {
         super();
      }
      
      public static function getIns() : SkillModelManager
      {
         return Singleton.getIns(SkillModelManager);
      }
      
      public function init(param1:Dictionary) : void
      {
         _skillConfigDict = param1;
      }
      
      public function getSkillConfigVOByID(param1:Number, param2:Boolean = false) : SkillConfigVO
      {
         if(CGModelManager.isUse)
         {
            return CGModelManager.getIns().getConfigVoById(param1,"Skill");
         }
         var _loc3_:SkillConfigVO = _skillConfigDict[param1];
         if(!_loc3_ || param2)
         {
            _loc3_ = SkillProxy.getConfigById(param1);
            if(!param2)
            {
               _skillConfigDict[param1] = _loc3_;
            }
         }
         if(_loc3_ && _loc3_.level < 1)
         {
            _loc3_.level = 1;
         }
         return _loc3_;
      }
      
      public function isOpenJob2(param1:int) : Boolean
      {
         var _loc5_:int = 0;
         var _loc4_:ChangeJobVo = null;
         var _loc2_:int = Unify.getRoleFrame(param1);
         var _loc3_:Array = Unify.vos("ChangeJob");
         _loc5_ = 0;
         while(_loc5_ < _loc3_.length)
         {
            _loc4_ = _loc3_[_loc5_];
            if(_loc2_ == Unify.getRoleFrame(_loc4_.id))
            {
               return _loc4_.isOpen == 1;
            }
            _loc5_++;
         }
         return false;
      }
      
      public function get hasDisableSkill() : Boolean
      {
         var _loc7_:int = 0;
         _loc7_ = 0;
         var _loc2_:Array = CommonConfig.pvpDisableSkills.split(";");
         var _loc6_:UserVO = Unify.u1;
         var _loc4_:int = SeverStoreManager.getIns().getTeamSelect();
         if(_loc4_ == 2)
         {
            _loc6_ = Unify.u2;
         }
         var _loc1_:Object = SeverStoreManager.getIns().getDsKeyBoardByIndex(_loc4_ - 1);
         if(Unify.objLength(_loc1_) > 0)
         {
            _loc7_ = 0;
            while(_loc7_ < _loc2_.length)
            {
               for each(var _loc3_:String in _loc1_)
               {
                  if(_loc3_ == _loc2_[_loc7_])
                  {
                     CreateComponent.createAutoWarnBar("",3,848);
                     return false;
                  }
               }
               _loc7_++;
            }
         }
         else
         {
            for each(var _loc5_:TakeSkillParam in _loc6_.realTakeSkill)
            {
               if(_loc5_)
               {
                  _loc7_ = 0;
                  while(_loc7_ < _loc2_.length)
                  {
                     if(_loc5_.skid == _loc2_[_loc7_])
                     {
                        CreateComponent.createAutoWarnBar("",3,848);
                        return false;
                     }
                     _loc7_++;
                  }
               }
            }
         }
         return true;
      }
      
      public function getSecretSkill(param1:int) : Object
      {
         var _loc2_:Object = ClickRoleHead.userVo.secretSkill;
         return _loc2_[param1];
      }
      
      public function getSecretSkillChild(param1:int) : Object
      {
         var _loc4_:Object = null;
         var _loc3_:Object = ClickRoleHead.userVo.secretSkill;
         for(var _loc2_:String in _loc3_)
         {
            _loc4_ = _loc3_[_loc2_];
            if(_loc4_[param1])
            {
               return _loc4_[param1];
            }
         }
         return null;
      }
      
      public function special(param1:SkillConfigVO, param2:int) : String
      {
         var _loc3_:int = 0;
         var _loc5_:Array = null;
         var _loc6_:int = 0;
         var _loc4_:String = "";
         if(param1.id == 1104120)
         {
            _loc3_ = param1.level;
            _loc4_ += "（";
            _loc5_ = [1104311,1104312];
            _loc6_ = 0;
            while(_loc6_ < _loc5_.length)
            {
               param1 = ItemVoManager.getIns().getSkillVo(_loc5_[_loc6_]);
               _loc4_ += param1.consumeMP[_loc3_ + param2];
               if(_loc6_ == 0)
               {
                  _loc4_ += " | ";
               }
               _loc6_++;
            }
            _loc4_ += "）";
         }
         return _loc4_;
      }
   }
}

