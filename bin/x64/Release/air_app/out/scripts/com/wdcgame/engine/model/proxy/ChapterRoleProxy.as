package com.wdcgame.engine.model.proxy
{
   import com.wdcgame.engine.actions.man.ActionState;
   import com.wdcgame.engine.model.RoleConfigVO;
   import com.wdcgame.engine.model.SkillConfigVO;
   import com.wdcgame.frame.ApplicationFacade;
   import models.constants.ResistType;
   
   public class ChapterRoleProxy extends BaseConfigProxy
   {
      
      public static const NAME:String = "ChapterRoleProxy";
      
      public function ChapterRoleProxy(param1:* = null, param2:String = "json")
      {
         super("ChapterRoleProxy",param1,param2);
      }
      
      public static function getConfigObjectById(param1:int) : Object
      {
         var _loc3_:ChapterRoleProxy = ApplicationFacade.getInstance().retrieveProxy("ChapterRoleProxy") as ChapterRoleProxy;
         return _loc3_.getData()[param1];
      }
      
      public static function getConfigById(param1:int) : RoleConfigVO
      {
         var _loc3_:int = 0;
         var _loc2_:SkillConfigVO = null;
         var _loc10_:int = 0;
         var _loc9_:String = null;
         var _loc5_:String = null;
         var _loc11_:int = 0;
         var _loc7_:Array = null;
         var _loc8_:ChapterRoleProxy = ApplicationFacade.getInstance().retrieveProxy("ChapterRoleProxy") as ChapterRoleProxy;
         var _loc4_:Object = _loc8_.getData()[param1];
         if(!_loc4_)
         {
            return null;
         }
         var _loc6_:RoleConfigVO = new RoleConfigVO();
         _loc6_.buildFromObject(_loc4_);
         _loc10_ = 0;
         while(_loc10_ < ResistType.Types.length)
         {
            _loc9_ = ResistType.Types[_loc10_];
            if(_loc9_)
            {
               if(isNaN(_loc6_[_loc9_]))
               {
                  _loc6_[_loc9_] = 0;
               }
            }
            _loc10_++;
         }
         var _loc12_:Array = ActionState.SKILL_NAMES.concat();
         _loc12_ = _loc12_.concat(ActionState.ATTACK_NAMES);
         _loc11_ = 0;
         while(_loc11_ < _loc12_.length)
         {
            _loc5_ = _loc12_[_loc11_];
            if(_loc6_.hasOwnProperty(_loc5_))
            {
               _loc3_ = int(_loc6_[_loc5_]);
               _loc2_ = SkillProxy.getConfigById(_loc3_);
               if(_loc2_)
               {
                  _loc6_.buildSkills(_loc2_,_loc5_);
               }
            }
            _loc11_++;
         }
         if(_loc4_.hasOwnProperty("skills"))
         {
            _loc7_ = String(_loc4_.skills).split(";");
            _loc11_ = 0;
            while(_loc11_ < _loc7_.length)
            {
               _loc3_ = int(_loc7_[_loc11_]);
               if(_loc3_ != 0)
               {
                  _loc2_ = SkillProxy.getConfigById(_loc3_);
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
               _loc11_++;
            }
         }
         _loc5_ = "appearSkill";
         if(_loc6_.hasOwnProperty(_loc5_))
         {
            _loc3_ = int(_loc6_[_loc5_]);
            _loc2_ = SkillProxy.getConfigById(_loc3_);
            if(_loc2_)
            {
               _loc6_.buildSkills(_loc2_,"appear");
            }
         }
         _loc5_ = "dieSkill";
         if(_loc6_.hasOwnProperty(_loc5_))
         {
            _loc3_ = int(_loc6_[_loc5_]);
            _loc2_ = SkillProxy.getConfigById(_loc3_);
            if(_loc2_)
            {
               _loc6_.buildSkills(_loc2_,"dead");
            }
         }
         _loc5_ = "protectSkill";
         if(_loc6_.hasOwnProperty(_loc5_))
         {
            _loc3_ = int(_loc6_[_loc5_]);
            _loc2_ = SkillProxy.getConfigById(_loc3_);
            if(_loc2_)
            {
               _loc6_.buildSkills(_loc2_,"protect");
            }
         }
         _loc5_ = "xpSkill";
         if(_loc6_.hasOwnProperty(_loc5_))
         {
            _loc3_ = int(_loc6_[_loc5_]);
            _loc2_ = SkillProxy.getConfigById(_loc3_);
            if(_loc2_)
            {
               _loc6_.buildSkills(_loc2_,"skillXp");
            }
         }
         return _loc6_;
      }
   }
}

