package viewers.entitys.enemys
{
   import com.wdcgame.engine.animation.DragonBoneAnimator;
   import com.wdcgame.engine.model.ManConfigVO;
   import com.wdcgame.engine.model.ManResourceVO;
   import dragonBones.Bone;
   import prefabs.scripts.MonsterEntity;
   
   public class E401301 extends MonsterEntity
   {
      
      private var _wqState:int = 1;
      
      private var _currChangeAc:String;
      
      public function E401301(param1:Boolean, param2:ManConfigVO, param3:ManResourceVO, param4:Boolean, param5:Boolean, param6:int)
      {
         super(param1,param2,param3,param4,param5,param6);
      }
      
      override public function ToAttack(param1:String, param2:String = null) : void
      {
         var _loc3_:Boolean = false;
         _currChangeAc = null;
         if(this._wqState == 5)
         {
            _loc3_ = false;
            if(param1 != "protect")
            {
               param1 = "skill5";
            }
            _currChangeAc = param1;
         }
         super.ToAttack(param1,param2);
         if(CurrentState == "skill5")
         {
            _wqState = 1;
         }
         if(CurrentState == "skill1" || CurrentState == "skill2" || CurrentState == "skill3" || CurrentState == "skill4" || CurrentState == "protect")
         {
            _wqState = _wqState + 1;
         }
      }
      
      private function changeWuqi() : void
      {
         var _loc4_:String = null;
         var _loc2_:Bone = null;
         var _loc1_:Bone = null;
         var _loc3_:Bone = null;
         var _loc5_:DragonBoneAnimator = this._animator as DragonBoneAnimator;
         if(_loc5_)
         {
            _loc4_ = "a" + this._wqState;
            if(_loc4_ == "a0")
            {
               _loc4_ = "a1";
            }
            try
            {
               _loc2_ = _loc5_.armature.getBone("wuqi");
               if(_loc2_.childArmature)
               {
                  _loc2_.childArmature.animation.gotoAndPlay(_loc4_);
               }
               _loc1_ = _loc5_.armature.getBone("wuqi1");
               if(_loc1_)
               {
                  _loc1_.childArmature.animation.gotoAndPlay(_loc4_);
               }
               _loc3_ = _loc5_.armature.getBone("wuqi2");
               if(_loc3_)
               {
                  _loc3_.childArmature.animation.gotoAndPlay(_loc4_);
               }
            }
            catch(error:Error)
            {
               error;
            }
         }
      }
      
      override protected function AnimatorPlay(param1:String) : void
      {
         super.AnimatorPlay(param1);
         changeWuqi();
      }
      
      override public function isChangeActionState() : String
      {
         return this._currChangeAc;
      }
   }
}

