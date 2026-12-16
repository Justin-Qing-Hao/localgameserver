package viewers.entitys.fairy
{
   import com.wdcgame.display.components.BuffEffectEntity;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.entitys.CharEntity;
   import com.wdcgame.engine.entitys.EntityBase;
   import com.wdcgame.engine.model.AttackInfoVO;
   import com.wdcgame.engine.model.ManConfigVO;
   import com.wdcgame.engine.model.ManResourceVO;
   import com.wdcgame.engine.model.SkillParam;
   import com.wdcgame.engine.model.buff.BuffManager;
   import com.wdcgame.engine.model.buff.BuffVO;
   import com.wdcgame.utils.SimpleTextLog;
   import prefabs.scripts.FairyEntity;
   
   public class F190120001 extends FairyEntity
   {
      
      private var _isAddAttackInfo:Boolean;
      
      private var _atts:Array = [];
      
      private var _huDunBuff:BuffVO;
      
      private var _buffEff:BuffEffectEntity;
      
      public function F190120001(param1:Boolean, param2:ManConfigVO, param3:ManResourceVO, param4:Boolean, param5:Boolean, param6:int)
      {
         super(param1,param2,param3,param4,param5,param6);
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         super.doInAdvance(param1);
         if(CurrentState == "skill1")
         {
            _isAddAttackInfo = true;
         }
         else if(_isAddAttackInfo)
         {
            _isAddAttackInfo = false;
            cal();
            _atts.length = 0;
         }
      }
      
      private function cal() : void
      {
         var _loc6_:Object = null;
         var _loc8_:int = 0;
         var _loc9_:int = 0;
         var _loc4_:GameObject = null;
         var _loc3_:CharEntity = null;
         var _loc7_:BuffVO = null;
         if(this.getSkillByAc("skill1"))
         {
            _loc6_ = this.getSkillByAc("skill1").custom;
            if(!_loc6_)
            {
               return;
            }
         }
         var _loc5_:int = 0;
         _loc8_ = 0;
         while(_loc8_ < _atts.length)
         {
            _loc5_ += _atts[_loc8_].damageValue;
            _loc8_++;
         }
         SimpleTextLog.getIns().log2("damage===",_loc5_);
         if(_loc5_ < 1)
         {
            return;
         }
         var _loc1_:Number = Number(_loc6_.buffId);
         var _loc2_:Vector.<GameObject> = GameObject.FindGameObjectsWithTag("player");
         _loc9_ = 0;
         while(_loc9_ < _loc2_.length)
         {
            _loc4_ = _loc2_[_loc9_];
            if(_loc4_ && _loc4_.campId == this.gameObject.campId)
            {
               _loc3_ = _loc4_.getComponent(CharEntity) as CharEntity;
               BuffManager.getIns().createBuffs(_loc1_,this,_loc3_);
               _loc7_ = BuffManager.getIns().getEntityBuffByBuffConfigId(_loc3_,_loc1_);
               if(_loc7_)
               {
                  _loc7_.value = _loc5_ * _loc6_.ratio;
               }
            }
            _loc9_++;
         }
      }
      
      override public function onAttacked(param1:SkillParam, param2:EntityBase, param3:AttackInfoVO) : void
      {
         super.onAttacked(param1,param2,param3);
         if(param1 && param1.skillConfig.actionName == "skill1")
         {
            _atts.push(param3);
         }
      }
   }
}

