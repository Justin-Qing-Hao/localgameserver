package prefabs.scripts
{
   import com.wdcgame.engine.display.ComponentBase;
   import models.managers.UserModelManager;
   
   public class SSSLGateWayOpenCheckEntity extends ComponentBase
   {
      
      public function SSSLGateWayOpenCheckEntity()
      {
         super();
      }
      
      override public function Awake() : void
      {
         super.Awake();
      }
      
      override public function AfterInit() : void
      {
         super.AfterInit();
         this.check();
      }
      
      private function check() : void
      {
         var _loc1_:int = UserModelManager.getIns().getMaxPlayerLevel();
         var _loc2_:int = int(this.gameObject.objectVo.properties.needLevel);
         if(_loc1_ < _loc2_)
         {
            this.gameObject.active = true;
         }
      }
   }
}

