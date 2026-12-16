package viewers.entitys.enemys
{
   import com.wdcgame.engine.model.ManConfigVO;
   import com.wdcgame.engine.model.ManResourceVO;
   import prefabs.scripts.MonsterEntity;
   
   public class E232002 extends MonsterEntity
   {
      
      private var _f:int;
      
      public function E232002(param1:Boolean, param2:ManConfigVO, param3:ManResourceVO, param4:Boolean, param5:Boolean, param6:int)
      {
         super(param1,param2,param3,param4,param5,param6);
      }
      
      override protected function doIn1Second() : void
      {
         super.doIn1Second();
         _f = _f + 1;
         if(_f >= 5)
         {
            _f = 0;
            ToAttack("skill1");
         }
      }
   }
}

