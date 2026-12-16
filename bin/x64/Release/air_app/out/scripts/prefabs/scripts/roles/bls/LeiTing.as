package prefabs.scripts.roles.bls
{
   import com.wdcgame.engine.display.ComponentBase;
   import com.wdcgame.engine.entitys.CharEntity;
   import com.wdcgame.engine.model.SkillConfigVO;
   import com.wdcgame.engine.model.buff.BuffManager;
   import com.wdcgame.utils.MathUtils;
   import models.vo.UserVO;
   import prefabs.scripts.ManEntity;
   
   public class LeiTing extends ComponentBase
   {
      
      public var powerMax:int;
      
      public var oldPowerMax:int;
      
      public var subPowerFactor:int;
      
      private var _isUsing:Boolean;
      
      private var _useTime:Number;
      
      private var skc:SkillConfigVO;
      
      private var yinBuffs:Array;
      
      private var yangBuffs:Array;
      
      private var powerCd:Number;
      
      private var _currentPower:int;
      
      private var userVo:UserVO;
      
      private var char:CharEntity;
      
      public function LeiTing(param1:SkillConfigVO, param2:UserVO, param3:CharEntity)
      {
         super();
         this.char = param3;
         this.userVo = param2;
         this.skc = param1;
         if(this.skc.custom)
         {
            powerMax = this.skc.custom.powerMax || 100;
            this.oldPowerMax = powerMax;
            yinBuffs = this.skc.custom.yinBuffs;
            yangBuffs = this.skc.custom.yangBuffs;
            powerCd = this.skc.custom.powerCd;
            this.userVo.configVo.powerMax = powerMax;
         }
      }
      
      public function AddPower(param1:int) : void
      {
         if(_isUsing && param1 > 0)
         {
            return;
         }
         this._currentPower += param1;
         if(this._currentPower >= this.powerMax)
         {
            this._currentPower = this.powerMax;
         }
         if(this._currentPower < 0)
         {
            this._currentPower = 0;
         }
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         super.doInAdvance(param1);
         if(this._isUsing)
         {
            _useTime += param1;
            this._currentPower = (1 - _useTime / powerCd) * this.powerMax;
            if(this._currentPower <= 0)
            {
               this._currentPower = 0;
               this._isUsing = false;
            }
         }
         else if(getPowerPercent() >= 1)
         {
         }
      }
      
      public function Release(param1:Boolean) : void
      {
         var _loc3_:int = 0;
         var _loc2_:Array = this.yangBuffs;
         if(param1)
         {
            _loc2_ = this.yinBuffs;
         }
         _loc3_ = 0;
         while(_loc3_ < _loc2_.length)
         {
            BuffManager.getIns().createBuffs(_loc2_[_loc3_],this.gameObject.getComponent(ManEntity) as ManEntity,this.gameObject.getComponent(ManEntity) as ManEntity);
            _loc3_++;
         }
         _useTime = 0;
         this._isUsing = true;
      }
      
      public function get isUsing() : Boolean
      {
         return _isUsing;
      }
      
      public function get isPowerFull() : Boolean
      {
         return getPowerPercent() >= 1 || isUsing;
      }
      
      public function get currentPower() : int
      {
         return _currentPower;
      }
      
      public function getPowerPercent() : Number
      {
         var _loc1_:Number = this.currentPower / this.powerMax;
         return MathUtils.decimal(_loc1_,2);
      }
   }
}

