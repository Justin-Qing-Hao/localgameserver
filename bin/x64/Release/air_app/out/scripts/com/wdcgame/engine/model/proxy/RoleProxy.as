package com.wdcgame.engine.model.proxy
{
   import com.wdcgame.engine.actions.man.ActionState;
   import com.wdcgame.engine.managers.SkillModelManager;
   import com.wdcgame.engine.model.RoleConfigVO;
   import com.wdcgame.engine.model.SkillConfigVO;
   import com.wdcgame.frame.ApplicationFacade;
   
   public class RoleProxy extends BaseConfigProxy
   {
      
      public static const NAME:String = "RoleProxy";
      
      public function RoleProxy(param1:* = null, param2:String = "json")
      {
         super("RoleProxy",param1,param2);
      }
      
      public static function getConfigById(param1:int) : RoleConfigVO
      {
         var _loc3_:int = 0;
         var _loc2_:SkillConfigVO = null;
         var _loc5_:String = null;
         var _loc7_:Array = null;
         var _loc8_:RoleProxy = ApplicationFacade.getInstance().retrieveProxy("RoleProxy") as RoleProxy;
         if(!_loc8_)
         {
            return null;
         }
         var _loc4_:Object = _loc8_.getData()[param1];
         if(!_loc4_)
         {
            return null;
         }
         var _loc6_:RoleConfigVO = new RoleConfigVO();
         _loc6_.buildFromObject(_loc4_);
         var _loc9_:int = 0;
         _loc9_ = 0;
         while(_loc9_ < ActionState.ATTACK_NAMES.length)
         {
            _loc5_ = ActionState.ATTACK_NAMES[_loc9_];
            if(_loc6_.hasOwnProperty(_loc5_))
            {
               _loc3_ = int(_loc6_[_loc5_]);
               _loc2_ = SkillModelManager.getIns().getSkillConfigVOByID(_loc3_,true);
               if(_loc2_)
               {
                  _loc6_.buildSkills(_loc2_,_loc5_);
               }
            }
            _loc9_++;
         }
         if(_loc4_.hasOwnProperty("skills"))
         {
            _loc7_ = String(_loc4_.skills).split(";");
            _loc9_ = 0;
            while(_loc9_ < _loc7_.length)
            {
               _loc3_ = int(_loc7_[_loc9_]);
               if(_loc3_ != 0)
               {
                  _loc2_ = SkillModelManager.getIns().getSkillConfigVOByID(_loc3_,true);
                  _loc5_ = _loc2_.actionName;
                  if(!_loc5_)
                  {
                     _loc5_ = String(_loc3_);
                  }
                  if(_loc2_)
                  {
                     _loc6_.buildSkills(_loc2_,_loc5_);
                  }
               }
               _loc9_++;
            }
         }
         else
         {
            _loc9_ = 0;
            while(_loc9_ < ActionState.SKILL_NAMES.length)
            {
               _loc5_ = ActionState.SKILL_NAMES[_loc9_];
               if(_loc6_.hasOwnProperty(_loc5_))
               {
                  _loc3_ = int(_loc6_[_loc5_]);
                  _loc2_ = SkillModelManager.getIns().getSkillConfigVOByID(_loc3_,true);
                  if(_loc2_)
                  {
                     _loc6_.buildSkills(_loc2_,_loc5_);
                  }
               }
               _loc9_++;
            }
         }
         _loc5_ = "appearSkill";
         if(_loc6_.hasOwnProperty(_loc5_))
         {
            _loc3_ = int(_loc6_[_loc5_]);
            _loc2_ = SkillModelManager.getIns().getSkillConfigVOByID(_loc3_,true);
            if(_loc2_)
            {
               _loc6_.buildSkills(_loc2_,"appear");
            }
         }
         _loc5_ = "dieSkill";
         if(_loc6_.hasOwnProperty(_loc5_))
         {
            _loc3_ = int(_loc6_[_loc5_]);
            _loc2_ = SkillModelManager.getIns().getSkillConfigVOByID(_loc3_,true);
            if(_loc2_)
            {
               _loc6_.buildSkills(_loc2_,"dead");
            }
         }
         _loc5_ = "protectSkill";
         if(_loc6_.hasOwnProperty(_loc5_))
         {
            _loc3_ = int(_loc6_[_loc5_]);
            _loc2_ = SkillModelManager.getIns().getSkillConfigVOByID(_loc3_,true);
            if(_loc2_)
            {
               _loc6_.buildSkills(_loc2_,"protect");
            }
         }
         if(!_loc6_.name)
         {
            throw new Error();
         }
         if(!_loc6_.resourceId)
         {
            throw new Error();
         }
         return _loc6_;
      }
      
      public static function getJsonById(param1:int) : Object
      {
         var _loc3_:RoleProxy = ApplicationFacade.getInstance().retrieveProxy("RoleProxy") as RoleProxy;
         if(!_loc3_)
         {
            return null;
         }
         return _loc3_.getData()[param1];
      }
   }
}

