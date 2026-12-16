package models.vo
{
   import com.wdcgame.engine.actions.man.ActionState;
   import com.wdcgame.engine.model.RoleConfigVO;
   import com.wdcgame.engine.model.SkillConfigVO;
   import flash.utils.Dictionary;
   import models.vo.players.ItemVo;
   
   public class WeaponSpiritUserVO extends UserVO
   {
      
      public var itemvo:ItemVo;
      
      public function WeaponSpiritUserVO()
      {
         super();
      }
      
      public static function buildFormConfigVo(param1:RoleConfigVO) : UserVO
      {
         var _loc5_:int = 0;
         var _loc3_:String = null;
         var _loc2_:WeaponSpiritUserVO = new WeaponSpiritUserVO();
         _loc2_.buildFromObject(param1.cloneToObject());
         _loc2_.charId = param1.id;
         _loc2_.configVo = param1;
         _loc2_.hatred = new Dictionary();
         _loc2_.hp = _loc2_.hpMax;
         _loc2_.mp = _loc2_.mpMax;
         for each(var _loc4_:SkillConfigVO in _loc2_.configVo.skills)
         {
            if(_loc4_.level == 0)
            {
               _loc4_.level = 1;
            }
         }
         _loc5_ = 0;
         while(_loc5_ < ActionState.ATTACK_NAMES.length)
         {
            _loc3_ = ActionState.ATTACK_NAMES[_loc5_];
            if(param1.hasOwnProperty(_loc3_))
            {
               _loc2_.setTakeSkill(param1[_loc3_],-1,_loc3_);
            }
            _loc5_++;
         }
         _loc2_.setTakeSkill(param1["skill1"],-1,"skill1");
         _loc2_.setTakeSkill(param1["skill2"],-1,"skill2");
         _loc2_.setTakeSkill(param1["skill3"],-1,"skill3");
         _loc2_.setTakeSkill(param1["skill4"],-1,"skill4");
         _loc2_.setTakeSkill(param1["skill5"],-1,"skill5");
         _loc2_.setTakeSkill(param1["appearSkill"],-1,"appear");
         _loc2_.setTakeSkill(param1["dieSkill"],-1,"dead");
         _loc2_.setTakeSkill(param1["protectSkill"],-1,"protect");
         return _loc2_;
      }
   }
}

