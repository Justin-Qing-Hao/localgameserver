package prefabs.scripts
{
   import com.wdcgame.engine.animation.Animator;
   import com.wdcgame.engine.animation.DragonBoneAnimator;
   import com.wdcgame.engine.display.ComponentBase;
   
   public class Magic4Door extends ComponentBase
   {
      
      public function Magic4Door()
      {
         super();
      }
      
      override public function TriggerIn(param1:Object) : void
      {
         var _loc4_:String = null;
         var _loc2_:DragonBoneAnimator = null;
         var _loc3_:BattleItemEntity = null;
         super.TriggerIn(param1);
         if(param1)
         {
            _loc4_ = param1.name;
            _loc2_ = this.gameObject.getComponent(Animator) as DragonBoneAnimator;
            _loc2_.armature.removeBoneByName(_loc4_);
            this.gameObject.objectVo.properties.hitNum--;
            if(this.gameObject.objectVo.properties.hitNum == 0)
            {
               this.gameObject.objectVo.properties.triggerInToDead = true;
               _loc3_ = this.gameObject.getComponent(BattleItemEntity) as BattleItemEntity;
               _loc3_.TriggerIn(null);
            }
         }
      }
   }
}

