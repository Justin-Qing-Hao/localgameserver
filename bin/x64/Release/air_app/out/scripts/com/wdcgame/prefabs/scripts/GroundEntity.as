package com.wdcgame.prefabs.scripts
{
   import com.wdcgame.engine.display.ComponentBase;
   import com.wdcgame.tile.model.ObjectVO;
   
   public class GroundEntity extends ComponentBase
   {
      
      private var objectVo:ObjectVO;
      
      public function GroundEntity(param1:ObjectVO)
      {
         super();
         this.objectVo = param1;
      }
      
      override public function TriggerIn(param1:Object) : void
      {
         super.TriggerIn(param1);
         this.gameObject.active = !this.gameObject.active;
         if(this.objectVo.properties.hasOwnProperty("triggerInToDead"))
         {
            if(this.objectVo.properties["triggerInToDead"])
            {
               this.gameObject.Destroy();
            }
         }
      }
   }
}

