package viewers.entitys.enemys
{
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.model.ManConfigVO;
   import com.wdcgame.engine.model.ManResourceVO;
   import com.wdcgame.engine.model.SkillConfigVO;
   import com.wdcgame.engine.model.buff.BuffManager;
   import com.wdcgame.engine.model.buff.BuffVO;
   
   public class E171431301 extends E171421201
   {
      
      private var _stacks:Array = [];
      
      public function E171431301(param1:Boolean, param2:ManConfigVO, param3:ManResourceVO, param4:Boolean, param5:Boolean, param6:int)
      {
         super(param1,param2,param3,param4,param5,param6);
      }
      
      override public function advanceTime(param1:Number) : void
      {
         var _loc2_:int = 0;
         super.advanceTime(param1);
         _loc2_ = _stacks.length - 1;
         while(_loc2_ >= 0)
         {
            _stacks[_loc2_] -= param1;
            if(_stacks[_loc2_] <= 0)
            {
               _stacks.splice(_loc2_,1);
            }
            _loc2_--;
         }
      }
      
      override public function GetAddDamageByHpPerByHurt(param1:Number, param2:SkillConfigVO) : Number
      {
         var _loc5_:Number = NaN;
         var _loc4_:BuffVO = null;
         if(this._stacks.length < 4)
         {
            _loc5_ = GameFrame.battleModelManager.getRandom("");
            if(_loc5_ <= 0.5)
            {
               this._stacks.push(5);
               _loc4_ = BuffManager.getIns().getEntityBuffByBuffConfigId(this,99004001);
               if(!_loc4_ || !_loc4_.childrens || _loc4_ && _loc4_.childrens && _loc4_.childrens.length + 1 < 4)
               {
                  BuffManager.getIns().createBuffs(99004001,this,this);
               }
            }
         }
         var _loc3_:Number = 1;
         if(this._stacks.length > 0)
         {
            _loc3_ = this._stacks.length * 0.024;
            _loc3_ = this.getRatio() * _loc3_;
            _loc3_ = 1 - _loc3_;
         }
         return _loc3_;
      }
   }
}

