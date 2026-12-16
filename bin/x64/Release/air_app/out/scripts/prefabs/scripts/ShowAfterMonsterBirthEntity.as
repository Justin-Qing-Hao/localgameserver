package prefabs.scripts
{
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.ComponentBase;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.entitys.CharEntity;
   
   public class ShowAfterMonsterBirthEntity extends ComponentBase
   {
      
      private var _closed:Boolean;
      
      private var _monsterId:int = 0;
      
      private var char:CharEntity;
      
      private var ga:GameObject;
      
      public function ShowAfterMonsterBirthEntity()
      {
         super();
      }
      
      override public function Awake() : void
      {
         super.Awake();
         if(this.gameObject.objectVo.properties.hasOwnProperty("monsterId"))
         {
            _monsterId = this.gameObject.objectVo.properties.monsterId;
         }
      }
      
      override protected function doIn1Second() : void
      {
         super.doIn1Second();
         if(_monsterId > 0 && !ga)
         {
            ga = GameFrame.battleModelManager.getEntityByCharId(_monsterId);
            if(ga)
            {
               char = ga.getComponent(CharEntity) as CharEntity;
               close();
            }
         }
      }
      
      private function close() : void
      {
         if(_closed)
         {
            return;
         }
         this._closed = true;
         ScriptFunction.showLayers(this.gameObject.objectVo);
         this.gameObject.Destroy();
      }
   }
}

