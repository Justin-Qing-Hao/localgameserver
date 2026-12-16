package viewers.entitys.enemys
{
   import com.wdcgame.engine.entitys.EntityBase;
   import com.wdcgame.engine.model.AttackInfoVO;
   import com.wdcgame.engine.model.ManConfigVO;
   import com.wdcgame.engine.model.ManResourceVO;
   import com.wdcgame.engine.model.SkillParam;
   import com.wdcgame.engine.model.buff.BuffManager;
   import com.wdcgame.engine.model.buff.BuffVO;
   import prefabs.scripts.ManEntity;
   import prefabs.scripts.MonsterEntity;
   
   public class E960901 extends MonsterEntity
   {
      
      private var _currHurt:ManEntity;
      
      public function E960901(param1:Boolean, param2:ManConfigVO, param3:ManResourceVO, param4:Boolean, param5:Boolean, param6:int)
      {
         super(param1,param2,param3,param4,param5,param6);
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         super.doInAdvance(param1);
         this.checkBuff(this._currHurt);
      }
      
      override public function onAttacked(param1:SkillParam, param2:EntityBase, param3:AttackInfoVO) : void
      {
         super.onAttacked(param1,param2,param3);
         this._currHurt = param2 as ManEntity;
         this.checkBuff(this._currHurt);
      }
      
      private function checkBuff(param1:ManEntity) : void
      {
         var _loc11_:int = 0;
         var _loc7_:BuffVO = null;
         var _loc8_:int = 0;
         var _loc4_:int = 99002401;
         var _loc5_:int = 99002501;
         var _loc3_:Array = [];
         var _loc9_:Array = [];
         var _loc2_:Vector.<BuffVO> = BuffManager.getIns().getEntityBuffs(param1);
         _loc11_ = 0;
         while(_loc11_ < _loc2_.length)
         {
            _loc7_ = _loc2_[_loc11_];
            if(_loc7_)
            {
               if(_loc7_.config.id == _loc4_)
               {
                  _loc3_.push(_loc7_);
               }
               else if(_loc7_.config.id == _loc5_)
               {
                  _loc9_.push(_loc7_);
               }
            }
            _loc11_++;
         }
         var _loc6_:Array = [];
         var _loc10_:int = 0;
         if(_loc3_.length >= 2)
         {
            _loc10_ = 5023801;
            _loc6_ = _loc6_.concat(_loc3_);
         }
         else if(_loc9_.length >= 2)
         {
            _loc10_ = 5023901;
            _loc6_ = _loc6_.concat(_loc9_);
         }
         else if(_loc3_.length == 1 && _loc9_.length == 1)
         {
            _loc10_ = 2006301;
            _loc6_ = _loc6_.concat(_loc3_);
            _loc6_ = _loc6_.concat(_loc9_);
         }
         if(_loc10_ > 0)
         {
            _loc8_ = 0;
            while(_loc8_ < _loc6_.length)
            {
               BuffManager.getIns().delBuff(_loc6_[_loc8_]);
               _loc8_++;
            }
            BuffManager.getIns().createBuffs(_loc10_,this,param1);
         }
      }
   }
}

