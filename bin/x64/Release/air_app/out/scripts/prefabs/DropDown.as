package prefabs
{
   import com.wdcgame.engine.model.drops.DropParamBase;
   import com.wdcgame.prefabs.PrefabBasic;
   import com.wdcgame.tile.model.ObjectVO;
   import com.wdcgame.utils.ZSort;
   import flash.utils.Dictionary;
   import models.vo.DropVO;
   import models.vo.module.ItemVoManager;
   import models.vo.module.PropVo;
   import prefabs.scripts.DropDownEntity;
   
   public class DropDown extends PrefabBasic
   {
      
      public static var ZIndex:int = 0;
      
      private var dropParame:DropParamBase;
      
      private var entityClass:Class;
      
      public var Entity:DropDownEntity;
      
      public function DropDown(param1:ObjectVO, param2:DropParamBase = null, param3:Class = null)
      {
         var _loc4_:Dictionary = null;
         var _loc5_:DropVO = null;
         var _loc6_:PropVo = null;
         this.entityClass = param3;
         this.dropParame = param2;
         if(!param1)
         {
            param1 = new ObjectVO();
            param1.width = 60;
            param1.height = 60;
            param1.rotation = 0;
            param1.x = param2.Position.x;
            param1.y = param2.Position.y - 100;
            param1.name = "drop_";
            if(param2)
            {
               param1.name = "drop_" + DropVO(param2.DropVo).type;
            }
            param1.createAtInit = true;
            _loc4_ = new Dictionary();
            param1.properties = _loc4_;
            _loc4_["active"] = true;
            _loc4_["body"] = true;
            _loc4_["allowRotation"] = false;
            _loc4_["bodyType"] = "dy";
            _loc4_["shapeType"] = "Circle";
            _loc4_["density"] = 0.001;
            _loc4_["collisionGroup"] = 4096;
            _loc4_["collisionMask"] = 0;
            _loc4_["fluidEnabled"] = false;
            _loc4_["fluidGroup"] = 0;
            _loc5_ = this.dropParame.DropVo as DropVO;
            if(_loc5_.getIsItem() || _loc5_.getIsEquip() || _loc5_.getIsFeather() || _loc5_.getIsRune())
            {
               _loc4_["collisionMask"] = 0x0100 | 0x0200 | 0x0400;
               _loc6_ = ItemVoManager.getIns().getPropVoById(int(_loc5_.subType));
               if(_loc6_)
               {
                  if(_loc6_.propType == 1014)
                  {
                     param1.width = 32;
                     param1.height = 32;
                     param1.name = "drop_item_" + _loc6_.propType;
                  }
                  else if(_loc6_.bodySize > 0)
                  {
                     param1.width = _loc6_.bodySize;
                     param1.height = _loc6_.bodySize;
                  }
               }
            }
         }
         _loc4_ = param1.properties;
         _loc4_["whoTriggerTag"] = "player;horse";
         _loc4_["zSort"] = ZSort.getManStartZ() + 300 + DropDown.ZIndex;
         ZIndex = ZIndex + 1;
         super(param1);
      }
      
      override protected function inInit() : void
      {
         var _loc2_:PropVo = null;
         super.inInit();
         if(entityClass != null)
         {
            Entity = new entityClass(dropParame);
         }
         else
         {
            Entity = new DropDownEntity(dropParame,objectVo);
         }
         var _loc1_:DropVO = this.dropParame.DropVo as DropVO;
         if(_loc1_.getIsItem() || _loc1_.getIsEquip() || _loc1_.getIsFeather() || _loc1_.getIsRune())
         {
            _loc2_ = ItemVoManager.getIns().getPropVoById(int(_loc1_.subType));
            if(_loc2_)
            {
               if(_loc2_.propType != 1014)
               {
                  this.gameObject.name = "drop_can_give_item";
               }
            }
         }
         this.gameObject.addComponent(Entity);
         this.gameObject.mouseEnabled = this.gameObject.mouseChildren = false;
         this.dropParame = null;
      }
   }
}

