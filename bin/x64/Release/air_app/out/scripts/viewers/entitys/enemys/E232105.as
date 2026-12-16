package viewers.entitys.enemys
{
   import com.wdcgame.engine.model.ManConfigVO;
   import com.wdcgame.engine.model.ManResourceVO;
   import prefabs.scripts.MonsterEntity;
   
   public class E232105 extends MonsterEntity
   {
      
      private var _tim10:int;
      
      public function E232105(param1:Boolean, param2:ManConfigVO, param3:ManResourceVO, param4:Boolean, param5:Boolean, param6:int)
      {
         super(param1,param2,param3,param4,param5,param6);
      }
      
      override public function Awake() : void
      {
         super.Awake();
         _tim10 = 15;
      }
      
      override protected function doIn1Second() : void
      {
         super.doIn1Second();
         _tim10 = _tim10 - 1;
         if(deleted || isDie || _tim10 > 0)
         {
            return;
         }
         ToAttack("skill1");
         _tim10 = 15;
      }
   }
}

