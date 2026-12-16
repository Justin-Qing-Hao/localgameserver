package viewers.entitys.enemys
{
   import com.wdcgame.engine.entitys.EntityBase;
   import com.wdcgame.engine.model.AttackInfoVO;
   import com.wdcgame.engine.model.ManConfigVO;
   import com.wdcgame.engine.model.ManResourceVO;
   import com.wdcgame.engine.model.SkillParam;
   import com.wdcgame.engine.model.buff.BuffManager;
   import com.wdcgame.engine.model.buff.BuffVO;
   import prefabs.scripts.MonsterEntity;
   
   public class E970151 extends MonsterEntity
   {
      
      private var addBuff:Boolean;
      
      private var skill5Frame:int;
      
      private var noAddManIds:Array = [2054,2042,2043,2052,2053];
      
      public function E970151(param1:Boolean, param2:ManConfigVO, param3:ManResourceVO, param4:Boolean, param5:Boolean, param6:int)
      {
         super(param1,param2,param3,param4,param5,param6);
      }
      
      override public function Awake() : void
      {
         super.Awake();
         this.skill5Frame = 25;
         if(this.manConfig.custom)
         {
            this.skill5Frame = this.manConfig.custom.skill5HurtFrame;
         }
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         super.doInAdvance(param1);
         if(CurrentState == "skill5")
         {
            if(this._animator.currentFrame >= this.skill5Frame)
            {
               this.addBuff = true;
            }
         }
         else
         {
            this.addBuff = false;
         }
      }
      
      override public function onHurted(param1:EntityBase, param2:SkillParam, param3:AttackInfoVO) : void
      {
         var _loc5_:int = 0;
         var _loc6_:String = null;
         var _loc4_:int = 0;
         var _loc7_:BuffVO = null;
         super.onHurted(param1,param2,param3);
         var _loc8_:int = 0;
         if(param3 && param3.attUser)
         {
            _loc8_ = param3.attUser.charId;
         }
         if(this.noAddManIds.indexOf(_loc8_) > -1)
         {
            return;
         }
         if(this.addBuff && param3 && param3.damageValue > 0)
         {
            _loc5_ = 19006101;
            _loc6_ = "attack2";
            _loc4_ = 2;
            if(this.manConfig.custom)
            {
               _loc5_ = int(this.manConfig.custom.skill5HurtAddBuffId);
               _loc6_ = this.manConfig.custom.skill5BuffFullToAc;
               _loc4_ = int(this.manConfig.custom.skill5BuffStackMax);
            }
            BuffManager.getIns().createBuffs(_loc5_,this,this);
            _loc7_ = BuffManager.getIns().getEntityBuffByBuffConfigId(this,_loc5_);
            if(_loc7_ && _loc7_.childrens && _loc7_.childrens.length >= _loc4_)
            {
               this.PauseCurrentAI();
               this.ToAttack(_loc6_);
            }
         }
      }
   }
}

