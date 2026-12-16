package prefabs
{
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.model.buff.BuffVO;
   
   public class VelocitySide2
   {
      
      private var par:GameObject;
      
      private var buffvo:BuffVO;
      
      public function VelocitySide2(param1:GameObject, param2:BuffVO)
      {
         super();
         new VelocitySide(param1,param2,-1);
      }
   }
}

