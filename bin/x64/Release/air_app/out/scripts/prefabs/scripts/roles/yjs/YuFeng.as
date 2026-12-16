package prefabs.scripts.roles.yjs
{
   import com.wdcgame.engine.display.ComponentBase;
   import com.wdcgame.engine.model.SkillConfigVO;
   import com.wdcgame.engine.model.buff.BuffConfigVO;
   import com.wdcgame.engine.model.buff.BuffManager;
   import com.wdcgame.utils.MathUtils;
   import prefabs.scripts.ManEntity;
   
   public class YuFeng extends ComponentBase
   {
      
      private var skc:SkillConfigVO;
      
      public var powerMax:int;
      
      public var fixedAdditional:Number;
      
      public var AtkAddPowerFactor:int;
      
      public var subPowerFactor:int;
      
      public var powMaxBuffId:Array;
      
      public var AddPowerSkills:Array;
      
      private var _currentPower:int = 0;
      
      private var _isUsing:Boolean;
      
      private var _useTime:Number;
      
      public function YuFeng(param1:SkillConfigVO)
      {
         var _loc2_:int = 0;
         super();
         this.skc = param1;
         if(this.skc.custom)
         {
            powerMax = this.skc.custom.yuFengPowerMax;
            fixedAdditional = this.skc.custom.yuFengFixedAdditional;
            powMaxBuffId = this.skc.custom.yuFengPowMaxBuffId.split(";");
            AtkAddPowerFactor = this.skc.custom.yuFengAtkAddPowerFactor;
            subPowerFactor = this.skc.custom.yuFengSubPowerFactor;
            AddPowerSkills = String(this.skc.custom.yuFengAddPowerSkills).split(";");
         }
         else
         {
            powerMax = 5;
            fixedAdditional = 0.05;
            powMaxBuffId = [56000101];
            AtkAddPowerFactor = 1;
            subPowerFactor = 1;
            AddPowerSkills = ["1004010","1004020","1004030","1004040"];
         }
         _loc2_ = 0;
         while(_loc2_ < AddPowerSkills.length)
         {
            AddPowerSkills[_loc2_] = int(AddPowerSkills[_loc2_]);
            _loc2_++;
         }
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         var _loc2_:BuffConfigVO = null;
         super.doInAdvance(param1);
         if(this._isUsing)
         {
            _useTime += param1;
            _loc2_ = BuffManager.getIns().getBuffConfigById(Number(this.powMaxBuffId[0]));
            this._currentPower = (1 - _useTime / _loc2_.totalTime) * this.powerMax;
            if(this._currentPower <= 0)
            {
               this._currentPower = 0;
               this._isUsing = false;
            }
         }
      }
      
      public function Release() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < this.powMaxBuffId.length)
         {
            BuffManager.getIns().createBuffs(Number(this.powMaxBuffId[_loc1_]),this.gameObject.getComponent(ManEntity) as ManEntity,this.gameObject.getComponent(ManEntity) as ManEntity);
            _loc1_++;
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
         return getPowerPercent() >= 1;
      }
      
      public function get currentPower() : int
      {
         return _currentPower;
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
      
      public function getPowerPercent() : Number
      {
         var _loc1_:Number = this._currentPower / this.powerMax;
         return MathUtils.decimal(_loc1_,2);
      }
   }
}

