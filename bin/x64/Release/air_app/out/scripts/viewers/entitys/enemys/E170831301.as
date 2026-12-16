package viewers.entitys.enemys
{
   import com.wdcgame.engine.model.ManConfigVO;
   import com.wdcgame.engine.model.ManResourceVO;
   import com.wdcgame.engine.model.buff.BuffManager;
   import models.vo.PetUserVO;
   import models.vo.UserVO;
   import models.vo.pet.PetFacadeVo;
   import prefabs.scripts.MonsterEntity;
   
   public class E170831301 extends MonsterEntity
   {
      
      protected var trigg:Object;
      
      private var parUserVo:UserVO;
      
      public function E170831301(param1:Boolean, param2:ManConfigVO, param3:ManResourceVO, param4:Boolean, param5:Boolean, param6:int)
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
            "buffIds":[8201501,1001801]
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
      
      private function ttt() : void
      {
         var _loc1_:Number = this.userVo.hpMax * 0.9;
         this.userVo.updateHP(-_loc1_,false,"");
      }
      
      override protected function doIn1Second() : void
      {
         super.doIn1Second();
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         var _loc4_:int = 0;
         super.doInAdvance(param1);
         this.parUserVo = UserVO(this.userVo);
         var _loc3_:Object = this.trigg;
         if(!_loc3_.hasOwnProperty("curTrigger"))
         {
            _loc3_.curTrigger = 0;
         }
         var _loc2_:int = this.parUserVo.getMagicTriggerCount(_loc3_);
         _loc3_.curTrigger = _loc2_;
         if(_loc3_.curTrigger < _loc3_.triggerMax && _loc3_.triggerMax > 0 || _loc3_.triggerMax == -1)
         {
            if(_loc3_.type == "lessthanHP")
            {
               if(this.parUserVo && this.userVo.isDie == false && this.userVo.hp / this.userVo.hpMax <= _loc3_.lessthanHPRatio)
               {
                  _loc3_.curTrigger++;
                  parUserVo.addMagicTrigger(this.trigg);
                  _loc4_ = 0;
                  while(_loc4_ < this.trigg.buffIds.length)
                  {
                     BuffManager.getIns().createBuffs(this.trigg.buffIds[_loc4_],this,this);
                     _loc4_++;
                  }
               }
            }
         }
      }
   }
}

