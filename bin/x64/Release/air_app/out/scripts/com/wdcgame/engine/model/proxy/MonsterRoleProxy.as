package com.wdcgame.engine.model.proxy
{
   import com.wdcgame.engine.actions.man.ActionState;
   import com.wdcgame.engine.model.RoleConfigVO;
   import com.wdcgame.engine.model.SkillConfigVO;
   import com.wdcgame.frame.ApplicationFacade;
   
   public class MonsterRoleProxy extends BaseConfigProxy
   {
      
      public static const NAME:String = "MonsterRoleProxy";
      
      public function MonsterRoleProxy(param1:* = null, param2:String = "json")
      {
         super("MonsterRoleProxy",param1,param2);
      }
      
      public static function getConfigObjectById(param1:int) : Object
      {
         var _loc3_:MonsterRoleProxy = ApplicationFacade.getInstance().retrieveProxy("MonsterRoleProxy") as MonsterRoleProxy;
         return _loc3_.getData()[param1];
      }
      
      public static function getConfigById(param1:int) : RoleConfigVO
      {
         var _loc3_:int = 0;
         var _loc2_:SkillConfigVO = null;
         var _loc5_:String = null;
         var _loc8_:int = 0;
         var _loc7_:MonsterRoleProxy = ApplicationFacade.getInstance().retrieveProxy("MonsterRoleProxy") as MonsterRoleProxy;
         var _loc4_:Object = _loc7_.getData()[param1];
         if(!_loc4_)
         {
            return null;
         }
         var _loc6_:RoleConfigVO = new RoleConfigVO();
         _loc6_.buildFromObject(_loc4_);
         var _loc9_:Array = ActionState.SKILL_NAMES.concat();
         _loc9_ = _loc9_.concat(ActionState.ATTACK_NAMES);
         _loc8_ = 0;
         while(_loc8_ < _loc9_.length)
         {
            _loc5_ = _loc9_[_loc8_];
            if(_loc6_.hasOwnProperty(_loc5_))
            {
               _loc3_ = int(_loc6_[_loc5_]);
               _loc2_ = SkillProxy.getConfigById(_loc3_);
               if(_loc2_)
               {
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
         return _loc6_;
      }
   }
}

