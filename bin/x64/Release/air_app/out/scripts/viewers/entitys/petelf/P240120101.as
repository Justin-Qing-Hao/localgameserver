package viewers.entitys.petelf
{
   import com.wdcgame.engine.model.ManConfigVO;
   import com.wdcgame.engine.model.ManResourceVO;
   import com.wdcgame.engine.model.buff.BuffVO;
   import com.wdcgame.utils.SimpleTextLog;
   import prefabs.scripts.PetelfEntity;
   
   public class P240120101 extends PetelfEntity
   {
      
      public function P240120101(param1:Boolean, param2:ManConfigVO, param3:ManResourceVO, param4:Boolean, param5:Boolean, param6:int)
      {
         super(param1,param2,param3,param4,param5,param6);
      }
      
      override public function updateBuffVo(param1:BuffVO) : void
      {
         var _loc2_:Number = NaN;
         super.updateBuffVo(param1);
         if(param1 && param1.type == 19)
         {
            SimpleTextLog.getIns().log2("b.value  1===",param1.value);
            _loc2_ = this.getRatio();
            this.userVo.updatePropertyByBuff(-param1.value,"dmgRate");
            param1.value *= _loc2_;
            SimpleTextLog.getIns().log2("b.value  2===",param1.value,_loc2_);
            this.userVo.updatePropertyByBuff(param1.value,"dmgRate");
         }
      }
      
      protected function getRatio() : Number
      {
         return 0.8 + (1 - this.userVo.hp / this.userVo.allhpMax) * 0.45;
      }
   }
}

