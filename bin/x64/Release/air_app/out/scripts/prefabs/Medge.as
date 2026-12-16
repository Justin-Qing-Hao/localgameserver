package prefabs
{
   import com.wdcgame.engine.nape.utils.CBTypes;
   import com.wdcgame.prefabs.PrefabBasic;
   import com.wdcgame.tile.model.ObjectVO;
   import flash.utils.Dictionary;
   import prefabs.scripts.MedgeEntity;
   
   public class Medge extends PrefabBasic
   {
      
      public function Medge(param1:ObjectVO)
      {
         super(param1);
      }
      
      override protected function beforeInit() : void
      {
         var _loc1_:Dictionary = this.objectVo.properties;
         _loc1_.body = true;
         _loc1_.bodyType = "st";
         _loc1_.tag = "medge";
         _loc1_["collisionGroup"] = 8192;
         _loc1_["collisionMask"] = 128;
         _loc1_["allowRotation"] = false;
         _loc1_["shapeType"] = "Polygon";
         super.beforeInit();
      }
      
      override protected function inInit() : void
      {
         super.inInit();
         this.rigidBody.addCbTypes(CBTypes.edgeType);
         this.gameObject.addComponent(new MedgeEntity(this.objectVo));
      }
   }
}

