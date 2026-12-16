package viewers.entitys.enemys
{
   import com.wdcgame.engine.ai.actions.FollowNoDirAI;
   import com.wdcgame.engine.animation.DragonBoneAnimator;
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.entitys.CharEntity;
   import com.wdcgame.engine.model.ManConfigVO;
   import com.wdcgame.engine.model.ManResourceVO;
   import com.wdcgame.engine.model.SkillConfigVO;
   import com.wdcgame.utils.SimpleTextLog;
   import com.wdcgame.utils.Vector2D;
   import flash.geom.Point;
   import prefabs.scripts.MonsterEntity;
   
   public class E401511 extends MonsterEntity
   {
      
      private var daoLayers:Array;
      
      private var _boneCount:int;
      
      private var _lastAc:String;
      
      private var _fai:FollowNoDirAI;
      
      private var _delayHideBones:Object;
      
      private var _target:Vector2D;
      
      private var _isSkill5:Boolean;
      
      public function E401511(param1:Boolean, param2:ManConfigVO, param3:ManResourceVO, param4:Boolean, param5:Boolean, param6:int)
      {
         super(param1,param2,param3,param4,param5,param6);
      }
      
      override public function Awake() : void
      {
         super.Awake();
         resetBone();
         if(this.manConfig.custom && this.manConfig.custom.delayHideBones)
         {
            _delayHideBones = this.manConfig.custom.delayHideBones;
         }
         else
         {
            _delayHideBones = {
               "skill4":15,
               "protectSKill":3,
               "skill5":9
            };
         }
         SetDirection(Vector2D.right);
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         super.doInAdvance(param1);
         if(!_fai && this.gameObject.parentGameObject)
         {
            _fai = new FollowNoDirAI(this,this.gameObject.parentGameObject,new Point(-160,-66),this.manConfig.walkSpeed);
         }
         if(_fai)
         {
            if(_fai.parent && (_fai.parent.deleted || _fai.parent.isDie))
            {
               _fai.destroy();
               _fai = null;
            }
         }
         if(_isSkill5 && CurrentState != "skill5")
         {
            _isSkill5 = false;
         }
         if(_isSkill5)
         {
            return;
         }
         if(_fai)
         {
            _fai.advanceTime(param1);
         }
      }
      
      private function hideBone(param1:int) : void
      {
         var _loc2_:Array = null;
         var _loc3_:int = 0;
         while(param1 > 0)
         {
            _loc2_ = this.daoLayers.shift();
            _loc3_ = 0;
            while(_loc3_ < _loc2_.length)
            {
               DragonBoneAnimator(_animator).armature.getBone(_loc2_[_loc3_]).visible = false;
               _loc3_++;
            }
            param1--;
         }
      }
      
      private function showBones() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Array = null;
         var _loc3_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < daoLayers.length)
         {
            _loc1_ = this.daoLayers[_loc2_];
            _loc3_ = 0;
            while(_loc3_ < _loc1_.length)
            {
               DragonBoneAnimator(_animator).armature.getBone(_loc1_[_loc3_]).visible = true;
               _loc3_++;
            }
            _loc2_++;
         }
      }
      
      private function resetBone() : void
      {
         this.daoLayers = [["dao1"],["dao2"],["dao3"],["dao4"],["dao5"],["dao6"],["dao7"],["dao8"],["dao9","dao9-1"],["dao10","dao10-1"],["dao11"],["dao12"]];
         this._boneCount = this.daoLayers.length * 3;
      }
      
      public function attack1(param1:Vector2D) : void
      {
         _lastAc = "attack1";
         var _loc2_:int = 3;
         SimpleTextLog.getIns().log2("attack1_boneCount=" + _boneCount,"需要=" + _loc2_);
         if(_boneCount >= _loc2_)
         {
            _boneCount -= _loc2_;
            hideBone(1);
            _target = param1;
            ToAttack("attack1");
         }
      }
      
      public function skill2(param1:Vector2D) : void
      {
         _lastAc = "skill2";
         var _loc2_:int = 6;
         SimpleTextLog.getIns().log2("skill2_boneCount=" + _boneCount,"需要=" + _loc2_);
         if(_boneCount >= _loc2_)
         {
            _boneCount -= _loc2_;
            hideBone(_loc2_ / 3);
            _target = param1;
            ToAttack("skill2");
         }
      }
      
      public function skill4() : void
      {
         _lastAc = "skill4";
         var _loc1_:int = 6;
         SimpleTextLog.getIns().log2("skill4_boneCount=" + _boneCount,"需要=" + _loc1_);
         if(_boneCount >= _loc1_)
         {
            _boneCount -= _loc1_;
            GameFrame.juggler.delayCall(hideBone,_delayHideBones["skill4"] / 30,_loc1_ / 3);
            ToAttack("skill4");
         }
      }
      
      public function skill5() : void
      {
         _lastAc = "skill5";
         var _loc1_:int = 1;
         SimpleTextLog.getIns().log2("skill5_boneCount=" + _boneCount,"需要=" + _loc1_);
         if(_boneCount >= _loc1_)
         {
            resetBone();
            GameFrame.juggler.delayCall(showBones,_delayHideBones["skill5"] / 30);
            _isSkill5 = true;
            ToAttack("skill5");
         }
      }
      
      public function protectSKill(param1:Vector2D) : Boolean
      {
         var _loc3_:SkillConfigVO = null;
         _lastAc = "protect";
         var _loc2_:int = 6;
         SimpleTextLog.getIns().log2("_boneCount=" + _boneCount,"需要=" + _loc2_);
         if(_boneCount >= _loc2_)
         {
            _boneCount -= _loc2_;
            GameFrame.juggler.delayCall(hideBone,_delayHideBones["protectSKill"] / 30,_loc2_ / 3);
            _loc3_ = this.getSkillByAc("protect");
            RelaseSkill(_loc3_,param1.clone(),this.GetDirection());
            return true;
         }
         return false;
      }
      
      override public function RelaseSkill(param1:SkillConfigVO, param2:Vector2D, param3:Vector2D) : void
      {
         var _loc4_:CharEntity = null;
         if(CurrentState == "attack1" || CurrentState == "skill2")
         {
            param2 = _target.clone();
         }
         super.RelaseSkill(param1,param2,param3);
         if(this.gameObject.parentGameObject)
         {
            _loc4_ = this.gameObject.parentGameObject.getComponent(CharEntity) as CharEntity;
            if(_loc4_)
            {
               this.userVo.CloneUvoAllProperty(_loc4_.userVo);
            }
         }
      }
      
      override protected function canWalk() : Boolean
      {
         return true;
      }
   }
}

