package viewers.entitys.enemys
{
   import com.wdcgame.engine.animation.DragonBoneAnimator;
   import com.wdcgame.engine.model.ManConfigVO;
   import com.wdcgame.engine.model.ManResourceVO;
   import dragonBones.Bone;
   import prefabs.scripts.HorseEntity;
   
   public class E170332301 extends HorseEntity
   {
      
      public function E170332301(param1:Boolean, param2:ManConfigVO, param3:ManResourceVO, param4:Boolean, param5:Boolean, param6:int)
      {
         super(param1,param2,param3,param4,param5,param6);
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         var _loc2_:Bone = DragonBoneAnimator(this._animator).armature.getBone("要翻转的图层");
         if(_loc2_)
         {
            _loc2_.display.scaleX = this.GetDirection().x;
            if(_loc2_.display.scaleX < 0)
            {
               _loc2_.display.rotation = -66;
            }
            else
            {
               _loc2_.display.rotation = 0;
            }
         }
         super.doInAdvance(param1);
      }
   }
}

