package prefabs.scripts
{
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.prefabs.scripts.PlatformEntity;
   import com.wdcgame.prefabs.scripts.TriggerEntity;
   import com.wdcgame.tile.model.ObjectVO;
   
   public class PlatformLev6_2TriggerEntity extends TriggerEntity
   {
      
      private var _platformEntity:PlatformEntity;
      
      private var _otherplatformEntity:PlatformEntity;
      
      public function PlatformLev6_2TriggerEntity(param1:ObjectVO, param2:GameObject)
      {
         super(param1);
         _platformEntity = PlatformEntity(param2.getComponent(PlatformEntity));
      }
      
      override public function Awake() : void
      {
         super.Awake();
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         var _loc2_:GameObject = null;
         super.doInAdvance(param1);
         if(!_otherplatformEntity)
         {
            _loc2_ = GameObject.FindGameObjectByName(_platformEntity.objectVo.properties.otherPlaform);
            _otherplatformEntity = PlatformEntity(_loc2_.getComponent(PlatformEntity));
         }
      }
      
      override protected function onEnter() : void
      {
         super.onEnter();
         if(this._platformEntity.platformData.onOff == false)
         {
            this._platformEntity.platformData.moveDir = this._platformEntity.platformData.moveDir.multiply(-1);
            this._platformEntity.TriggerIn(null);
            _otherplatformEntity.platformData.moveDir = _otherplatformEntity.platformData.moveDir.multiply(-1);
            _otherplatformEntity.TriggerIn(null);
         }
      }
   }
}

