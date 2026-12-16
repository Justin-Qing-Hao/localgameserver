package prefabs.scripts
{
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.ComponentBase;
   
   public class DestoryAfterBossDeadEntity extends ComponentBase
   {
      
      private var _closed:Boolean;
      
      public function DestoryAfterBossDeadEntity()
      {
         super();
      }
      
      override protected function doIn1Second() : void
      {
         super.doIn1Second();
         if(GameFrame.battleModelManager.getBossDead())
         {
            if(this._closed == false)
            {
               close();
            }
         }
      }
      
      private function close() : void
      {
         this._closed = true;
         this.gameObject.visible = true;
         this.gameObject.Destroy();
      }
   }
}

