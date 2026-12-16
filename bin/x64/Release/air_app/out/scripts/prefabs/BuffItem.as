package prefabs
{
   import com.wdcgame.prefabs.PrefabBasic;
   import com.wdcgame.tile.model.ObjectVO;
   import flash.utils.Dictionary;
   import prefabs.scripts.BuffItemEntity;
   import prefabs.scripts.BuffTriggerEntity;
   
   public class BuffItem extends PrefabBasic
   {
      
      public function BuffItem(param1:ObjectVO)
      {
         var _loc2_:Dictionary = param1.properties;
         if(!_loc2_.hasOwnProperty("active"))
         {
            _loc2_["active"] = true;
         }
         _loc2_["body"] = true;
         super(param1);
      }
      
      override protected function inInit() : void
      {
         super.inInit();
         rigidBody.collisionGroup = 2;
         rigidBody.setSensor(true,268435456,-1);
         this.gameObject.addComponent(new BuffTriggerEntity(this.objectVo));
         this.gameObject.addComponent(new BuffItemEntity(this.objectVo));
         var _loc1_:Boolean = this.checkVisibleSkin();
         if(_loc1_)
         {
            this.gameObject.visible = false;
         }
      }
   }
}

