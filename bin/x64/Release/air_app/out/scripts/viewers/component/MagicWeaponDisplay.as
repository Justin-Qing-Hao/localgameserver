package viewers.component
{
   import com.wdcgame.engine.model.ResourceVO;
   import models.managers.ModelManager;
   
   public class MagicWeaponDisplay extends ManDisplay
   {
      
      public function MagicWeaponDisplay(param1:int, param2:int, param3:int)
      {
         super(param1,null,param2,param3);
      }
      
      override protected function getResVo(param1:Number) : ResourceVO
      {
         return ModelManager.getMagicWeaponResVo(param1);
      }
   }
}

