package prefabs
{
   import com.wdcgame.engine.managers.ManResourceManager;
   import com.wdcgame.engine.managers.SkillModelManager;
   import com.wdcgame.engine.model.ManResourceVO;
   import com.wdcgame.engine.model.RoleConfigVO;
   import com.wdcgame.prefabs.BattleItemBase;
   import com.wdcgame.tile.model.ObjectVO;
   import models.vo.UserVO;
   import prefabs.scripts.BattleItemDropAttackEntity;
   
   public class BattleItemDropAttack extends BattleItemBase
   {
      
      public function BattleItemDropAttack(param1:ObjectVO)
      {
         super(param1);
      }
      
      override protected function inInit() : void
      {
         var _loc2_:ManResourceVO = null;
         super.inInit();
         var _loc4_:UserVO = new UserVO();
         _loc4_.configVo = new RoleConfigVO();
         _loc4_.campId = this.objectVo.properties["campId"];
         _loc4_.level = 1;
         _loc4_.type = "item";
         if(!this.objectVo.properties.hasOwnProperty("atk"))
         {
            this.objectVo.properties["atk"] = 100;
         }
         _loc4_.atk = this.objectVo.properties["atk"];
         if(this.objectVo.properties.hasOwnProperty("skillId"))
         {
            _loc4_.setTakeSkill(this.objectVo.properties["skillId"],-1,"dead");
            RoleConfigVO(_loc4_.configVo).dieSkill = this.objectVo.properties["skillId"];
            RoleConfigVO(_loc4_.configVo).skills["dead"] = SkillModelManager.getIns().getSkillConfigVOByID(this.objectVo.properties["skillId"],true);
         }
         this.rigidBody.addCollisionMask(256);
         this.rigidBody.addCollisionMask(512);
         this.rigidBody.addCollisionMask(1024);
         if(this.objectVo.properties.hasOwnProperty("canDropAttack"))
         {
            if(this.objectVo.properties["canDropAttack"])
            {
               this.rigidBody.addCollisionMask(2);
               this.rigidBody.addCollisionMask(128);
            }
         }
         var _loc1_:ManResourceVO = manres;
         if(_resvo.resourceType == 31)
         {
            _loc2_ = ManResourceManager.getIns().getResourceByURL(_resvo.getManBattleURL());
            _loc1_ = _loc2_;
         }
         var _loc3_:BattleItemDropAttackEntity = new BattleItemDropAttackEntity(this.objectVo,false,_loc4_.configVo,_loc1_,true,false,this.objectVo.properties["campId"]);
         _loc3_.userVo = _loc4_;
         this.gameObject.addComponent(_loc3_);
      }
      
      override protected function beforeInit() : void
      {
         this.objectVo.properties["collisionMask"] = 256;
         super.beforeInit();
      }
   }
}

