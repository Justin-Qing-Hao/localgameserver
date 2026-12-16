package viewers.entitys.enemys
{
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.model.ManConfigVO;
   import com.wdcgame.engine.model.ManResourceVO;
   import com.wdcgame.engine.model.SkillConfigVO;
   import com.wdcgame.utils.Vector2D;
   import models.vo.UserVO;
   import prefabs.scripts.ManEntity;
   import prefabs.scripts.MonsterEntity;
   
   public class E1710101 extends MonsterEntity
   {
      
      public function E1710101(param1:Boolean, param2:ManConfigVO, param3:ManResourceVO, param4:Boolean, param5:Boolean, param6:int)
      {
         super(param1,param2,param3,param4,param5,param6);
      }
      
      public function SetPar(param1:GameObject) : void
      {
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         super.doInAdvance(param1);
         if(this.gameObject.parentGameObject)
         {
            if(this.gameObject.parentGameObject.isDie)
            {
               this.userVo.SetHp(0);
            }
            else if(this.body && this.body.body)
            {
               this.gameObject.setPosition(this.gameObject.parentGameObject.Position.clone());
            }
         }
      }
      
      override public function RelaseSkill(param1:SkillConfigVO, param2:Vector2D, param3:Vector2D) : void
      {
         var _loc6_:UserVO = null;
         var _loc5_:ManEntity = null;
         var _loc4_:Number = NaN;
         if(this.gameObject.parentGameObject)
         {
            _loc6_;
            _loc5_ = this.gameObject.parentGameObject.getComponent(ManEntity) as ManEntity;
            if(_loc5_)
            {
               _loc6_ = _loc5_.userVo as UserVO;
            }
         }
         if(_loc6_)
         {
            this.userVo.CloneUvoProperty(_loc6_);
            this.userVo.SetHp(0);
            _loc4_ = Number(_loc6_.getBuffProperty("hitPercent") || 0);
            this.userVo.updatePropertyByBuff(_loc4_,"hitPercent");
         }
         super.RelaseSkill(param1,param2,param3);
      }
   }
}

