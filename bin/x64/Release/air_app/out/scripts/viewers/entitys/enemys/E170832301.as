package viewers.entitys.enemys
{
   import com.wdcgame.engine.model.ManConfigVO;
   import com.wdcgame.engine.model.ManResourceVO;
   import com.wdcgame.engine.model.buff.BuffManager;
   import models.vo.PetUserVO;
   import models.vo.UserVO;
   import models.vo.pet.PetFacadeVo;
   import prefabs.scripts.HorseEntity;
   
   public class E170832301 extends HorseEntity
   {
      
      protected var trigg:Object;
      
      private var parUserVo:UserVO;
      
      public function E170832301(param1:Boolean, param2:ManConfigVO, param3:ManResourceVO, param4:Boolean, param5:Boolean, param6:int)
      {
         super(param1,param2,param3,param4,param5,param6);
      }
      
      override public function Awake() : void
      {
         var _loc2_:PetFacadeVo = null;
         super.Awake();
         this.trigg = {
            "type":"lessthanHP",
            "lessthanHPRatio":0.2,
            "triggerMax":1,
            "id":"pet" + this.userVo.Id,
            "buffIds":[8201601,1001801]
         };
         var _loc3_:PetUserVO = this.userVo as PetUserVO;
         if(_loc3_ && _loc3_.getFacadeVo())
         {
            _loc2_ = _loc3_.getFacadeVo();
            if(_loc2_.id == 239010012)
            {
               this.trigg.buffIds = [8201701,1001801];
            }
         }
         var _loc1_:Object = UserVO(this.userVo).getMagicTrigger(trigg.id);
         if(_loc1_)
         {
            this.trigg = _loc1_;
            this.trigg.curTrigger = _loc1_.curTrigger;
         }
      }
      
      override protected function doIn1Second() : void
      {
         var _loc3_:int = 0;
         super.doIn1Second();
         this.parUserVo = UserVO(this.userVo);
         var _loc2_:Object = this.trigg;
         if(!_loc2_.hasOwnProperty("curTrigger"))
         {
            _loc2_.curTrigger = 0;
         }
         var _loc1_:int = this.parUserVo.getMagicTriggerCount(_loc2_);
         _loc2_.curTrigger = _loc1_;
         if(_loc2_.curTrigger < _loc2_.triggerMax && _loc2_.triggerMax > 0 || _loc2_.triggerMax == -1)
         {
            if(_loc2_.type == "lessthanHP")
            {
               if(this.parUserVo && this.userVo.isDie == false && this.userVo.hp / this.userVo.hpMax <= _loc2_.lessthanHPRatio)
               {
                  _loc2_.curTrigger++;
                  parUserVo.addMagicTrigger(this.trigg);
                  _loc3_ = 0;
                  while(_loc3_ < this.trigg.buffIds.length)
                  {
                     BuffManager.getIns().createBuffs(this.trigg.buffIds[_loc3_],this,this);
                     _loc3_++;
                  }
               }
            }
         }
      }
   }
}

