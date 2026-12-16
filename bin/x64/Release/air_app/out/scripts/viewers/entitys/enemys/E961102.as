package viewers.entitys.enemys
{
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.entitys.CharEntity;
   import com.wdcgame.engine.model.ManConfigVO;
   import com.wdcgame.engine.model.ManResourceVO;
   import com.wdcgame.engine.model.SkillParam;
   import com.wdcgame.utils.Vector2D;
   import flash.geom.Rectangle;
   import models.managers.UserModelManager;
   import models.vo.UserVO;
   import prefabs.scripts.MonsterEntity;
   
   public class E961102 extends MonsterEntity
   {
      
      private var _player:GameObject;
      
      private var _flagDead:Boolean;
      
      public function E961102(param1:Boolean, param2:ManConfigVO, param3:ManResourceVO, param4:Boolean, param5:Boolean, param6:int)
      {
         super(param1,param2,param3,param4,param5,param6);
      }
      
      override public function advanceTime(param1:Number) : void
      {
         var _loc4_:Array = null;
         var _loc5_:int = 0;
         var _loc3_:SkillParam = null;
         var _loc2_:CharEntity = null;
         super.advanceTime(param1);
         if(CurrentState == "idle" && this.getPlayerInRec() && !isDie && !this._flagDead)
         {
            this._flagDead = true;
            this.ToAttack("skill1");
            _loc4_ = [Vector2D.weak(3400,700),Vector2D.weak(3600,700),Vector2D.weak(3900,700),Vector2D.weak(4100,700)];
            _loc5_ = 0;
            while(_loc5_ < _loc4_.length)
            {
               _loc3_ = new SkillParam();
               _loc3_.x = _loc3_.y = 0;
               _loc3_.type = 9;
               _loc3_.arrowNum = 1;
               _loc3_.shootFrame = 0;
               _loc3_.summonMonster = 961103;
               _loc3_.summonCoord = new Rectangle(this.GetPosition().x,this.GetPosition().y,0,0);
               _loc3_.summonCoordType = 30;
               _loc3_.summonExistCount = 5;
               _loc2_ = this.GetParent() as CharEntity;
               if(_loc2_)
               {
                  _loc2_.addSkillEntity(_loc3_,_loc4_[_loc5_],this.GetDirection().clone(),null,0);
               }
               _loc5_++;
            }
         }
      }
      
      override protected function onAnimationPlayCompleteAfter() : void
      {
         if(this._flagDead)
         {
            if(this.CurrentState == "skill1")
            {
               this.userVo.updateHP(-this.userVo.allhpMax,false,"961102");
               return;
            }
         }
         super.onAnimationPlayCompleteAfter();
      }
      
      override public function isWudi() : Boolean
      {
         if(this._flagDead)
         {
            return true;
         }
         return super.isWudi();
      }
      
      override public function Awake() : void
      {
         super.Awake();
         this._animator.advanceTime(0.033);
         this._animator.advanceTime(0.033);
         this._animator.advanceTime(0.033);
         this._animator.advanceTime(0.033);
      }
      
      private function getPlayerInRec() : Boolean
      {
         var _loc4_:GameObject = null;
         var _loc8_:int = 0;
         var _loc6_:UserVO = null;
         var _loc5_:CharEntity = null;
         var _loc2_:Vector2D = null;
         var _loc3_:Rectangle = null;
         var _loc1_:int = 0;
         var _loc7_:Rectangle = null;
         if(GameFrame.battleModelManager.levelInfo)
         {
            _loc8_ = 0;
            while(_loc8_ < GameFrame.battleModelManager.levelInfo.users.length)
            {
               _loc6_ = UserVO(GameFrame.battleModelManager.levelInfo.users[_loc8_]);
               if(_loc6_ && _loc6_.isDie == false && _loc6_.isNotJoinBattle == false && _loc6_.isMe)
               {
                  _loc4_ = GameFrame.battleModelManager.getEntityByUserVo(_loc6_);
                  break;
               }
               _loc8_++;
            }
         }
         if(!_loc4_)
         {
            _loc4_ = UserModelManager.getIns().getPlayerHorses();
         }
         if(_loc4_)
         {
            _loc5_ = _loc4_.getComponent(CharEntity) as CharEntity;
            if(_loc5_)
            {
               if(_loc5_.isWudi())
               {
                  return false;
               }
            }
            this._player = _loc4_;
            _loc2_ = _loc4_.Position.clone();
            _loc3_ = new Rectangle(this.GetPosition().x,this.GetPosition().y,130,130);
            _loc3_.x -= 65;
            _loc3_.y -= 140;
            _loc1_ = 30;
            _loc7_ = new Rectangle(_loc2_.x - _loc1_ / 2,_loc2_.y - 100,_loc1_,100);
            return _loc3_.intersects(_loc7_);
         }
         return false;
      }
      
      override public function Destroy() : void
      {
         super.Destroy();
      }
   }
}

