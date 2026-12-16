package prefabs
{
   import com.wdcgame.prefabs.PrefabBasic;
   import com.wdcgame.tile.model.ObjectVO;
   import flash.utils.Dictionary;
   import prefabs.scripts.ChangeGroundItemEntity;
   
   public class ChangeGroundItem extends PrefabBasic
   {
      
      public function ChangeGroundItem(param1:ObjectVO)
      {
         super(param1);
      }
      
      override protected function beforeInit() : void
      {
         var _loc1_:Dictionary = this.objectVo.properties;
         _loc1_["body"] = true;
         if(_loc1_.hasOwnProperty("shapeType") == false)
         {
            _loc1_["shapeType"] = "Polygon";
         }
         if(_loc1_.hasOwnProperty("CollisionGroup"))
         {
            _loc1_["collisionGroup"] = _loc1_.CollisionGroup;
            _loc1_["sensorGroup"] = _loc1_.CollisionGroup;
         }
         else
         {
            _loc1_["collisionGroup"] = 256;
            _loc1_["sensorGroup"] = 256;
         }
         if(_resvo)
         {
            if(_resvo.resourceType == 11)
            {
               this.objectVo.properties.bres = getAssetUrl();
            }
            else if(_resvo.resourceType == 31)
            {
               this.objectVo.properties.dres = getAssetUrl();
            }
            else if(_resvo.resourceType == 41)
            {
               this.objectVo.properties.mres = getAssetUrl();
            }
         }
         super.beforeInit();
      }
      
      override protected function inInit() : void
      {
         super.inInit();
         this.gameObject.addComponent(new ChangeGroundItemEntity(this.objectVo));
      }
   }
}

