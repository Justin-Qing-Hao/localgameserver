package prefabs
{
   import com.wdcgame.prefabs.PrefabBasic;
   import com.wdcgame.tile.model.ObjectVO;
   import flash.utils.Dictionary;
   import prefabs.scripts.BgMusicEntity;
   
   public class BgMusic extends PrefabBasic
   {
      
      public function BgMusic(param1:ObjectVO)
      {
         super(param1);
      }
      
      override protected function beforeInit() : void
      {
         var _loc1_:Dictionary = this.objectVo.properties;
         _loc1_.active = true;
         _loc1_.body = true;
         _loc1_.bodyType = "st";
         _loc1_.tag = "items";
         if(!_loc1_.hasOwnProperty("deleteAfterEnter"))
         {
            _loc1_["deleteAfterEnter"] = true;
         }
         _loc1_["collisionGroup"] = 268435456;
         _loc1_["collisionMask"] = 0;
         _loc1_["sensorGroup"] = 268435456;
         _loc1_["allowRotation"] = false;
         _loc1_["shapeType"] = "Polygon";
         _loc1_["whoTriggerTag"] = "player";
         super.beforeInit();
      }
      
      override protected function inInit() : void
      {
         super.inInit();
         if(this.objectVo.properties.mids)
         {
            this.rigidBody.collisionGroup = 2;
            this.rigidBody.setSensor(true,268435456,-1);
         }
         else
         {
            this.rigidBody.setSensor(true,this.objectVo.properties["sensorGroup"],2);
         }
         this.gameObject.addComponent(new BgMusicEntity(this.objectVo));
      }
   }
}

