package viewers.entitys.enemys
{
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.model.ManConfigVO;
   import com.wdcgame.engine.model.ManResourceVO;
   import com.wdcgame.engine.model.SkillConfigVO;
   import com.wdcgame.engine.model.SkillParam;
   import com.wdcgame.engine.phys.RigidBody;
   import com.wdcgame.utils.Vector2D;
   import models.managers.UserModelManager;
   import models.vo.UserVO;
   import prefabs.scripts.MonsterEntity;
   
   public class E970181 extends MonsterEntity
   {
      
      private var _targets:Array;
      
      private var skill3_2s:Array = [];
      
      private var _targetInd:int;
      
      public function E970181(param1:Boolean, param2:ManConfigVO, param3:ManResourceVO, param4:Boolean, param5:Boolean, param6:int)
      {
         super(param1,param2,param3,param4,param5,param6);
      }
      
      override public function toAttack(param1:String, param2:SkillConfigVO) : void
      {
         var _loc3_:int = 0;
         if(param1 == "skill3")
         {
            this.getTarget();
            this._targetInd = 0;
         }
         super.toAttack(param1,param2);
         if(param1 == "skill3")
         {
            _loc3_ = 1;
            while(_loc3_ < this._targets.length)
            {
               this.RelaseSkill(param2,this.GetPosition(),this.GetDirection());
               _loc3_++;
            }
         }
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         var _loc7_:int = 0;
         var _loc6_:Array = null;
         var _loc4_:GameObject = null;
         var _loc3_:GameObject = null;
         var _loc5_:Vector2D = null;
         var _loc2_:Vector2D = null;
         super.doInAdvance(param1);
         if(this.skill3_2s && this.skill3_2s.length > 0)
         {
            _loc7_ = 0;
            while(_loc7_ < this.skill3_2s.length)
            {
               _loc6_ = this.skill3_2s[_loc7_];
               _loc4_ = _loc6_[0];
               _loc3_ = _loc6_[1];
               if(_loc4_ && !_loc4_.deleted && _loc3_)
               {
                  _loc5_ = _loc3_.Position;
                  _loc2_ = _loc4_.Position;
                  _loc2_.x = _loc5_.x;
                  _loc2_.y = _loc5_.y - 170;
                  _loc4_.setPosition(_loc2_);
               }
               else
               {
                  _loc4_.setPosition(new Vector2D(9999,9));
               }
               _loc7_++;
            }
         }
      }
      
      private function getTarget() : void
      {
         var _loc1_:GameObject = null;
         var _loc5_:int = 0;
         var _loc4_:UserVO = null;
         var _loc2_:Array = [];
         if(GameFrame.battleModelManager.levelInfo)
         {
            _loc5_ = 0;
            while(_loc5_ < GameFrame.battleModelManager.levelInfo.users.length)
            {
               _loc4_ = UserVO(GameFrame.battleModelManager.levelInfo.users[_loc5_]);
               if(_loc4_ && _loc4_.isDie == false && _loc4_.isNotJoinBattle == false)
               {
                  _loc1_ = GameFrame.battleModelManager.getEntityByUserVo(_loc4_);
                  _loc2_.push(_loc1_);
               }
               _loc5_++;
            }
         }
         var _loc3_:int = GameFrame.battleModelManager.getRandom("e970181") * _loc2_.length;
         if(_loc2_.length > 0)
         {
            _loc1_ = _loc2_[_loc3_];
         }
         if(!_loc1_)
         {
            _loc1_ = UserModelManager.getIns().getPlayerHorses();
            if(_loc1_)
            {
               _loc2_.push(_loc1_);
            }
         }
         this._targets = _loc2_;
      }
      
      override public function RelaseSkill(param1:SkillConfigVO, param2:Vector2D, param3:Vector2D) : void
      {
         super.RelaseSkill(param1,param2,param3);
         this._targetInd++;
      }
      
      override protected function before_releaseSkillParam(param1:SkillParam) : void
      {
         super.before_releaseSkillParam(param1);
         if(CurrentState == "skill3")
         {
            param1.otherdata = {"target":this._targets[this._targetInd]};
         }
      }
      
      override public function OnCreateSkill(param1:GameObject, param2:RigidBody, param3:SkillParam) : void
      {
         var _loc5_:Object = null;
         var _loc6_:Vector2D = null;
         var _loc4_:Vector2D = null;
         _loc5_ = null;
         _loc4_ = null;
         _loc6_ = null;
         super.OnCreateSkill(param1,param2,param3);
         if(param3.shootAssetLink == "skill3_2")
         {
            _loc5_ = param3.otherdata || {};
            if(_loc5_.target)
            {
               _loc6_ = GameObject(_loc5_.target).Position;
               _loc4_ = param1.Position;
               _loc4_.y = _loc6_.y - 170;
               _loc4_.x = _loc6_.x;
               param1.setPosition(_loc4_);
            }
            this.skill3_2s.push([param1,_loc5_.target]);
         }
         else if(param3.shootAssetLink == "skill3_3" || param3.shootAssetLink == "skill3_5")
         {
            _loc5_ = param3.otherdata || {};
            _loc4_ = param1.Position;
            if(_loc5_.target && !GameObject(_loc5_.target).deleted)
            {
               _loc6_ = GameObject(_loc5_.target).Position;
               _loc4_.x = _loc6_.x;
               param1.setPosition(_loc4_);
            }
            else
            {
               _loc4_.x = 9999;
               param1.setPosition(_loc4_);
            }
         }
      }
   }
}

