package prefabs.scripts
{
   import com.wdcgame.engine.display.ComponentBase;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.phys.RigidBody;
   import com.ywxgame.models.manager.EventManager;
   
   public class Lev25AutoHitBattleItemEntity extends ComponentBase
   {
      
      private var _autoHit:Boolean;
      
      private var _currAutoHitCd:Number;
      
      private var _currCd:Number;
      
      private var _hitCdCfg:Number;
      
      private var autoTriggerGameObjects:Array;
      
      public function Lev25AutoHitBattleItemEntity()
      {
         super();
      }
      
      override public function Awake() : void
      {
         var _loc1_:String = null;
         var _loc2_:GameObject = null;
         super.Awake();
         _hitCdCfg = this.gameObject.objectVo.properties.hitCd || 5;
         EventManager.on("evt_OnHurt",this.onHurt1);
         this._autoHit = true;
         this.gameObject.objectVo.properties.autoHit = true;
         this._currAutoHitCd = this.gameObject.objectVo.properties.autoHitCd || 2;
         this.autoTriggerGameObjects = [];
         var _loc3_:Array = this.gameObject.objectVo.properties["autoHitTriggerNames"].split(";");
         var _loc4_:int = 0;
         _loc4_ = 0;
         while(_loc4_ < _loc3_.length)
         {
            _loc1_ = _loc3_[_loc4_];
            _loc2_ = GameObject.FindGameObjectByName(_loc1_);
            if(_loc2_)
            {
               autoTriggerGameObjects.push(_loc2_);
            }
            _loc4_++;
         }
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         var _loc2_:int = 0;
         super.doInAdvance(param1);
         if(_currCd > 0)
         {
            _currCd -= param1;
            if(_currCd <= 0)
            {
               _currCd = 0;
               back();
            }
         }
         if(_autoHit)
         {
            if(_currAutoHitCd > 0)
            {
               _currAutoHitCd -= param1;
               if(_currAutoHitCd <= 0)
               {
                  _currAutoHitCd = this.gameObject.objectVo.properties.autoHitCd || 2;
                  _loc2_ = 0;
                  while(_loc2_ < this.autoTriggerGameObjects.length)
                  {
                     this.autoTriggerGameObjects[_loc2_].TriggerIn(null);
                     _loc2_++;
                  }
               }
            }
         }
      }
      
      private function onHurt1(param1:Object) : void
      {
         if(param1.gameObject.Id != this.gameObject.Id)
         {
            return;
         }
         if(_currCd > 0)
         {
            return;
         }
         _currAutoHitCd = 0;
         _autoHit = !_autoHit;
         this.gameObject.objectVo.properties.autoHit = _autoHit;
         if(_autoHit)
         {
            _currAutoHitCd = this.gameObject.objectVo.properties.autoHitCd || 2;
         }
         _currCd = _hitCdCfg;
         var _loc2_:RigidBody = this.gameObject.getComponent(RigidBody) as RigidBody;
         if(_loc2_)
         {
            _loc2_.active = false;
         }
      }
      
      private function back() : void
      {
         var _loc1_:RigidBody = this.gameObject.getComponent(RigidBody) as RigidBody;
         if(_loc1_)
         {
            _loc1_.active = true;
         }
      }
      
      override public function Destroy() : void
      {
         EventManager.off("evt_OnHurt",this.onHurt1);
         super.Destroy();
      }
   }
}

