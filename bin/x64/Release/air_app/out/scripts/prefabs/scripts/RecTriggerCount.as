package prefabs.scripts
{
   import com.wdcgame.engine.display.ComponentBase;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.phys.RigidBody;
   import com.wdcgame.tile.display.TMXLayer;
   import com.wdcgame.tile.model.ObjectVO;
   import viewers.container.BattleMapBase;
   
   public class RecTriggerCount extends ComponentBase
   {
      
      private var triggerCount:int;
      
      private var _objectVo:ObjectVO;
      
      public function RecTriggerCount()
      {
         super();
      }
      
      override public function Awake() : void
      {
         super.Awake();
         _objectVo = this.gameObject.objectVo;
         triggerCount = this.gameObject.objectVo.properties.triggerCount;
      }
      
      override public function TriggerIn(param1:Object) : void
      {
         super.TriggerIn(param1);
         triggerCount = triggerCount - 1;
         if(triggerCount <= 0)
         {
            hurtOver();
         }
      }
      
      private function hurtOver() : void
      {
         var _loc1_:RigidBody = this.gameObject.getComponent(RigidBody) as RigidBody;
         _loc1_.active = false;
         if(this._objectVo.properties["afterDeadTriggerNames"])
         {
            trigger();
         }
         if(this._objectVo.properties["afterDeadActiveNames"])
         {
            activeNames();
         }
         if(this._objectVo.properties["afterDeadDestoryTriggerNames"])
         {
            triggerDestroy();
         }
         if(this._objectVo.properties["afterDeadDestoryMapLayerNames"])
         {
            mapLayerDestroy();
         }
      }
      
      private function activeNames() : void
      {
         var _loc4_:int = 0;
         var _loc1_:String = null;
         var _loc2_:GameObject = null;
         var _loc3_:Array = this._objectVo.properties["afterDeadActiveNames"].split(";");
         _loc4_ = 0;
         while(_loc4_ < _loc3_.length)
         {
            _loc1_ = _loc3_[_loc4_];
            _loc2_ = GameObject.FindGameObjectByName(_loc1_);
            if(!_loc2_)
            {
               throw new Error(_loc1_);
            }
            _loc2_.active = true;
            _loc4_++;
         }
      }
      
      private function mapLayerDestroy() : void
      {
         var _loc4_:int = 0;
         var _loc1_:String = null;
         var _loc2_:TMXLayer = null;
         var _loc3_:Array = this._objectVo.properties["afterDeadDestoryMapLayerNames"].split(";");
         _loc4_ = 0;
         while(_loc4_ < _loc3_.length)
         {
            _loc1_ = _loc3_[_loc4_];
            if(_loc1_ != "")
            {
               _loc2_ = BattleMapBase.Ins.map.GetLayerByName(_loc1_);
               if(_loc2_.parent && _loc2_.parent.contains(_loc2_))
               {
                  _loc2_.parent.removeChild(_loc2_);
               }
            }
            _loc4_++;
         }
      }
      
      private function triggerDestroy() : void
      {
         var _loc4_:int = 0;
         var _loc1_:String = null;
         var _loc2_:GameObject = null;
         var _loc3_:Array = this._objectVo.properties["afterDeadDestoryTriggerNames"].split(";");
         _loc4_ = 0;
         while(_loc4_ < _loc3_.length)
         {
            _loc1_ = _loc3_[_loc4_];
            if(_loc1_ != "")
            {
               _loc2_ = GameObject.FindGameObjectByName(_loc1_);
               _loc2_.Destroy();
            }
            _loc4_++;
         }
      }
      
      private function trigger() : void
      {
         var _loc4_:int = 0;
         var _loc1_:String = null;
         var _loc2_:GameObject = null;
         var _loc3_:Array = this._objectVo.properties["afterDeadTriggerNames"].split(";");
         _loc4_ = 0;
         while(_loc4_ < _loc3_.length)
         {
            _loc1_ = _loc3_[_loc4_];
            _loc2_ = GameObject.FindGameObjectByName(_loc1_);
            if(!_loc2_)
            {
               throw new Error(_loc1_);
            }
            _loc2_.TriggerIn(this.gameObject);
            _loc4_++;
         }
      }
   }
}

