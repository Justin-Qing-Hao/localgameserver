package viewers.entitys.enemys
{
   import com.wdcgame.engine.model.ManConfigVO;
   import com.wdcgame.engine.model.ManResourceVO;
   
   public class E401404 extends E401402
   {
      
      public function E401404(param1:Boolean, param2:ManConfigVO, param3:ManResourceVO, param4:Boolean, param5:Boolean, param6:int)
      {
         super(param1,param2,param3,param4,param5,param6);
      }
      
      override public function ToAttack(param1:String, param2:String = null) : void
      {
         super.ToAttack(param1,param2);
         if(_skills && _skills.length > 0)
         {
            _skills.shift();
         }
      }
      
      override protected function checkAttack() : void
      {
      }
      
      override protected function follow() : void
      {
      }
   }
}

