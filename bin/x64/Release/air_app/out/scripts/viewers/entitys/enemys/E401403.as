package viewers.entitys.enemys
{
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.model.ManConfigVO;
   import com.wdcgame.engine.model.ManResourceVO;
   
   public class E401403 extends E401402
   {
      
      public function E401403(param1:Boolean, param2:ManConfigVO, param3:ManResourceVO, param4:Boolean, param5:Boolean, param6:int)
      {
         super(param1,param2,param3,param4,param5,param6);
      }
      
      override protected function getTarget() : GameObject
      {
         var _loc1_:Vector.<GameObject> = GameFrame.battleModelManager.getManNoMeCampPlayerPriority(this.gameObject);
         if(_loc1_.length > 0)
         {
            _tar = _loc1_[0];
         }
         return _tar;
      }
   }
}

