package viewers.entitys.enemys
{
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.model.ManConfigVO;
   import com.wdcgame.engine.model.ManResourceVO;
   import com.wdcgame.engine.model.SkillConfigVO;
   import models.configs.CommonConfig;
   import prefabs.scripts.HorseEntity;
   import prefabs.scripts.ManEntity;
   
   public class E171032201 extends HorseEntity
   {
      
      private var _child:GameObject;
      
      public function E171032201(param1:Boolean, param2:ManConfigVO, param3:ManResourceVO, param4:Boolean, param5:Boolean, param6:int)
      {
         super(param1,param2,param3,param4,param5,param6);
      }
      
      override public function OnSummon(param1:GameObject) : void
      {
         super.OnSummon(param1);
         param1.zSort = this.gameObject.zSort + 1;
         GameObject.Sort();
         var _loc2_:ManEntity = param1.getComponent(ManEntity) as ManEntity;
         if(_loc2_ && _loc2_.userVo && _loc2_ is E1710101)
         {
            this.setChildHp(param1,_loc2_);
         }
         else
         {
            this._child = param1;
         }
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         var _loc2_:ManEntity = null;
         super.doInAdvance(param1);
         if(this._child)
         {
            _loc2_ = this._child.getComponent(ManEntity) as ManEntity;
            if(_loc2_ && _loc2_.userVo && _loc2_ is E1710101)
            {
               this.setChildHp(this._child,_loc2_);
               this._child = null;
            }
         }
         if(this.GetHuDunMonster())
         {
            this.GetHuDunMonster().setPosition(this.gameObject.Position.clone());
         }
      }
      
      private function setChildHp(param1:GameObject, param2:ManEntity) : void
      {
         param2.userVo.addXpUservo = this.userVo;
         param2.userVo.CloneUvoProperty(this.userVo);
         param2.userVo.CloneUvoProperty(this.userVo);
         var _loc7_:Number = Number(param2.userVo.configVo.custom.fixarg1);
         var _loc6_:Number = Number(param2.userVo.configVo.custom.fixarg2);
         var _loc4_:SkillConfigVO = this.userVo.configVo.skills["skill2"];
         var _loc5_:int = _loc4_.getRealLevel() - 1;
         var _loc8_:Number = 1;
         if(this.userVo.isPetPk && this.userVo.isPk)
         {
            _loc8_ = CommonConfig.petpkHpMaxQualificationIndex;
         }
         if(this.userVo.isPetBrawl && this.userVo.isPk)
         {
            _loc8_ = CommonConfig.petBattleHpMaxQualificationIndex;
         }
         param2.userVo.hpMax = int(this.userVo.allhpMax / _loc8_ * (_loc7_ + _loc5_ * _loc6_));
         param2.userVo.hp = param2.userVo.allhpMax;
         for each(var _loc3_:SkillConfigVO in param2.userVo.configVo.skills)
         {
            _loc3_.level = _loc4_.getRealLevel();
         }
         this.SetHuDunMonster(param1);
      }
   }
}

