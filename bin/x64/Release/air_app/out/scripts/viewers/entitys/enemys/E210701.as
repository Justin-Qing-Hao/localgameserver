package viewers.entitys.enemys
{
   import com.wdcgame.engine.model.ManConfigVO;
   import com.wdcgame.engine.model.ManResourceVO;
   import com.wdcgame.engine.model.buff.BuffManager;
   import models.vo.UserVO;
   import prefabs.scripts.MonsterEntity;
   
   public class E210701 extends MonsterEntity
   {
      
      private var initPower:int;
      
      private var poweCd:Number;
      
      private var currCd:Number = 0;
      
      private var addPower_afterAddBuff:int = 0;
      
      private var addBuffs0:Array;
      
      private var addBuffs10:Array;
      
      private var currAddPower:int = 0;
      
      public function E210701(param1:Boolean, param2:ManConfigVO, param3:ManResourceVO, param4:Boolean, param5:Boolean, param6:int)
      {
         super(param1,param2,param3,param4,param5,param6);
      }
      
      override public function Awake() : void
      {
         super.Awake();
         if(this.manConfig.custom)
         {
            initPower = this.manConfig.custom.initPower;
            poweCd = this.manConfig.custom.powerCd;
            addBuffs0 = this.manConfig.custom.addBuffs0;
            addBuffs10 = this.manConfig.custom.addBuffs10;
            addPower_afterAddBuff = this.manConfig.custom.addPower_afterAddBuff;
         }
         else
         {
            initPower = 5;
            poweCd = 5;
            addBuffs0 = [];
            addBuffs10 = [];
         }
         UserVO(this.userVo).UpdatePower(initPower);
         UserVO(this.userVo).entityAtkFunc = this.calAtk;
      }
      
      private function calAtk(param1:int) : int
      {
         return (Math.max(5,UserVO(this.userVo).getPower(false)) / 20 + 0.75) * param1;
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         var _loc4_:int = 0;
         var _loc3_:int = 0;
         super.doInAdvance(param1);
         var _loc2_:UserVO = this.userVo as UserVO;
         if(this.GetPowerFull() && this.currCd == 0)
         {
            _loc2_.canNotUpdatePower = true;
            this.currCd = this.poweCd;
            this.currAddPower = -this.addPower_afterAddBuff;
            _loc4_ = 0;
            while(_loc4_ < this.addBuffs10.length)
            {
               BuffManager.getIns().createBuffs(this.addBuffs10[_loc4_],this,this,null,null);
               _loc4_++;
            }
         }
         else if(_loc2_.getPower(false) == 0 && this.currCd == 0)
         {
            _loc2_.canNotUpdatePower = true;
            this.currCd = this.poweCd;
            this.currAddPower = this.addPower_afterAddBuff;
            _loc3_ = 0;
            while(_loc3_ < this.addBuffs0.length)
            {
               BuffManager.getIns().createBuffs(this.addBuffs0[_loc3_],this,this,null,null);
               _loc3_++;
            }
         }
         if(this.currCd > 0)
         {
            this.currCd -= param1;
            if(this.currCd <= 0)
            {
               this.currCd = 0;
               _loc2_.canNotUpdatePower = false;
               _loc2_.UpdatePower(this.currAddPower);
            }
         }
      }
   }
}

