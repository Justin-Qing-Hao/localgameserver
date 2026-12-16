package com.wdcgame.engine.model.proxy
{
   import com.wdcgame.engine.actions.man.ActionState;
   import com.wdcgame.engine.model.RoleConfigVO;
   import com.wdcgame.engine.model.SkillConfigVO;
   import com.wdcgame.frame.ApplicationFacade;
   
   public class DungeonTryPlayProxy extends BaseConfigProxy
   {
      
      public static const NAME:String = "DungeonTryPlayProxy";
      
      public function DungeonTryPlayProxy(param1:* = null, param2:String = "json")
      {
         super("DungeonTryPlayProxy",param1,param2);
      }
      
      public static function getJsonDataByRoleId_Lev(param1:int, param2:int) : Object
      {
         var _loc4_:DungeonTryPlayProxy = ApplicationFacade.getInstance().retrieveProxy("DungeonTryPlayProxy") as DungeonTryPlayProxy;
         for each(var _loc3_:Object in _loc4_.getData())
         {
            if(_loc3_.roleId == param1 && _loc3_.level == param2)
            {
               return _loc3_;
            }
         }
         return null;
      }
      
      public static function getJsonDataByRoleId(param1:int) : Object
      {
         var _loc3_:DungeonTryPlayProxy = ApplicationFacade.getInstance().retrieveProxy("DungeonTryPlayProxy") as DungeonTryPlayProxy;
         for each(var _loc2_:Object in _loc3_.getData())
         {
            if(_loc2_.roleId == param1)
            {
               return _loc2_;
            }
         }
         return null;
      }
      
      public static function getConfigById(param1:int) : RoleConfigVO
      {
         var _loc3_:int = 0;
         var _loc2_:SkillConfigVO = null;
         var _loc5_:String = null;
         var _loc7_:DungeonTryPlayProxy = ApplicationFacade.getInstance().retrieveProxy("DungeonTryPlayProxy") as DungeonTryPlayProxy;
         if(!_loc7_)
         {
            return null;
         }
         var _loc4_:Object = _loc7_.getData()[param1];
         if(!_loc4_)
         {
            return null;
         }
         var _loc6_:RoleConfigVO = new RoleConfigVO();
         _loc6_.buildFromObject(_loc4_);
         var _loc8_:int = 0;
         _loc8_ = 0;
         while(_loc8_ < ActionState.ATTACK_NAMES.length)
         {
            _loc5_ = ActionState.ATTACK_NAMES[_loc8_];
            if(_loc6_.hasOwnProperty(_loc5_))
            {
               _loc3_ = int(_loc6_[_loc5_]);
               _loc2_ = SkillProxy.getConfigById(_loc3_);
               if(_loc2_)
               {
                  _loc6_.buildSkills(_loc2_,_loc5_);
                  _loc2_.level = 1;
               }
            }
            _loc8_++;
         }
         _loc8_ = 0;
         while(_loc8_ < ActionState.SKILL_NAMES.length)
         {
            _loc5_ = ActionState.SKILL_NAMES[_loc8_];
            if(_loc6_.hasOwnProperty(_loc5_))
            {
               _loc3_ = int(_loc6_[_loc5_]);
               _loc2_ = SkillProxy.getConfigById(_loc3_);
               if(_loc2_)
               {
                  _loc2_.level = _loc4_[_loc5_ + "Lev"];
                  _loc6_.buildSkills(_loc2_,_loc5_);
               }
            }
            _loc8_++;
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
   }
}

