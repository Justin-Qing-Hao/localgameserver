package prefabs.scripts
{
   import com.wdcgame.engine.entitys.CharEntity;
   import com.wdcgame.engine.model.Collision2D;
   import com.wdcgame.engine.model.ManConfigVO;
   import com.wdcgame.engine.model.ManResourceVO;
   import com.wdcgame.engine.model.SkillConfigVO;
   import com.wdcgame.engine.model.SkillParam;
   import com.wdcgame.tile.model.ObjectVO;
   import nape.phys.BodyType;
   import prefabs.controls.DamageControl;
   
   public class BattleItemDropAttackEntity extends CharEntity
   {
      
      private var objectVo:ObjectVO;
      
      public function BattleItemDropAttackEntity(param1:ObjectVO, param2:Boolean, param3:ManConfigVO, param4:ManResourceVO, param5:Boolean, param6:Boolean, param7:int)
      {
         this.objectVo = param1;
         super(param2,param3,param4,param5,param6,param7);
      }
      
      override public function Awake() : void
      {
         this._onGround = false;
         super.Awake();
      }
      
      override public function OnCollisionEnter(param1:Collision2D) : void
      {
         super.OnCollisionEnter(param1);
         if(param1.body == this.body)
         {
            this.userVo.updateHP(-this.userVo.hpMax,false,"BattleItemDropAttackEntity");
         }
      }
      
      override public function GoToDie() : void
      {
         var _loc1_:SkillConfigVO = null;
         if(dieSkillConfig)
         {
            _loc1_ = dieSkillConfig;
            _loc1_.level = 1;
            RelaseSkill(_loc1_,this.gameObject.Position.clone(),this.gameObject.Direction.clone());
         }
         super.GoToDie();
      }
      
      override public function TriggerIn(param1:Object) : void
      {
         super.TriggerIn(param1);
         this.body.type = BodyType.DYNAMIC;
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         super.doInAdvance(param1);
         if(onGround)
         {
         }
      }
      
      override protected function getDamageControl(param1:SkillParam) : Class
      {
         return DamageControl;
      }
   }
}

