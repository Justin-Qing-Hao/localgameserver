package viewers.entitys.enemys
{
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.model.ManConfigVO;
   import com.wdcgame.engine.model.ManResourceVO;
   import com.wdcgame.engine.model.buff.BuffManager;
   import models.vo.UserVO;
   import prefabs.scripts.MonsterEntity;
   
   public class E970101 extends MonsterEntity
   {
      
      public function E970101(param1:Boolean, param2:ManConfigVO, param3:ManResourceVO, param4:Boolean, param5:Boolean, param6:int)
      {
         super(param1,param2,param3,param4,param5,param6);
      }
      
      override public function Awake() : void
      {
         super.Awake();
         this.gameObject.zSort = -1;
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         var _loc2_:Number = NaN;
         var _loc5_:GameObject = null;
         var _loc4_:E970102 = null;
         super.doInAdvance(param1);
         var _loc3_:UserVO = this.userVo as UserVO;
         if(_loc3_.currPowerNum < _loc3_.configVo.powerMax)
         {
            _loc2_ = Math.abs(_loc3_.totalHurtDamage / this.userVo.allhpMax);
            if(_loc2_ >= 0.05)
            {
               _loc3_.totalHurtDamage = -(_loc2_ - 0.05) * this.userVo.allhpMax;
               UserVO(this.userVo).UpdatePower(1);
               if(_loc3_.currPowerNum >= this.userVo.configVo.powerMax)
               {
                  _loc5_ = GameFrame.battleModelManager.getEntityByCharId(970102) as GameObject;
                  if(_loc5_)
                  {
                     _loc4_ = _loc5_.getComponent(E970102) as E970102;
                     if(_loc4_)
                     {
                        BuffManager.getIns().createBuffs(18005101,this.gameObject,_loc4_);
                     }
                  }
               }
            }
         }
      }
   }
}

