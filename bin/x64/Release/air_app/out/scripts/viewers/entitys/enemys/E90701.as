package viewers.entitys.enemys
{
   import com.wdcgame.engine.animation.DragonBoneAnimator;
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.model.ManConfigVO;
   import com.wdcgame.engine.model.ManResourceVO;
   import com.wdcgame.engine.model.UserVOBase;
   import com.wdcgame.utils.Vector2D;
   import dragonBones.Bone;
   import models.managers.UserModelManager;
   import prefabs.scripts.MonsterEntity;
   
   public class E90701 extends MonsterEntity
   {
      
      private var _dir:Number;
      
      public function E90701(param1:Boolean, param2:ManConfigVO, param3:ManResourceVO, param4:Boolean, param5:Boolean, param6:int)
      {
         super(param1,param2,param3,param4,param5,param6);
      }
      
      override public function onRaySkillBefore(param1:Object, param2:Object) : void
      {
         super.onRaySkillBefore(param1,param2);
         var _loc3_:Function = param2.func;
         if(isNaN(_dir))
         {
            _dir = getRolePosDir();
         }
         _loc3_(_dir,param2.time);
      }
      
      private function getRolePosDir() : int
      {
         var _loc4_:UserVOBase = null;
         var _loc2_:GameObject = null;
         var _loc1_:Vector2D = null;
         var _loc5_:int = 0;
         var _loc3_:int = 0;
         if(GameFrame.battleModelManager.levelInfo)
         {
            _loc5_ = 0;
            while(_loc5_ < GameFrame.battleModelManager.levelInfo.users.length)
            {
               _loc4_ = GameFrame.battleModelManager.levelInfo.users[_loc5_];
               if(_loc4_ && _loc4_.isDie == false && _loc4_.isNotJoinBattle == false)
               {
                  _loc2_ = GameFrame.battleModelManager.getEntityByUserVo(_loc4_);
                  break;
               }
               _loc5_++;
            }
         }
         if(!_loc2_)
         {
            _loc2_ = UserModelManager.getIns().getPlayerHorses();
         }
         if(_loc2_)
         {
            _loc1_ = _loc2_.Position.clone();
            if(_loc1_.x > this.GetPosition().x)
            {
               _loc3_ = -1;
            }
            else if(_loc1_.x < this.GetPosition().x)
            {
               _loc3_ = 1;
            }
         }
         return _loc3_;
      }
      
      override public function onRaySkill(param1:Object, param2:Object) : void
      {
         super.onRaySkill(param1,param2);
         param2.direction.x = 1;
         var _loc3_:Bone = DragonBoneAnimator(this._animator).armature.getBone("bossHead");
         if(_loc3_)
         {
            _loc3_.node.set_rotation(param2.rotation - 3.141592653589793 / 2);
            if(param2.direction.x == -1)
            {
               _loc3_.node.set_rotation(3.141592653589793 - param2.rotation);
            }
            _loc3_.invalidUpdate();
         }
      }
      
      override public function onRaySkillDestroy(param1:Object) : void
      {
         super.onRaySkillDestroy(param1);
         var _loc2_:Bone = DragonBoneAnimator(this._animator).armature.getBone("bossHead");
         if(_loc2_)
         {
            _loc2_.node.set_rotation(0);
            _loc2_.invalidUpdate();
         }
         _dir = NaN;
      }
      
      override public function GoToDie() : void
      {
         super.GoToDie();
         if(this.body)
         {
            this.Velocity.setXY(0,0);
            this.body.allowMovement = false;
            this.body.type;
         }
      }
   }
}

