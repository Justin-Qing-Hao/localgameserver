package viewers.entitys.weapons
{
   import com.wdcgame.engine.animation.DragonBoneAnimator;
   import com.wdcgame.engine.model.LevelParam;
   import com.wdcgame.engine.model.ManConfigVO;
   import com.wdcgame.engine.model.ManResourceVO;
   import com.wdcgame.engine.model.SkillConfigVO;
   import com.wdcgame.engine.model.SkillParam;
   import com.wdcgame.utils.Vector2D;
   import models.vo.players.ItemVo;
   import prefabs.scripts.MagicWeaponEntity;
   
   public class Tg extends MagicWeaponEntity
   {
      
      private var daoLayers:Array;
      
      private var _boneCount:int;
      
      private var _hurtPos:Vector2D;
      
      private var _idel1:Boolean;
      
      private var open:Boolean;
      
      private var _skillIds:Array = [];
      
      public function Tg(param1:Boolean, param2:ManConfigVO, param3:ManResourceVO, param4:Boolean, param5:Boolean, param6:int, param7:ItemVo, param8:LevelParam = null)
      {
         super(param1,param2,param3,param4,param5,param6,param7,param8);
      }
      
      override public function Awake() : void
      {
         super.Awake();
         resetBone();
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         super.doInAdvance(param1);
         if(_par)
         {
            this.gameObject.visible = _boneCount != 0;
         }
         else
         {
            this.gameObject.visible = false;
            this._body.Velocity = Vector2D.zero;
         }
         if(hided || _par && _par.visible == false)
         {
            this.gameObject.visible = false;
         }
      }
      
      override protected function onAnimationPlayCompleteAfter() : void
      {
         if(CurrentState == "skill1")
         {
            _idel1 = true;
         }
         if(_idel1)
         {
            ToPlayIdle1();
         }
      }
      
      override protected function onCdOK() : void
      {
         super.onCdOK();
         ToPlayIdle();
         _idel1 = false;
         resetBone();
         showBones();
         if(open)
         {
            open = false;
         }
      }
      
      private function ToPlayIdle1() : void
      {
         var _loc1_:String = "idle1";
         setCurrentState(_loc1_);
      }
      
      override public function ToPlayIdle() : void
      {
         if(_idel1)
         {
            ToPlayIdle1();
            return;
         }
         super.ToPlayIdle();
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
      
      override protected function onRleaseSkill(param1:SkillConfigVO) : void
      {
         super.onRleaseSkill(param1);
      }
      
      private function calAc(param1:String) : String
      {
         if(param1 == "skill2")
         {
            if(_boneCount < 3)
            {
               param1 = null;
            }
         }
         else if(param1 == "skill3")
         {
            if(_boneCount < 6)
            {
               param1 = calAc("skill2");
            }
         }
         else if(param1 == "skill4")
         {
            if(_boneCount < 9)
            {
               param1 = calAc("skill3");
            }
         }
         return param1;
      }
      
      public function ToAttackByRole(param1:String, param2:int, param3:Vector2D) : void
      {
         if(!open)
         {
            return;
         }
         param1 = calAc(param1);
         if(param1 == null)
         {
            return;
         }
         var _loc4_:Boolean = _skillIds.indexOf(param2) > -1;
         if(_loc4_)
         {
            return;
         }
         _skillIds.push(param2);
         _hurtPos = param3;
         toAttack(param1,getSkillByAc(param1));
         switch(param1)
         {
            case "skill2":
               _boneCount -= 3;
               hideBone(1);
               break;
            case "skill3":
               _boneCount -= 6;
               hideBone(2);
               break;
            case "skill4":
               _boneCount -= 9;
               hideBone(3);
         }
      }
      
      override public function RelaseSkill(param1:SkillConfigVO, param2:Vector2D, param3:Vector2D) : void
      {
         param2 = _hurtPos;
         if(CurrentState == "skill1")
         {
            open = true;
            param2 = this.GetPosition();
         }
         param1.owner = "magicWeapon_tg";
         super.RelaseSkill(param1,param2,param3);
      }
      
      override public function CheckRing(param1:SkillParam) : void
      {
      }
      
      public function ResetSkill(param1:int) : void
      {
         var _loc2_:int = _skillIds.indexOf(param1);
         if(_loc2_ > -1)
         {
            _skillIds.splice(_loc2_,1);
         }
      }
   }
}

