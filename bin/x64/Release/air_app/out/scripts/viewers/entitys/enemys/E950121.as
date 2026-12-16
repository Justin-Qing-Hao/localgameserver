package viewers.entitys.enemys
{
   import com.wdcgame.engine.animation.DragonBoneAnimator;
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
   import dragonBones.factories.NativeFactory;
   import prefabs.scripts.ManEntity;
   import prefabs.scripts.MonsterEntity;
   
   public class E950121 extends MonsterEntity
   {
      
      private var _targets:Array;
      
      private var _targetInd:int;
      
      private var skill4_2s:Array = [];
      
      private var skill1_2:GameObject;
      
      private var quan:Bone;
      
      private var skill1_2Body:RigidBody;
      
      private var skill1_2BodyPos:Vector2D;
      
      private var dir:int;
      
      private var skill1_3Ani:DragonBoneAnimator;
      
      private var skill1_4Ani:DragonBoneAnimator;
      
      private var skill1_:DragonBoneAnimator;
      
      private var quanVel:Vector2D;
      
      private var ppp:Array;
      
      private var skill1_4Pos:Array = [103.6,-47.85,147.8,-40.3,192.25,-34.5,236.85,-30.35,281.25,-27.4,325.7,-25.75,370,-25.85,416.15,-25.8,462.05,-27.55,507.9,-30.6,553.85,-35.25,599.65,-41.45,645.3,-49.6,690.5,-60,733.2,-72.1,773.8,-86.4,812.4,-104.4,847.25,-129.2,869.2,-166.2,858.7,-208.3,825.4,-238.25,785.45,-259.1,743.4,-275.1,700.65,-287.8,654.4,-298.95,607.6,-307.7,560.35,-314.5,512.9,-319.5,465.35,-322.75,417.65,-324.7,370,-324.3,323.55,-324.7,277.2,-322.95,230.95,-319.8,184.65,-315.05,138.5,-308.65,92.6,-300.35,47.15,-289.85,0.2,-276.25,-44.35,-259.65,-86.3,-237.7,-120.9,-205.1,-127.1,-158.15,-95.2,-118.95,-50.3,-93.45,-3.4,-75.45,44,-61.4,44,-61.4,44,-61.4,44,-61.4];
      
      private var skill1_3Pos:Array = [103.55,-67.25,147.45,-74.75,191.8,-80.55,236.4,-84.9,280.9,-87.8,325.55,-89.5,370,-90.85,416.15,-89.45,462.15,-87.65,508.3,-84.55,554.1,-79.95,599.95,-73.6,645.35,-65.5,690.45,-55.25,733.65,-43,775.6,-28.05,815.75,-8.8,851.15,17.7,869.9,57.3,854.05,98.9,816.8,128.35,774.75,148.35,731.8,163.5,688.4,175.8,643.9,185.8,598.7,193.95,553.05,200.1,507.15,204.55,461.4,207.65,415.65,209.45,370,207.65,325.65,209.5,281.45,207.85,237.3,205,193.15,200.8,149.15,195.15,105.2,187.65,61.55,178.25,10.85,164.4,-37.3,147.4,-82.5,124.9,-120.15,91.05,-126.35,41,-90.5,0.35,-42,-25.35,8.35,-43.5,59.25,-57.65,59.5,-57.65,59.75,-57.7,60.1,-57.4];
      
      public function E950121(param1:Boolean, param2:ManConfigVO, param3:ManResourceVO, param4:Boolean, param5:Boolean, param6:int)
      {
         super(param1,param2,param3,param4,param5,param6);
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         var _loc12_:int = 0;
         var _loc11_:Array = null;
         var _loc5_:GameObject = null;
         var _loc6_:GameObject = null;
         var _loc10_:Vector2D = null;
         var _loc4_:Vector2D = null;
         _loc4_ = null;
         var _loc3_:* = undefined;
         var _loc9_:* = undefined;
         var _loc2_:Vector2D = null;
         var _loc7_:Vector2D = null;
         var _loc8_:RigidBody = null;
         super.doInAdvance(param1);
         if(this.skill4_2s && this.skill4_2s.length > 0)
         {
            _loc12_ = 0;
            while(_loc12_ < this.skill4_2s.length)
            {
               _loc11_ = this.skill4_2s[_loc12_];
               _loc5_ = _loc11_[0];
               _loc6_ = _loc11_[1];
               if(_loc5_ && !_loc5_.deleted)
               {
                  _loc10_ = _loc6_.Position;
                  _loc4_ = _loc5_.Position;
                  _loc4_.x = _loc10_.x;
                  _loc5_.setPosition(_loc4_);
                  _loc11_[2] = _loc4_;
               }
               _loc12_++;
            }
         }
         if(skill1_2 && skill1_2.deleted)
         {
            skill1_2 = null;
         }
         if(this.skill1_2 && !skill1_2.deleted)
         {
            _loc4_ = this.skill1_2.Position;
            _loc3_ = 0;
            _loc9_ = 0;
            if(ppp.length > 0)
            {
               _loc3_ = ppp.shift();
            }
            if(ppp.length > 0)
            {
               _loc9_ = ppp.shift();
            }
            _loc2_ = new Vector2D(_loc3_ * dir,_loc9_);
            _loc7_ = _loc2_.subtract(this.quanVel);
            _loc8_ = skill1_2.getComponent(RigidBody) as RigidBody;
            _loc7_ = _loc7_.multiply(30);
            _loc7_ = GameFrame.normalToBodyVelocity(_loc7_.x,_loc7_.y);
            _loc8_.Velocity = _loc7_;
            this.quanVel = _loc2_;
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
            this.skill4_2s = [];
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
         if(param3.shootAssetLink == "skill4_2")
         {
            _loc7_ = param3.otherdata || {};
            if(_loc7_.target)
            {
               _loc9_ = GameObject(_loc7_.target).Position;
               _loc4_ = param1.Position;
               _loc4_.y = 510;
               _loc4_.x = _loc9_.x;
               param1.setPosition(_loc4_);
            }
            this.skill4_2s.push([param1,_loc7_.target]);
         }
         else if(param3.shootAssetLink == "skill4_4" || param3.shootAssetLink == "skill4_5")
         {
            _loc7_ = param3.otherdata || {};
            if(_loc7_.target)
            {
               _loc10_ = 0;
               while(_loc10_ < this.skill4_2s.length)
               {
                  _loc8_ = this.skill4_2s[_loc10_];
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
         else if(param3.shootAssetLink == "skill1_2")
         {
            if(CurrentState == "skill1")
            {
               this.ppp = this.skill1_3Pos.concat();
            }
            else if(CurrentState == "attack4")
            {
               this.ppp = this.skill1_4Pos.concat();
            }
            skill1_2 = param1;
            skill1_2BodyPos = param1.Position.clone();
            dir = param1.DirectionX;
            this.quanVel = new Vector2D(0,0);
         }
      }
      
      private function buildSkill1_3_4(param1:String) : DragonBoneAnimator
      {
         var _loc4_:int = 0;
         var _loc3_:DragonBoneAnimator = new DragonBoneAnimator();
         var _loc2_:NativeFactory = this.manRes.DragonFactorys[0];
         _loc4_ = 0;
         while(_loc4_ < manRes.ArmatureDragonArr.length)
         {
            if(manRes.ArmatureDragonArr[_loc4_].indexOf(param1) > -1)
            {
               _loc2_ = manRes.ArmatureDragonArr[_loc4_][0];
               break;
            }
            _loc4_++;
         }
         _loc3_.addArmature(_loc2_.buildArmature(param1));
         return _loc3_;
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

