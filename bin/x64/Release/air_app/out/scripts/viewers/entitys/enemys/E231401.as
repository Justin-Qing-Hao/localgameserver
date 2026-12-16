package viewers.entitys.enemys
{
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.model.ManConfigVO;
   import com.wdcgame.engine.model.ManResourceVO;
   import com.wdcgame.engine.model.SkillConfigVO;
   import com.wdcgame.engine.model.SkillParam;
   import com.wdcgame.engine.model.UserVOBase;
   import com.wdcgame.engine.phys.RigidBody;
   import com.wdcgame.utils.Vector2D;
   import dragonBones.Bone;
   import prefabs.scripts.ManEntity;
   import prefabs.scripts.MonsterEntity;
   
   public class E231401 extends MonsterEntity
   {
      
      private var _targets:Array;
      
      private var _targetInd:int;
      
      private var skill3_1s:Array = [];
      
      private var quan:Bone;
      
      private var dir:int;
      
      private var quanVel:Vector2D;
      
      public function E231401(param1:Boolean, param2:ManConfigVO, param3:ManResourceVO, param4:Boolean, param5:Boolean, param6:int)
      {
         super(param1,param2,param3,param4,param5,param6);
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         var _loc7_:int = 0;
         var _loc6_:Array = null;
         var _loc3_:GameObject = null;
         var _loc4_:GameObject = null;
         var _loc5_:Vector2D = null;
         var _loc2_:Vector2D = null;
         super.doInAdvance(param1);
         if(this.skill3_1s && this.skill3_1s.length > 0)
         {
            _loc7_ = 0;
            while(_loc7_ < this.skill3_1s.length)
            {
               _loc6_ = this.skill3_1s[_loc7_];
               _loc3_ = _loc6_[0];
               _loc4_ = _loc6_[1];
               if(_loc4_)
               {
                  if(_loc3_ && !_loc3_.deleted)
                  {
                     _loc5_ = _loc4_.Position;
                     _loc2_ = _loc3_.Position;
                     _loc2_.x = _loc5_.x;
                     _loc3_.setPosition(_loc2_);
                     _loc6_[2] = _loc2_;
                  }
               }
               _loc7_++;
            }
         }
      }
      
      override public function toAttack(param1:String, param2:SkillConfigVO) : void
      {
         var _loc3_:Vector.<UserVOBase> = undefined;
         var _loc6_:int = 0;
         var _loc5_:GameObject = null;
         var _loc4_:ManEntity = null;
         if(param1 == "skill4")
         {
            this._targets = [];
            this.skill3_1s = [];
            _loc3_ = GameFrame.battleModelManager.levelInfo.users;
            _loc6_ = 0;
            while(_loc6_ < _loc3_.length)
            {
               if(_loc3_[_loc6_])
               {
                  if(_loc3_[_loc6_].isDie == false)
                  {
                     _loc5_ = GameFrame.battleModelManager.getEntityByUserVo(_loc3_[_loc6_]);
                     if(_loc5_)
                     {
                        _loc4_ = _loc5_.getComponent(ManEntity) as ManEntity;
                        if(_loc4_ && !_loc4_.deleted)
                        {
                           this._targets.push(_loc5_);
                        }
                     }
                  }
               }
               _loc6_++;
            }
            this._targetInd = 0;
         }
         super.toAttack(param1,param2);
         if(param1 == "skill4")
         {
            if(this._targets && this._targets.length > 1)
            {
               this.RelaseSkill(param2,this.GetPosition(),this.GetDirection());
            }
         }
      }
      
      override public function OnCreateSkill(param1:GameObject, param2:RigidBody, param3:SkillParam) : void
      {
         var _loc7_:Object = null;
         var _loc9_:Vector2D = null;
         var _loc4_:Vector2D = null;
         _loc7_ = null;
         var _loc10_:int = 0;
         var _loc8_:Array = null;
         var _loc5_:GameObject = null;
         var _loc6_:GameObject = null;
         _loc4_ = null;
         super.OnCreateSkill(param1,param2,param3);
         if(param3.shootAssetLink == "skill3_1")
         {
            _loc7_ = param3.otherdata || {};
            if(_loc7_.target)
            {
               _loc9_ = GameObject(_loc7_.target).Position;
               _loc4_ = param1.Position;
               _loc4_.y = this.manConfig.custom.skill3_1Y || 510;
               _loc4_.x = _loc9_.x;
               param1.setPosition(_loc4_);
            }
            this.skill3_1s.push([param1,_loc7_.target]);
         }
         else if(param3.shootAssetLink == "skill3_2" || param3.shootAssetLink == "skill3_1_1")
         {
            _loc7_ = param3.otherdata || {};
            if(_loc7_.target)
            {
               _loc10_ = 0;
               while(_loc10_ < this.skill3_1s.length)
               {
                  _loc8_ = this.skill3_1s[_loc10_];
                  _loc5_ = _loc8_[0];
                  _loc6_ = _loc8_[1];
                  if(_loc6_ == _loc7_.target)
                  {
                     _loc4_ = _loc8_[2];
                     param1.setPosition(_loc4_);
                     break;
                  }
                  _loc10_++;
               }
            }
         }
      }
      
      override public function RelaseSkill(param1:SkillConfigVO, param2:Vector2D, param3:Vector2D) : void
      {
         super.RelaseSkill(param1,param2,param3);
         this._targetInd++;
      }
      
      override protected function before_releaseSkillParam(param1:SkillParam) : void
      {
         super.before_releaseSkillParam(param1);
         if(CurrentState == "skill4")
         {
            param1.otherdata = {"target":this._targets[this._targetInd]};
         }
      }
   }
}

