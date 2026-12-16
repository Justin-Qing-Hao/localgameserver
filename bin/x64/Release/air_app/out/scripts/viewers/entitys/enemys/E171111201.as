package viewers.entitys.enemys
{
   import com.wdcgame.engine.animation.DragonBoneAnimator;
   import com.wdcgame.engine.model.ManConfigVO;
   import com.wdcgame.engine.model.ManResourceVO;
   import dragonBones.Bone;
   import prefabs.scripts.MonsterEntity;
   
   public class E171111201 extends MonsterEntity
   {
      
      public function E171111201(param1:Boolean, param2:ManConfigVO, param3:ManResourceVO, param4:Boolean, param5:Boolean, param6:int)
      {
         super(param1,param2,param3,param4,param5,param6);
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         var _loc2_:Bone = DragonBoneAnimator(this._animator).armature.getBone("图层 11");
         if(_loc2_)
         {
            _loc2_.display.scaleX = this.GetDirection().x;
         }
         super.doInAdvance(param1);
      }
   }
}

