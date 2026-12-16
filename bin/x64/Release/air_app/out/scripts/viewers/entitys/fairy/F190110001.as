package viewers.entitys.fairy
{
   import com.wdcgame.engine.model.ManConfigVO;
   import com.wdcgame.engine.model.ManResourceVO;
   import prefabs.scripts.FairyEntity;
   
   public class F190110001 extends FairyEntity
   {
      
      public function F190110001(param1:Boolean, param2:ManConfigVO, param3:ManResourceVO, param4:Boolean, param5:Boolean, param6:int)
      {
         super(param1,param2,param3,param4,param5,param6);
      }
      
      override protected function canFollow() : Boolean
      {
         if(this.CurrentState == "skill4" || this.CurrentState == "skill5")
         {
            return false;
         }
         return super.canFollow();
      }
   }
}

