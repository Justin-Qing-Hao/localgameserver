package viewers.entitys.enemys
{
   import com.wdcgame.engine.animation.DragonBoneAnimator;
   import com.wdcgame.engine.model.ManConfigVO;
   import com.wdcgame.engine.model.ManResourceVO;
   import dragonBones.Bone;
   import prefabs.scripts.MonsterEntity;
   
   public class E2104001 extends MonsterEntity
   {
      
      private var diaoxiang:Bone;
      
      private var _last:Boolean;
      
      private var curr:String;
      
      private var _lastState:String;
      
      private var tag:String;
      
      private var tags:Vector.<String>;
      
      public function E2104001(param1:Boolean, param2:ManConfigVO, param3:ManResourceVO, param4:Boolean, param5:Boolean, param6:int)
      {
         super(param1,param2,param3,param4,param5,param6);
      }
      
      override public function Awake() : void
      {
         super.Awake();
         diaoxiang = DragonBoneAnimator(_animator).armature.getBone("diaoxiang");
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         super.doInAdvance(param1);
      }
      
      override protected function doIn1Second() : void
      {
         super.doIn1Second();
         checkState();
      }
      
      override public function onDamage(param1:Number) : void
      {
         super.onDamage(param1);
         checkState();
      }
      
      private function checkState() : void
      {
         var _loc1_:Number = this.userVo.hp / this.userVo.allhpMax;
         curr = "1";
         if(diaoxiang)
         {
            if(_loc1_ <= 0)
            {
               curr = "5";
            }
            else if(_loc1_ <= 0.25)
            {
               curr = "4";
            }
            else if(_loc1_ <= 0.5)
            {
               curr = "3";
            }
            else if(_loc1_ <= 0.75)
            {
               curr = "2";
            }
            if(curr != _lastState)
            {
               diaoxiang.childArmature.animation.gotoAndPlay(curr);
               _lastState = curr;
            }
         }
      }
      
      override protected function deadFade() : void
      {
      }
      
      override protected function onDeadPlayComplete() : void
      {
      }
   }
}

