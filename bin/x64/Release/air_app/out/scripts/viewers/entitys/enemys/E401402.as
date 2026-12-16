package viewers.entitys.enemys
{
   import com.wdcgame.engine.ai.actions.FollowFlyAI;
   import com.wdcgame.engine.ai.vo.IAIUnit;
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.entitys.CharEntity;
   import com.wdcgame.engine.model.ManConfigVO;
   import com.wdcgame.engine.model.ManResourceVO;
   import com.wdcgame.engine.model.SkillConfigVO;
   import com.wdcgame.utils.Vector2D;
   import flash.geom.Point;
   import models.vo.UserVO;
   import prefabs.scripts.MonsterEntity;
   
   public class E401402 extends MonsterEntity
   {
      
      protected var _skills:Array = [];
      
      protected var cd:Number;
      
      protected var _fai:FollowFlyAI;
      
      protected var _tar:GameObject;
      
      private var _currFollowPlayer:Boolean;
      
      public function E401402(param1:Boolean, param2:ManConfigVO, param3:ManResourceVO, param4:Boolean, param5:Boolean, param6:int)
      {
         super(param1,param2,param3,param4,param5,param6);
      }
      
      override public function Awake() : void
      {
         super.Awake();
         var _loc1_:SkillConfigVO = getSkillByAc("skill1");
         _loc1_.actionName = "skill1";
         _skills.push(_loc1_);
         var _loc2_:SkillConfigVO = getSkillByAc("skill2");
         if(_loc2_)
         {
            _loc2_.actionName = "skill2";
            _skills.push(_loc2_);
         }
         var _loc3_:SkillConfigVO = getSkillByAc("skill3");
         if(_loc3_)
         {
            _loc3_.actionName = "skill3";
            _skills.push(_loc3_);
         }
         this.follow();
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         super.doInAdvance(param1);
         if(!_fai)
         {
            follow();
            return;
         }
         if(_fai)
         {
            if(_fai.parent && (_fai.parent.deleted || _fai.parent.isDie))
            {
               _fai.destroy();
               _fai = null;
               _tar = null;
               this._currFollowPlayer = false;
            }
         }
         if(_fai)
         {
            _fai.advanceTime(param1);
         }
         this.checkAttack();
      }
      
      override protected function doIn1Second() : void
      {
         var _loc1_:Vector.<GameObject> = undefined;
         super.doIn1Second();
         if(this._currFollowPlayer)
         {
            _loc1_ = GameFrame.battleModelManager.getManNoMeCampPlayerPriority(null,this.userVo.campId);
            if(_loc1_.length > 0)
            {
               if(_fai)
               {
                  _fai.destroy();
                  _fai = null;
                  _tar = null;
                  this._currFollowPlayer = false;
                  follow();
               }
            }
         }
      }
      
      protected function follow() : void
      {
         this.getTarget();
         if(!_tar || !_tar.getComponent(CharEntity))
         {
            return;
         }
         _fai = new FollowFlyAI(this,_tar.getComponent(CharEntity) as IAIUnit,2147483647,new Point());
      }
      
      protected function getTarget() : GameObject
      {
         var _loc8_:UserVO = null;
         var _loc6_:UserVO = null;
         var _loc4_:Vector.<GameObject> = undefined;
         var _loc10_:int = 0;
         var _loc7_:CharEntity = null;
         var _loc1_:Number = NaN;
         var _loc3_:GameObject = null;
         var _loc2_:GameObject = null;
         var _loc9_:Vector2D = null;
         _loc10_ = 0;
         var _loc5_:Number = NaN;
         if(!_tar)
         {
            if(this.summonSkill)
            {
               _loc6_ = this.summonSkill.pUserVo;
               if(_loc6_)
               {
                  _loc8_ = _loc6_.calHitcomboxAddUserVo as UserVO;
               }
            }
            _loc4_ = GameFrame.battleModelManager.getManNoMeCampPlayerPriority(null,this.userVo.campId);
            if(_loc4_.length > 0)
            {
               _loc10_ = 0;
               while(_loc10_ < _loc4_.length)
               {
                  _loc7_ = _loc4_[_loc10_].getComponent(CharEntity) as CharEntity;
                  if(_loc7_ && (_loc7_.userVo.configVo.id == 2061 || _loc7_.userVo.configVo.id == 1700602 || _loc7_.userVo.configVo.id == 1700605) && _loc4_.length > 0)
                  {
                     _loc4_.splice(_loc10_,1);
                     break;
                  }
                  _loc10_++;
               }
               if(_loc4_.length > 0)
               {
                  if(_loc4_[0].tags.indexOf("player") == -1)
                  {
                     _loc1_ = 1.7976931348623157e+308;
                     _loc9_ = this.GetPosition();
                     _loc10_ = 0;
                     while(_loc10_ < _loc4_.length)
                     {
                        _loc3_ = _loc4_[_loc10_];
                        _loc5_ = _loc3_.Position.dist(_loc9_);
                        if(_loc5_ < _loc1_)
                        {
                           _loc1_ = _loc5_;
                           _loc2_ = _loc3_;
                        }
                        _loc10_++;
                     }
                     _loc4_[0] = _loc2_;
                  }
                  _tar = _loc4_[0];
                  this._currFollowPlayer = false;
               }
               else if(_loc8_)
               {
                  _tar = GameFrame.battleModelManager.getEntityByUserVo(_loc8_);
                  this._currFollowPlayer = true;
               }
            }
            else if(_loc8_)
            {
               _tar = GameFrame.battleModelManager.getEntityByUserVo(_loc8_);
               this._currFollowPlayer = true;
            }
         }
         return _tar;
      }
      
      protected function checkAttack() : void
      {
         var _loc1_:Vector.<IAIUnit> = undefined;
         var _loc2_:SkillConfigVO = null;
         var _loc3_:Boolean = false;
         if(GameFrame.time - this.cd < 1)
         {
            return;
         }
         if(_skills && _skills.length > 0)
         {
            _loc2_ = this._skills[0];
            _loc3_ = getCdEnough(_loc2_);
            if(_loc3_)
            {
               _loc1_ = this.GetManInAttackRangeView(_loc2_.actionName);
               if(_loc1_.length > 0)
               {
                  this.startToAttack(_loc2_);
                  this.cd = GameFrame.time;
                  _skills.shift();
               }
            }
         }
      }
      
      private function startToAttack(param1:SkillConfigVO) : void
      {
         ToAttack(param1.actionName);
      }
      
      override protected function onAnimationPlayCompleteAfter() : void
      {
         if(this._skills && this._skills.length == 0)
         {
            this.GoToDie();
            return;
         }
         super.onAnimationPlayCompleteAfter();
      }
      
      override public function Destroy() : void
      {
         super.Destroy();
         if(_fai)
         {
            _fai.destroy();
         }
         _fai = null;
      }
   }
}

