package prefabs.scripts
{
   import com.wdcgame.engine.display.ComponentBase;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.model.Collision2D;
   import com.wdcgame.engine.phys.RigidBody;
   import com.wdcgame.tile.model.ObjectVO;
   import com.ywxgame.models.manager.EventManager;
   
   public class Lev23_3BattleItemEntity extends ComponentBase
   {
      
      private var hitCd:Number;
      
      private var currCd:Number;
      
      private var objectVo:ObjectVO;
      
      public function Lev23_3BattleItemEntity()
      {
         super();
      }
      
      override public function Awake() : void
      {
         super.Awake();
         this.objectVo = this.gameObject.objectVo;
         if(objectVo.properties.hasOwnProperty("hitCd"))
         {
            hitCd = objectVo.properties.hitCd;
         }
         EventManager.on("evt_onHit",this.onHit);
      }
      
      override public function Destroy() : void
      {
         EventManager.off("evt_onHit",this.onHit);
         super.Destroy();
      }
      
      private function onHit() : void
      {
         if(currCd > 0)
         {
            return;
         }
         currCd = hitCd;
         var _loc1_:RigidBody = this.gameObject.getComponent(RigidBody) as RigidBody;
         if(_loc1_)
         {
            _loc1_.active = false;
         }
      }
      
      override public function OnSensorEnter(param1:Collision2D) : void
      {
         super.OnSensorEnter(param1);
      }
      
      override public function OnHurt(param1:int) : void
      {
         super.OnHurt(param1);
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         super.doInAdvance(param1);
         if(currCd > 0)
         {
            currCd -= param1;
            if(currCd <= 0)
            {
               currCd = 0;
               back();
            }
         }
      }
      
      private function back() : void
      {
         var _loc4_:Array = null;
         var _loc5_:int = 0;
         var _loc1_:String = null;
         var _loc3_:GameObject = null;
         if(this.objectVo.properties.hasOwnProperty("hitTriggerNames"))
         {
            _loc4_ = this.objectVo.properties["hitTriggerNames"].split(";");
            _loc5_ = 0;
            _loc5_ = 0;
            while(_loc5_ < _loc4_.length)
            {
               _loc1_ = _loc4_[_loc5_];
               _loc3_ = GameObject.FindGameObjectByName(_loc1_);
               _loc3_.active = false;
               _loc5_++;
            }
         }
         var _loc2_:RigidBody = this.gameObject.getComponent(RigidBody) as RigidBody;
         if(_loc2_)
         {
            _loc2_.active = true;
         }
      }
   }
}

