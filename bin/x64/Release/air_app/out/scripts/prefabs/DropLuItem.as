package prefabs
{
   import com.wdcgame.engine.nape.utils.CollisionGroup;
   import com.wdcgame.prefabs.PrefabBasic;
   import com.wdcgame.tile.model.ObjectVO;
   import com.wdcgame.utils.Vector2D;
   import com.wdcgame.utils.ZSort;
   import flash.utils.Dictionary;
   import prefabs.scripts.DropLuItemEntity;
   
   public class DropLuItem extends PrefabBasic
   {
      
      private var dropData:Object;
      
      public function DropLuItem(param1:Object, param2:int, param3:int)
      {
         this.dropData = param1;
         var _loc5_:int = int(param1.itemid);
         var _loc6_:ObjectVO = new ObjectVO();
         _loc6_ = new ObjectVO();
         _loc6_.width = 32;
         _loc6_.height = 32;
         _loc6_.rotation = 0;
         _loc6_.x = param2;
         _loc6_.y = param3;
         _loc6_.name = "lu_drop_";
         _loc6_.createAtInit = true;
         var _loc4_:Dictionary = new Dictionary();
         _loc6_.properties = _loc4_;
         _loc4_["active"] = true;
         _loc4_["body"] = true;
         _loc4_["allowRotation"] = false;
         _loc4_["bodyType"] = "dy";
         _loc4_["shapeType"] = "Circle";
         _loc4_["density"] = 0.001;
         _loc4_["dynamicFriction"] = 0.12;
         _loc4_["collisionGroup"] = 4096;
         _loc4_["collisionMask"] = 0x0100 | 0x0200 | 0x0400 | CollisionGroup.groundNoMonster | 2 | 0x80;
         _loc4_["fluidEnabled"] = false;
         _loc4_["fluidGroup"] = 0;
         _loc4_["mcRender"] = "map.drop_" + _loc5_;
         _loc4_ = _loc6_.properties;
         _loc4_["whoTriggerTag"] = "player;horse";
         _loc4_["zSort"] = ZSort.getManStartZ() + 300 + DropDown.ZIndex;
         DropDown.ZIndex++;
         super(_loc6_);
      }
      
      override protected function inInit() : void
      {
         var _loc3_:int = 0;
         var _loc2_:int = 0;
         var _loc1_:Vector2D = null;
         super.inInit();
         if(this.dropData.dropMode == 1)
         {
            _loc3_ = 50;
            _loc2_ = 1;
            if(Math.random() < 0.5)
            {
               _loc2_ = -1;
            }
            _loc1_ = new Vector2D((Math.random() * _loc3_ + _loc3_) * _loc2_,Math.random() * -_loc3_ - _loc3_);
            this.rigidBody.Velocity = _loc1_;
         }
         var _loc4_:DropLuItemEntity = new DropLuItemEntity();
         _loc4_.DropData = dropData;
         this.gameObject.addComponent(_loc4_);
         this.gameObject.mouseEnabled = this.gameObject.mouseChildren = false;
      }
   }
}

