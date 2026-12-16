package viewers.entitys.enemys
{
   import com.wdcgame.engine.animation.DragonBoneAnimator;
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.model.ManConfigVO;
   import com.wdcgame.engine.model.ManResourceVO;
   import com.wdcgame.utils.Vector2D;
   import dragonBones.Bone;
   import dragonBones.events.FrameEvent;
   import flash.media.SoundChannel;
   import flash.media.SoundTransform;
   import flash.utils.clearInterval;
   import flash.utils.setInterval;
   import prefabs.scripts.MonsterEntity;
   
   public class E906201 extends MonsterEntity
   {
      
      private var walkSound:SoundChannel;
      
      private var checkInter:uint;
      
      private var volume:Number;
      
      public function E906201(param1:Boolean, param2:ManConfigVO, param3:ManResourceVO, param4:Boolean, param5:Boolean, param6:int)
      {
         super(param1,param2,param3,param4,param5,param6);
      }
      
      override public function Awake() : void
      {
         super.Awake();
         var _loc1_:Number = 5;
         var _loc2_:Object = this.manConfig.custom;
         if(_loc2_ && _loc2_.hasOwnProperty("delayDead"))
         {
            _loc1_ = Number(_loc2_.delayDead);
         }
         GameFrame.juggler.delayCall(this.gotoskill1,_loc1_);
         this.volume = -1;
         this.checkInter = setInterval(this.checkSound,1000);
      }
      
      private function checkSound() : void
      {
         var _loc1_:SoundTransform = null;
         _loc1_ = null;
         if(this.isDie || this.deleted)
         {
            if(this.walkSound)
            {
               this.walkSound.stop();
               this.walkSound = null;
            }
            clearInterval(this.checkInter);
            return;
         }
         if(GameFrame.current.isPaused && this.volume == -1)
         {
            if(this.walkSound)
            {
               this.volume = this.walkSound.soundTransform.volume;
               _loc1_ = this.walkSound.soundTransform;
               _loc1_.volume = 0;
               this.walkSound.soundTransform = _loc1_;
            }
         }
         if(GameFrame.current.isPaused == false && this.volume != -1)
         {
            if(this.walkSound)
            {
               _loc1_ = this.walkSound.soundTransform;
               _loc1_.volume = this.volume;
               this.walkSound.soundTransform = _loc1_;
               this.volume = -1;
            }
         }
      }
      
      override public function OnDestroy() : void
      {
         if(this.walkSound)
         {
            this.walkSound.stop();
            this.walkSound = null;
         }
         super.OnDestroy();
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         var _loc2_:Bone = DragonBoneAnimator(this._animator).armature.getBone("图层 11");
         if(_loc2_)
         {
            _loc2_.display.scaleX = this.GetDirection().x;
         }
         if(CurrentState != "walk" && this.walkSound)
         {
            this.walkSound.stop();
            this.walkSound = null;
         }
         if(CurrentState == "dead1")
         {
            return;
         }
         if(CurrentState == "walk" && !this.walkSound)
         {
            this.walkSound = this.playLoopSound("walk");
         }
         super.doInAdvance(param1);
      }
      
      private function gotoskill1() : void
      {
         if(this.userVo.isDie == false && this.gameObject.deleted == false)
         {
            this.wudiObjec.push(1);
            this.CanAI = false;
            this.PauseCurrentAI();
            this.ClearCurrentAI();
            this.ToIdle();
            this.ToPlay("dead1");
            DragonBoneAnimator(this._animator).armature.addEventListener("animationFrameEvent",aniFrameEvent);
            this.playSound("dead1");
         }
      }
      
      override protected function getNeedWudiEffect() : Boolean
      {
         if(this.CurrentState == "dead1")
         {
            return true;
         }
         return super.getNeedWudiEffect();
      }
      
      protected function aniFrameEvent(param1:FrameEvent) : void
      {
         var _loc2_:Vector2D = new Vector2D(this.manConfig.walkSpeed);
         var _loc3_:Object = this.manConfig.custom;
         if(_loc3_ && _loc3_.hasOwnProperty("runSpeed"))
         {
            _loc2_.x = _loc3_.runSpeed;
         }
         _loc2_.x *= this.GetDirection().x;
         this.body.collisionGroup = 0;
         this.body.collisionMask = 0;
         this.body.gravMass = 0;
         this.body.Velocity = _loc2_;
         GameFrame.juggler.delayCall(this.todie,2);
      }
      
      private function todie() : void
      {
         this.userVo.isKillBySelf = true;
         this.userVo.SetHp(0);
      }
   }
}

