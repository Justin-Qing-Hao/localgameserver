package prefabs.scripts
{
   import com.wdcgame.engine.display.ComponentBase;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.model.Collision2D;
   import com.wdcgame.engine.nape.utils.CollisionGroup;
   import com.wdcgame.engine.phys.RigidBody;
   import com.wdcgame.tile.display.TMXLayer;
   import com.wdcgame.utils.Vector2D;
   import viewers.container.BattleMapBase;
   
   public class Lev20_2CollTenTiaoEntity extends ComponentBase
   {
      
      private var rigidBody:RigidBody;
      
      public function Lev20_2CollTenTiaoEntity()
      {
         super();
      }
      
      override public function Awake() : void
      {
         super.Awake();
         this.rigidBody = this.gameObject.getComponent(RigidBody) as RigidBody;
         this.rigidBody.setSensor(true,CollisionGroup.SKILL_ROLE,1048576);
         this.gameObject.tag = "trigger";
      }
      
      override public function OnSensorEnter(param1:Collision2D) : void
      {
         var _loc12_:Array = null;
         var _loc11_:int = 0;
         var _loc2_:String = null;
         var _loc3_:GameObject = null;
         var _loc6_:RigidBody = null;
         var _loc8_:Array = null;
         _loc2_ = null;
         var _loc7_:GameObject = null;
         var _loc9_:Array = null;
         var _loc10_:int = 0;
         var _loc5_:String = null;
         var _loc4_:TMXLayer = null;
         super.OnSensorEnter(param1);
         if(param1.otherGameObject.tag == "items")
         {
            if(this.gameObject.objectVo.properties.hasOwnProperty("coll"))
            {
               if(param1.otherGameObject.name != this.gameObject.objectVo.properties.coll)
               {
                  return;
               }
            }
            _loc12_ = [];
            if(this.gameObject.objectVo.properties.hasOwnProperty("completeObjectNames"))
            {
               _loc12_ = this.gameObject.objectVo.properties.completeObjectNames.split(";");
            }
            _loc11_ = 0;
            while(_loc11_ < _loc12_.length)
            {
               _loc2_ = _loc12_[_loc11_];
               _loc3_ = GameObject.FindGameObjectByName(_loc2_);
               _loc6_ = _loc3_.getComponent(RigidBody) as RigidBody;
               if(_loc6_)
               {
                  _loc6_.Velocity = Vector2D.zero;
                  _loc6_.sensorMask = 0;
               }
               _loc11_++;
            }
            if(this.gameObject.objectVo.properties.hasOwnProperty("onDeleteDelotherNames"))
            {
               _loc8_ = this.gameObject.objectVo.properties["onDeleteDelotherNames"].split(";");
               _loc11_ = 0;
               while(_loc11_ < _loc8_.length)
               {
                  _loc2_ = _loc8_[_loc11_];
                  _loc7_ = GameObject.FindGameObjectByName(_loc2_);
                  if(_loc7_)
                  {
                     _loc7_.Destroy();
                  }
                  _loc11_++;
               }
            }
            if(this.gameObject.objectVo.properties.hasOwnProperty("delBgs"))
            {
               _loc9_ = this.gameObject.objectVo.properties.delBgs.split(";");
               _loc10_ = 0;
               while(_loc10_ < _loc9_.length)
               {
                  _loc5_ = _loc9_[_loc10_];
                  _loc4_ = BattleMapBase.Ins.map.GetLayerByName(_loc5_);
                  if(_loc4_)
                  {
                     _loc4_.destroy();
                  }
                  _loc10_++;
               }
            }
            if(this.gameObject.objectVo.properties.deleteAfterEnter)
            {
               param1.otherGameObject.TriggerIn(this.gameObject);
               this.gameObject.Destroy();
            }
         }
      }
      
      override public function TriggerIn(param1:Object) : void
      {
         super.TriggerIn(param1);
         this.gameObject.active = true;
      }
   }
}

