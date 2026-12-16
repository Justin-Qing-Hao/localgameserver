package viewers.entitys.enemys
{
   import com.wdcgame.engine.actions.man.SkillEntity;
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.entitys.CharEntity;
   import com.wdcgame.engine.model.ManConfigVO;
   import com.wdcgame.engine.model.ManResourceVO;
   import com.wdcgame.engine.model.buff.BuffManager;
   import com.wdcgame.utils.Vector2D;
   import models.managers.UserModelManager;
   import models.vo.UserVO;
   import prefabs.scripts.MonsterEntity;
   
   public class E950101 extends MonsterEntity
   {
      
      private var skill4_3Ga:GameObject;
      
      private var skill4_3_follow:GameObject;
      
      public function E950101(param1:Boolean, param2:ManConfigVO, param3:ManResourceVO, param4:Boolean, param5:Boolean, param6:int)
      {
         super(param1,param2,param3,param4,param5,param6);
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         var _loc3_:int = 0;
         var _loc4_:SkillEntity = null;
         var _loc6_:GameObject = null;
         var _loc7_:int = 0;
         var _loc5_:UserVO = null;
         var _loc2_:Vector2D = null;
         super.doInAdvance(param1);
         _loc4_ = SkillEntity.getByParentAndEffLink(this,"skill4_1");
         if(_loc4_)
         {
            SkillEntity.Del(_loc4_);
            _loc3_ = int(this.getSkillConfigVo("skill4").custom.buffId);
            if(_loc3_ > 0 && this.skill4_3_follow)
            {
               BuffManager.getIns().createBuffs(_loc3_,this.skill4_3_follow.getComponent(CharEntity) as CharEntity,this);
            }
         }
         if(!this.skill4_3Ga)
         {
            _loc4_ = SkillEntity.getByParentAndEffLink(this,"skill4_3");
            if(_loc4_)
            {
               SkillEntity.Del(_loc4_);
               this.skill4_3Ga = _loc4_.ga;
               if(GameFrame.battleModelManager.levelInfo)
               {
                  _loc7_ = 0;
                  while(_loc7_ < GameFrame.battleModelManager.levelInfo.users.length)
                  {
                     _loc5_ = UserVO(GameFrame.battleModelManager.levelInfo.users[_loc7_]);
                     if(_loc5_ && _loc5_.isDie == false && _loc5_.isNotJoinBattle == false)
                     {
                        _loc6_ = GameFrame.battleModelManager.getEntityByUserVo(_loc5_);
                        break;
                     }
                     _loc7_++;
                  }
               }
               if(!_loc6_)
               {
                  _loc6_ = UserModelManager.getIns().getPlayerHorses();
               }
               if(_loc6_)
               {
                  this.skill4_3_follow = _loc6_;
               }
            }
         }
         if(this.skill4_3Ga)
         {
            if(this.skill4_3Ga.deleted)
            {
               this.skill4_3Ga = null;
            }
            else if(this.skill4_3_follow)
            {
               _loc2_ = this.skill4_3_follow.Position.clone();
               _loc2_.y -= 160;
               this.skill4_3Ga.setPosition(_loc2_);
            }
         }
      }
   }
}

