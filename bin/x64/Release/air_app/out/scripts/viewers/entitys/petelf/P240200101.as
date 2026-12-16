package viewers.entitys.petelf
{
   import com.wdcgame.engine.actions.man.IBuff;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.entitys.CharEntity;
   import com.wdcgame.engine.model.ManConfigVO;
   import com.wdcgame.engine.model.ManResourceVO;
   import com.wdcgame.engine.model.SkillParam;
   import com.wdcgame.engine.model.buff.BuffManager;
   import com.wdcgame.engine.model.proxy.SkillProxy;
   import prefabs.scripts.PetelfEntity;
   
   public class P240200101 extends PetelfEntity
   {
      
      public function P240200101(param1:Boolean, param2:ManConfigVO, param3:ManResourceVO, param4:Boolean, param5:Boolean, param6:int)
      {
         super(param1,param2,param3,param4,param5,param6);
      }
      
      override public function ToAttack(param1:String, param2:String = null) : void
      {
         var _loc5_:Vector.<SkillParam> = undefined;
         var _loc7_:Object = null;
         var _loc3_:* = null;
         var _loc8_:Vector.<GameObject> = undefined;
         var _loc9_:int = 0;
         var _loc10_:int = 0;
         var _loc6_:CharEntity = null;
         var _loc4_:Number = NaN;
         super.ToAttack(param1,param2);
         if(param1 == "skill1")
         {
            _loc5_ = SkillProxy.BuildSKillParam(this.getSkillByAc(param1));
            if(this.getSkillByAc(param1))
            {
               _loc7_ = this.getSkillByAc(param1).custom;
               if(!_loc7_)
               {
                  return;
               }
            }
            _loc9_ = 0;
            _loc8_ = GameObject.FindGameObjectsByCampId(this.userVo.campId);
            _loc10_ = this.userVo.level;
            _loc9_ = 0;
            while(_loc9_ < _loc8_.length)
            {
               if(_loc8_[_loc9_].tags.indexOf("man") >= 0)
               {
                  if(_loc8_[_loc9_].getComponent(IBuff) != this)
                  {
                     _loc6_ = _loc8_[_loc9_].getComponent(CharEntity) as CharEntity;
                     if(_loc6_)
                     {
                        _loc4_ = _loc6_.userVo.hp / _loc6_.userVo.allhpMax;
                        if(_loc8_[_loc9_].tags.indexOf("player") > -1)
                        {
                           if(_loc4_ > _loc7_.hp_greaterthan.roleHp)
                           {
                              this.addBuffBySkill1(_loc7_.hp_greaterthan,_loc10_,_loc6_);
                           }
                           else if(_loc4_ <= _loc7_.hp_lessthan.roleHp)
                           {
                              this.addBuffBySkill1(_loc7_.hp_lessthan,_loc10_,_loc6_);
                           }
                        }
                        else if(_loc4_ > _loc7_.hp_greaterthan.hp)
                        {
                           this.addBuffBySkill1(_loc7_.hp_greaterthan,_loc10_,_loc6_);
                        }
                        else if(_loc4_ <= _loc7_.hp_lessthan.hp)
                        {
                           this.addBuffBySkill1(_loc7_.hp_lessthan,_loc10_,_loc6_);
                        }
                     }
                  }
               }
               _loc9_++;
            }
         }
      }
      
      private function addBuffBySkill1(param1:Object, param2:int, param3:CharEntity) : void
      {
         var _loc5_:int = 0;
         var _loc4_:int = 0;
         _loc5_ = 0;
         while(_loc5_ < param1.buffs.length)
         {
            _loc4_ = int(param1.buffs[_loc5_]);
            _loc4_ = _loc4_ * 100 + int((param2 - 1) / param1.buffLevInterval) + 1;
            BuffManager.getIns().createBuffs(_loc4_,this.gameObject,param3);
            _loc5_++;
         }
      }
   }
}

