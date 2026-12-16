package prefabs.scripts
{
   import com.wdcgame.engine.animation.Animator;
   import com.wdcgame.engine.animation.DragonBoneAnimator;
   import com.wdcgame.engine.display.ComponentBase;
   import com.wdcgame.engine.ui.Camera2;
   import dragonBones.events.FrameEvent;
   
   public class Level8_2Door extends ComponentBase
   {
      
      private var ani:DragonBoneAnimator;
      
      public function Level8_2Door()
      {
         super();
      }
      
      override public function TriggerIn(param1:Object) : void
      {
         var _loc2_:String = null;
         super.TriggerIn(param1);
         if(param1)
         {
            _loc2_ = param1.name;
            ani = this.gameObject.getComponent(Animator) as DragonBoneAnimator;
            ani.armature.removeBoneByName(_loc2_);
            this.gameObject.objectVo.properties.hitNum--;
            if(this.gameObject.objectVo.properties.hitNum == 0)
            {
               DragonBoneAnimator(ani).armature.addEventListener("animationFrameEvent",aniFrameEvent);
               ani.Play("open");
            }
         }
      }
      
      protected function aniFrameEvent(param1:FrameEvent) : void
      {
         var _loc2_:BattleItemEntity = null;
         DragonBoneAnimator(ani).armature.removeEventListener("animationFrameEvent",aniFrameEvent);
         if(param1.frameLabel == "shake")
         {
            Camera2.Ins.Shake();
            this.gameObject.objectVo.properties.triggerInToDead = true;
            _loc2_ = this.gameObject.getComponent(BattleItemEntity) as BattleItemEntity;
            _loc2_.TriggerIn(null);
         }
      }
   }
}

