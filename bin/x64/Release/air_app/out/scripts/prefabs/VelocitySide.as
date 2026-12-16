package prefabs
{
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.model.buff.BuffVO;
   import com.wdcgame.prefabs.PrefabBasic;
   import com.wdcgame.tile.model.ObjectVO;
   import flash.utils.Dictionary;
   import prefabs.scripts.VeloSide2Entity;
   
   public class VelocitySide extends PrefabBasic
   {
      
      private var par:GameObject;
      
      private var buffvo:BuffVO;
      
      public function VelocitySide(param1:GameObject, param2:BuffVO, param3:int)
      {
         this.buffvo = param2;
         this.par = param1;
         var _loc4_:ObjectVO = new ObjectVO();
         _loc4_.properties = new Dictionary();
         _loc4_.x = param1.Position.x;
         _loc4_.y = param1.Position.y + param2.config.range.y;
         _loc4_.x += param2.config.range.x;
         _loc4_.width = param2.config.range.width;
         _loc4_.height = param2.config.range.height;
         _loc4_.name = "veloside2";
         _loc4_.properties.active = true;
         _loc4_.properties.body = true;
         _loc4_.properties.shapeType = "kc";
         _loc4_.properties["allowRotation"] = false;
         _loc4_.properties.velocity = param2.config.attributeV1 + ";" + param2.config.attributeV2;
         _loc4_.properties.shapeType = "Polygon";
         _loc4_.properties.whoTriggerTag = "man";
         super(_loc4_);
      }
      
      override protected function inInit() : void
      {
         super.inInit();
         rigidBody.collisionGroup = 2;
         rigidBody.setSensor(true,268435456,-1);
         this.gameObject.addComponent(new VeloSide2Entity(this.objectVo,this.par,this.buffvo));
      }
   }
}

