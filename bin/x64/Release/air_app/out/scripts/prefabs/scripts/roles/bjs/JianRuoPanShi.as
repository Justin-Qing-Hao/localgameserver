package prefabs.scripts.roles.bjs
{
   import com.wdcgame.engine.display.ComponentBase;
   import com.wdcgame.engine.model.SkillConfigVO;
   import com.wdcgame.engine.model.buff.BuffConfigVO;
   import com.wdcgame.engine.model.buff.BuffManager;
   import com.wdcgame.utils.MathUtils;
   import models.managers.BattleModelManager;
   import prefabs.scripts.ManEntity;
   
   public class JianRuoPanShi extends ComponentBase
   {
      
      private var skc:SkillConfigVO;
      
      public var panShiPowerMax:int;
      
      public var panShiPowerRe1Sec:Number;
      
      public var panShiPowerReHurtFactor:int;
      
      public var panShiPowerReBlock:int;
      
      public var panShiPowerRePerfectBlock:int;
      
      private var panShiBuffId:Number;
      
      private var pvpRatio:Number;
      
      private var _currentPower:Number = 0;
      
      private var _isUsing:Boolean;
      
      private var _useTime:Number;
      
      public function JianRuoPanShi(param1:SkillConfigVO, param2:Boolean)
      {
         super();
         this.skc = param1;
         panShiPowerMax = this.skc.custom.panShiPowerMax;
         panShiPowerRe1Sec = this.skc.custom.panShiPowerRe1Sec;
         panShiPowerReHurtFactor = this.skc.custom.panShiPowerReHurtFactor;
         panShiPowerReBlock = this.skc.custom.panShiPowerReBlock;
         panShiPowerRePerfectBlock = this.skc.custom.panShiPowerRePerfectBlock;
         panShiBuffId = this.skc.custom.panShiBuffId;
         pvpRatio = 1;
         if(this.skc.custom.hasOwnProperty("pvpRatio") && param2)
         {
            pvpRatio = this.skc.custom.pvpRatio;
         }
      }
      
      public function get isUsing() : Boolean
      {
         return _isUsing;
      }
      
      public function get isPowerFull() : Boolean
      {
         return getPowerPercent() >= 1;
      }
      
      public function get currentPower() : Number
      {
         return _currentPower;
      }
      
      override protected function doIn1Second() : void
      {
         super.doIn1Second();
         var _loc1_:Number = this.panShiPowerRe1Sec;
         if(BattleModelManager.getIns().levelInfo && BattleModelManager.getIns().levelInfo.Config.closeRoleAllSkill)
         {
            _loc1_ = 0;
         }
         AddPower(_loc1_);
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         var _loc2_:BuffConfigVO = null;
         super.doInAdvance(param1);
         if(this._isUsing)
         {
            _useTime += param1;
            _loc2_ = BuffManager.getIns().getBuffConfigById(this.panShiBuffId);
            this._currentPower = (1 - _useTime / _loc2_.totalTime) * this.panShiPowerMax;
            if(this._currentPower <= 0)
            {
               this._currentPower = 0;
               this._isUsing = false;
            }
         }
      }
      
      public function AddPower(param1:Number) : void
      {
         if(_isUsing)
         {
            return;
         }
         this._currentPower += param1 * this.pvpRatio;
         if(this._currentPower >= this.panShiPowerMax)
         {
            this._currentPower = this.panShiPowerMax;
         }
      }
      
      public function AddPowerByBlock() : void
      {
         AddPower(this.panShiPowerReBlock);
      }
      
      public function AddPowerByPerfectBlock() : void
      {
         AddPower(this.panShiPowerRePerfectBlock);
      }
      
      public function Release() : void
      {
         BuffManager.getIns().createBuffs(this.panShiBuffId,this.gameObject.getComponent(ManEntity) as ManEntity,this.gameObject.getComponent(ManEntity) as ManEntity);
         _useTime = 0;
         this._isUsing = true;
      }
      
      public function getPowerPercent() : Number
      {
         var _loc1_:Number = this._currentPower / this.panShiPowerMax;
         return MathUtils.decimal(_loc1_,2);
      }
   }
}

